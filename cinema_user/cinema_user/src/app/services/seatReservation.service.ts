import { Injectable, OnDestroy } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { BehaviorSubject, Observable, Subject } from 'rxjs';
import { BaseUrlService } from './baseUrl.service';
import * as signalR from '@microsoft/signalr';

export interface SeatStatus {
  seatName: string;
  status: 'available' | 'reserved' | 'booked';
  sessionId?: string;
  expiresAt?: Date;
  isOwnReservation: boolean;
}

export interface ReserveResponse {
  success: boolean;
  message: string;
  expiresAt?: Date;
}

@Injectable({
  providedIn: 'root',
})
export class SeatReservationService implements OnDestroy {
  private hubConnection: signalR.HubConnection;
  private sessionId: string;
  private currentShowtimeId: number = 0;

  // Subjects for realtime updates
  private seatStatusSubject = new BehaviorSubject<SeatStatus[]>([]);
  private seatReservedSubject = new Subject<{
    seatName: string;
    sessionId: string;
    expiresAt: Date;
  }>();
  private seatReleasedSubject = new Subject<{ seatName: string }>();

  public seatStatus$ = this.seatStatusSubject.asObservable();
  public seatReserved$ = this.seatReservedSubject.asObservable();
  public seatReleased$ = this.seatReleasedSubject.asObservable();

  constructor(
    private http: HttpClient,
    private baseUrlService: BaseUrlService
  ) {
    // Tạo session ID duy nhất cho mỗi tab/window
    this.sessionId = this.getOrCreateSessionId();
    this.initializeSignalRConnection();
  }

  ngOnDestroy(): void {
    this.disconnect();
  }

  private getOrCreateSessionId(): string {
    // Sử dụng sessionStorage để mỗi tab có session riêng
    let sessionId = sessionStorage.getItem('seat_session_id');
    if (!sessionId) {
      sessionId =
        'session_' + Date.now() + '_' + Math.random().toString(36).substr(2, 9);
      sessionStorage.setItem('seat_session_id', sessionId);
    }
    return sessionId;
  }

  getSessionId(): string {
    return this.sessionId;
  }

  private initializeSignalRConnection(): void {
    const hubUrl = this.baseUrlService
      .getBaseUrl()
      .replace('/api/', '/seatHub');

    this.hubConnection = new signalR.HubConnectionBuilder()
      .withUrl(hubUrl, {
        skipNegotiation: true,
        transport: signalR.HttpTransportType.WebSockets,
      })
      .withAutomaticReconnect([0, 2000, 5000, 10000, 30000])
      .configureLogging(signalR.LogLevel.Information)
      .build();

    // Lắng nghe events từ server
    this.hubConnection.on('SeatReserved', (data) => {
      console.log('SeatReserved event:', data);
      if (data.sessionId !== this.sessionId) {
        this.seatReservedSubject.next(data);
        this.updateLocalSeatStatus(
          data.seatName,
          'reserved',
          data.sessionId,
          data.expiresAt
        );
      }
    });

    this.hubConnection.on('SeatReleased', (data) => {
      console.log('SeatReleased event:', data);
      this.seatReleasedSubject.next(data);
      this.removeLocalSeatStatus(data.seatName);
    });

    this.hubConnection.on('JoinedShowtime', (data) => {
      console.log('Joined showtime:', data);
    });

    this.hubConnection.onreconnecting((error) => {
      console.log('SignalR reconnecting...', error);
    });

    this.hubConnection.onreconnected((connectionId) => {
      console.log('SignalR reconnected:', connectionId);
      // Re-join showtime group sau khi reconnect
      if (this.currentShowtimeId > 0) {
        this.joinShowtime(this.currentShowtimeId);
      }
    });

    this.hubConnection.onclose((error) => {
      console.log('SignalR connection closed:', error);
    });
  }

  async connect(): Promise<void> {
    try {
      if (
        this.hubConnection.state === signalR.HubConnectionState.Disconnected
      ) {
        await this.hubConnection.start();
        console.log('SignalR Connected');
      }
    } catch (err) {
      console.error('SignalR Connection Error:', err);
      // Retry sau 5 giây
      setTimeout(() => this.connect(), 5000);
    }
  }

  async disconnect(): Promise<void> {
    if (this.currentShowtimeId > 0) {
      await this.releaseAllSeats(this.currentShowtimeId);
      await this.leaveShowtime(this.currentShowtimeId);
    }
    if (this.hubConnection) {
      await this.hubConnection.stop();
    }
  }

  async joinShowtime(showtimeId: number): Promise<void> {
    this.currentShowtimeId = showtimeId;
    await this.connect();
    try {
      await this.hubConnection.invoke('JoinShowtime', showtimeId);
    } catch (err) {
      console.error('Error joining showtime:', err);
    }
  }

  async leaveShowtime(showtimeId: number): Promise<void> {
    try {
      if (this.hubConnection.state === signalR.HubConnectionState.Connected) {
        await this.hubConnection.invoke('LeaveShowtime', showtimeId);
      }
    } catch (err) {
      console.error('Error leaving showtime:', err);
    }
  }

  // API Methods
  async getSeatStatus(showtimeId: number): Promise<SeatStatus[]> {
    const url = `${this.baseUrlService.getBaseUrl()}SeatReservation/status/${showtimeId}?sessionId=${
      this.sessionId
    }`;
    return this.http.get<SeatStatus[]>(url).toPromise();
  }

  async reserveSeat(
    seatName: string,
    showtimeId: number
  ): Promise<ReserveResponse> {
    const url = `${this.baseUrlService.getBaseUrl()}SeatReservation/reserve`;
    const body = {
      seatName,
      showtimeId,
      sessionId: this.sessionId,
    };
    return this.http.post<ReserveResponse>(url, body).toPromise();
  }

  async releaseSeat(
    seatName: string,
    showtimeId: number
  ): Promise<ReserveResponse> {
    const url = `${this.baseUrlService.getBaseUrl()}SeatReservation/release`;
    const body = {
      seatName,
      showtimeId,
      sessionId: this.sessionId,
    };
    return this.http.post<ReserveResponse>(url, body).toPromise();
  }

  async releaseAllSeats(showtimeId: number): Promise<ReserveResponse> {
    const url = `${this.baseUrlService.getBaseUrl()}SeatReservation/release-all`;
    const body = {
      showtimeId,
      sessionId: this.sessionId,
    };
    return this.http.post<ReserveResponse>(url, body).toPromise();
  }

  async confirmBooking(showtimeId: number): Promise<any> {
    const url = `${this.baseUrlService.getBaseUrl()}SeatReservation/confirm/${showtimeId}?sessionId=${
      this.sessionId
    }`;
    return this.http.post(url, {}).toPromise();
  }

  // Local state management
  private updateLocalSeatStatus(
    seatName: string,
    status: string,
    sessionId: string,
    expiresAt: Date
  ): void {
    const current = this.seatStatusSubject.getValue();
    const existingIndex = current.findIndex((s) => s.seatName === seatName);

    const newStatus: SeatStatus = {
      seatName,
      status: status as any,
      sessionId,
      expiresAt,
      isOwnReservation: sessionId === this.sessionId,
    };

    if (existingIndex >= 0) {
      current[existingIndex] = newStatus;
    } else {
      current.push(newStatus);
    }

    this.seatStatusSubject.next([...current]);
  }

  private removeLocalSeatStatus(seatName: string): void {
    const current = this.seatStatusSubject.getValue();
    const filtered = current.filter(
      (s) => s.seatName !== seatName || s.status === 'booked'
    );
    this.seatStatusSubject.next(filtered);
  }

  updateSeatStatusList(statuses: SeatStatus[]): void {
    this.seatStatusSubject.next(statuses);
  }
}
