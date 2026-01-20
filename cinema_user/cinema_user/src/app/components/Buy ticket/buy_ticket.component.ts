import { Component, OnDestroy, OnInit, HostListener } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { ActivatedRoute, Router } from '@angular/router';
import * as moment from 'moment';
import { MessageService } from 'primeng/api';
import { ShowTimeService } from 'src/app/services/showTime.service';
import { ShowTimeDetails } from 'src/app/models/showtime.model';
import { ComboService } from 'src/app/services/combo.service';
import { Combo, ComboDetails } from 'src/app/models/combo.model';
import { Booking, BookingDetails } from 'src/app/models/booking.model';
import { BookingService } from 'src/app/services/booking.service';
import { PaymentService } from 'src/app/services/payment.service';
import { Payment } from 'src/app/models/payment.model';
import { DatePipe } from '@angular/common';
import {
  SeatReservationService,
  SeatStatus,
} from 'src/app/services/seatReservation.service';
import { Subscription } from 'rxjs';

@Component({
  templateUrl: './buy_ticket.component.html',
  styleUrls: ['./ticket-booking.component.css'],
})
export class BuyTicketComponent implements OnInit, OnDestroy {
  rows: string[] = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];
  seats: number[] = Array.from({ length: 15 }, (_, i) => i + 1);
  doubleSeats: number[][] = [
    [1, 2],
    [3, 4],
    [5, 6],
    [7, 8],
    [9, 10],
    [11, 12],
    [13, 14],
  ];

  // Lưu trạng thái của các ghế, khởi tạo tất cả là chưa được đặt (false)
  seatStatus: { [key: string]: boolean } = {};
  seatBooked: { [key: string]: boolean } = {};
  selectedSeats1: string = '';
  orderId = Math.floor(100000 + Math.random() * 900000); // ID đơn hàng
  amount: number; // Số tiền cần thanh toán
  maxSelectedSeats: number = 10;
  constructor(
    private route: ActivatedRoute,
    private formBuilder: FormBuilder,
    private messageService: MessageService,
    private router: Router,
    private showTimeService: ShowTimeService,
    private comboService: ComboService,
    private bookingService: BookingService,
    private paymentService: PaymentService,
    private datePipe: DatePipe,
    private seatReservationService: SeatReservationService
  ) {}

  // Subscriptions for cleanup
  private subscriptions: Subscription[] = [];
  // Trạng thái ghế đang bị người khác giữ
  reservedByOthers: { [key: string]: boolean } = {};
  reservationExpiry: { [key: string]: Date } = {};
  todayDate: Date = new Date();
  showDetail: ShowTimeDetails;
  showId: string;
  selectedSeat: { row: number; col: number } | null = null;
  selectedSeats: Set<string> = new Set();
  combos: Combo[];
  selectedCombo: Combo;
  comboNumber: number;
  ticketForm: FormGroup;
  comboId: number = -1;
  comboDetails: ComboDetails[];
  lastElementsArray = [];
  visible: boolean = false;
  total: number = 0;
  listSeatBooked = [];
  paymentMethod: 'cash' | 'zalopay' = 'cash';
  isProcessing = false;
  latestZaloInfo: { paymentId?: number; transId?: string; bookingId?: number } =
    {};
  seatInfoMap: Map<string, { id: number; price: number }> = new Map();

  // Bước hiện tại: 1 = Chọn ghế, 2 = Chọn combo, 3 = Thanh toán
  currentStep: number = 1;

  // Chuyển bước
  nextStep() {
    if (this.currentStep === 1 && this.selectedSeats.size === 0) {
      this.messageService.add({
        severity: 'warn',
        summary: 'Chưa chọn ghế',
        detail: 'Vui lòng chọn ít nhất 1 ghế',
      });
      return;
    }
    if (this.currentStep < 3) {
      this.currentStep++;
      // Tính tổng tiền khi chuyển sang bước thanh toán
      if (this.currentStep === 3) {
        this.calculateTotalAmount(this.getSelectedSeatList());
      }
    }
  }

  prevStep() {
    if (this.currentStep > 1) {
      this.currentStep--;
    }
  }

  goToStep(step: number) {
    // Chỉ cho phép quay lại bước trước hoặc bước đã hoàn thành
    if (step < this.currentStep) {
      this.currentStep = step;
    } else if (step === 2 && this.selectedSeats.size > 0) {
      this.currentStep = step;
    } else if (step === 3 && this.selectedSeats.size > 0) {
      this.currentStep = step;
      this.calculateTotalAmount(this.getSelectedSeatList());
    }
  }

  ngOnInit() {
    this.route.params.subscribe((params) => {
      const showIdParam = params['showId'];
      this.showId = showIdParam;
    });

    // Khởi tạo SignalR và tải trạng thái ghế
    this.initializeSeatReservation();

    this.showTimeService.checkSeat(Number(this.showId)).then(
      (res) => {
        // Kiểm tra nếu có dữ liệu bookings
        if (res.bookings && Array.isArray(res.bookings)) {
          res.bookings.forEach((booking) => {
            if (
              booking.bookingDetails &&
              Array.isArray(booking.bookingDetails)
            ) {
              booking.bookingDetails.forEach((detail) => {
                this.listSeatBooked.push(detail.seatName);
              });
            }
          });
          this.rows.forEach((row) => {
            if (row !== 'H') {
              this.seats.forEach((seat) => {
                this.seatBooked[`${row}${seat}`] = false;
                this.listSeatBooked.forEach((value) => {
                  if (value == `${row}${seat}`) {
                    this.seatBooked[`${row}${seat}`] = true;
                  } // In ra từng giá trị: "A2", "A1", "A4"
                });
              });
            } else {
              this.doubleSeats.forEach((pair) => {
                this.seatStatus[`H${pair[0]}`] = false;

                this.listSeatBooked.forEach((value) => {
                  if (value.includes('-')) {
                    if (value.split('-')[0] == `H${pair[0]}`) {
                      console.log(`H${pair[0]}`);
                      this.seatBooked[`H${pair[0]}`] = true;
                    }
                  }
                  // if(value.split('-')[0] == `H${pair[0]}`){
                  //   this.seatBooked[`H${pair[0]}`] = true;
                  // } // In ra từng giá trị: "A2", "A1", "A4"
                });
              });
            }
          });
        }
      },
      (err) => {
        console.log(err);
      }
    );

    this.checkShow();
    this.showTimeService.findById(Number(this.showId)).then(
      (res) => {
        this.showDetail = res as ShowTimeDetails;
      },
      (err) => {
        console.log(err);
      }
    );
    this.comboService.findAll().then(
      (res) => {
        this.combos = res as Combo[];
      },
      (err) => {
        console.log(err);
      }
    );
    this.ticketForm = this.formBuilder.group({
      name: ['', Validators.required], // Thêm Validators.required
      phone: ['', [Validators.required, Validators.pattern('^[0-9]{10,11}$')]], // Thêm Validators.required và pattern
      email: ['', [Validators.required, Validators.email]], // Thêm Validators.required và email
      showtimeId: this.showId,
    });
    this.comboDetails = [];
  }
  private getSelectedSeatList(): string[] {
    return this.selectedSeats1
      ? this.selectedSeats1.split(', ').filter((s) => s && s.trim().length > 0)
      : [];
  }

  private validateSeatSelection(seats: string[]): boolean {
    if (seats.length === 0) {
      this.messageService.add({
        severity: 'error',
        summary: 'Đặt vé thất bại',
        detail: 'Vui lòng chọn ghế',
      });
      return false;
    }

    const seatsArray = seats
      .map((seat) => ({
        row: seat.charAt(0),
        number: parseInt(seat.slice(1), 10),
      }))
      .sort((a, b) =>
        a.row === b.row ? a.number - b.number : a.row.localeCompare(b.row)
      );

    for (let i = 0; i < seatsArray.length - 1; i++) {
      if (seatsArray[i].row === seatsArray[i + 1].row) {
        const difference = seatsArray[i + 1].number - seatsArray[i].number;
        if (difference >= 2) {
          this.visible = false;
          this.messageService.add({
            severity: 'error',
            summary: 'Đặt vé thất bại',
            detail:
              'Bạn vui lòng chọn ghế không cách quá 1 ghế. Vui lòng bạn chọn lại ghế',
          });
          return false;
        }
      } else {
        this.visible = false;
        this.messageService.add({
          severity: 'error',
          summary: 'Đặt vé thất bại',
          detail:
            'Bạn vui lòng chọn ghế không cách quá 1 ghế. Vui lòng bạn chọn lại ghế',
        });
        return false;
      }
    }

    if (seatsArray.length > this.maxSelectedSeats) {
      this.visible = false;
      this.messageService.add({
        severity: 'error',
        summary: 'Đặt vé thất bại',
        detail: 'Chỉ cho phép đặt tối đa 10 ghế trong 1 lần đặt vé.',
      });
      return false;
    }
    return true;
  }

  private async calculateTotalAmount(seats: string[]): Promise<number> {
    this.total = 0;
    this.seatInfoMap.clear();
    for (const seat of seats) {
      const info = await this.getSeatInfo(seat);
      this.total += info.price;
    }
    if (this.lastElementsArray.length > 0) {
      this.lastElementsArray.forEach((value: any) => {
        this.total += value.quantity * value.price;
      });
    }
    return this.total;
  }

  async processPayment(method: 'cash' | 'zalopay') {
    if (this.isProcessing) return;
    const seats = this.getSelectedSeatList();
    if (!this.validateSeatSelection(seats)) return;

    this.isProcessing = true;
    try {
      await this.calculateTotalAmount(seats);
      const bookingPayload: Booking = {
        ...(this.ticketForm.value as any),
        showtimeId: Number(this.showId),
      };

      if (method === 'zalopay') {
        // ZaloPay: Lưu thông tin đặt vé vào localStorage, chờ thanh toán thành công mới tạo booking
        await this.handleZaloPayPayment(bookingPayload, seats);
      } else {
        // Cash: Tạo booking trước rồi thanh toán
        const bookingRes = await this.bookingService.create(bookingPayload);
        const bookingId = bookingRes.id ?? bookingRes.Id;
        if (!bookingId) {
          throw new Error('Không tạo được booking');
        }
        await this.createBookingDetailsRecords(bookingId, seats);
        await this.createComboDetailsRecords(bookingId);
        await this.handleCashPayment(bookingId, bookingPayload.email);
      }
    } catch (err) {
      console.error(err);
      const detail = this.getErrorMessage(err);
      this.messageService.add({
        severity: 'error',
        summary: 'Thanh toán thất bại',
        detail: detail,
      });
    } finally {
      this.isProcessing = false;
      this.visible = false;
    }
  }

  private async getSeatInfo(
    seatName: string
  ): Promise<{ id: number; price: number }> {
    if (this.seatInfoMap.has(seatName)) {
      return this.seatInfoMap.get(seatName)!;
    }
    const res = await this.bookingService.findSeatByName(seatName);
    const info = { id: res.id, price: res.price };
    this.seatInfoMap.set(seatName, info);
    return info;
  }

  private async createBookingDetailsRecords(
    bookingId: number,
    seats: string[]
  ) {
    for (const seat of seats) {
      const seatInfo = await this.getSeatInfo(seat);
      const bookingDetails: BookingDetails = { bookingId, seatId: seatInfo.id };
      await this.bookingService.createBookingDetails(bookingDetails);
    }
  }

  private async createComboDetailsRecords(bookingId: number) {
    if (this.lastElementsArray.length === 0) return;
    for (const value of this.lastElementsArray) {
      value.bookingId = bookingId;
      await this.comboService.createComboDetails(value);
    }
  }

  private async handleCashPayment(bookingId: number, email: string) {
    const ticketNumber = Math.floor(100000 + Math.random() * 900000);
    const payment: Payment = {
      bookingId,
      paymentType: 0,
      transactionNo: `CASH-${Date.now()}`,
      ticketNumber: ticketNumber,
      qr: ticketNumber.toString(),
      description: 'Thanh toán vé xem phim (tiền mặt)',
      price: this.total,
    };
    const response = await this.paymentService.create(payment);

    // Confirm booking - xóa reservation và thông báo ghế đã được đặt
    await this.seatReservationService.confirmBooking(Number(this.showId));

    await this.sendReceipt(email, ticketNumber);
    this.messageService.add({
      severity: 'success',
      summary: 'Thành công',
      detail: 'Đã đặt vé thành công, đang chuyển hướng...',
    });
    const paymentId = response?.id ?? response?.Id;
    if (paymentId) {
      setTimeout(() => this.router.navigate(['/thank-you', paymentId]), 1500);
    }
  }

  private async handleZaloPayPayment(bookingPayload: Booking, seats: string[]) {
    // Lưu thông tin đặt vé vào localStorage để tạo sau khi thanh toán thành công
    const pendingBooking = {
      booking: bookingPayload,
      seats: seats,
      combos: this.lastElementsArray,
      total: this.total,
    };
    localStorage.setItem('zlp_pending_booking', JSON.stringify(pendingBooking));

    const amount = Math.round(this.total);
    if (!Number.isFinite(amount) || amount <= 0) {
      throw new Error('Số tiền thanh toán không hợp lệ');
    }

    const appUser = (bookingPayload.email || bookingPayload.phone || 'guest')
      .toString()
      .trim();
    if (!appUser) {
      throw new Error('Thiếu thông tin người dùng để tạo đơn ZaloPay');
    }

    const payload = {
      bookingId: 0, // Chưa có bookingId, sẽ tạo sau khi thanh toán thành công
      amount: amount,
      appUser: appUser,
      returnUrl: `${window.location.origin}/payment-return`,
    };
    const response = await this.paymentService.createZaloPayOrder(payload);
    const data = response?.data || response?.Data || response;
    const status = response?.status ?? response?.Status;
    const apiMessage = response?.message || response?.Message;
    const orderUrl = data?.orderUrl || data?.OrderUrl || data?.order_url;
    const appTransId = data?.appTransId || data?.AppTransId || data?.app_trans_id;
    if (status === false) {
      throw new Error(apiMessage || 'Tạo đơn ZaloPay thất bại');
    }
    if (!orderUrl) {
      throw new Error(apiMessage || 'Không lấy được link thanh toán ZaloPay');
    }
    // Lưu transId để verify sau
    if (appTransId) {
      localStorage.setItem('zlp_trans_id', appTransId);
    }
    this.messageService.add({
      severity: 'info',
      summary: 'Đang chuyển sang ZaloPay',
      detail: 'Vui lòng hoàn tất thanh toán trong cửa sổ mới.',
    });
    window.location.assign(orderUrl);
  }

  private async sendReceipt(email: string, ticketNumber: number) {
    const emailPayload = {
      from: 'atun123456789cu@gmail.com',
      to: email,
      subject: 'Xác nhận đặt vé thành công',
      content: 'Mã vé của bạn là ' + ticketNumber,
    };
    await this.paymentService.sendMail(emailPayload);
    await this.paymentService.sendSMS('Mã vé của bạn là: ' + ticketNumber);
  }

  private getErrorMessage(err: unknown): string {
    const error = err as any;
    return (
      error?.error?.message ||
      error?.error?.Message ||
      error?.message ||
      'Vui lòng thử lại.'
    );
  }

  // isSeatSelected(seat: string): boolean {
  //   return this.selectedSeats.has(seat);
  // }
  // Hàm xử lý khi nhấp vào ghế
  selectSeat(row: number, col: number): void {
    const rowLabels = ['A', 'B', 'C', 'D', 'E'];
    this.selectedSeat = { row, col };
    console.log(`Selected Seat: Row ${rowLabels[col]}, Column  ${row + 1}`);
  }

  // Get the CSS class based on seat status

  convertDateToString(date: Date) {
    const formattedDate = moment(date).format('DD/MM/YYYY');

    return formattedDate;
  }
  reloadCurrentRoute(): void {
    const currentUrl = this.router.url;
    this.router.navigateByUrl('/', { skipLocationChange: true }).then(() => {
      this.router.navigate([currentUrl]);
    });
  }

  async toggleSeat(seatId: string): Promise<void> {
    // Kiểm tra ghế có bị người khác giữ không
    if (this.isReservedByOthers(seatId)) {
      this.messageService.add({
        severity: 'warn',
        summary: 'Ghế đang được giữ',
        detail: `Ghế ${seatId} đang được người khác chọn. Vui lòng chọn ghế khác.`,
        life: 3000,
      });
      return;
    }

    const isSelecting = !this.seatStatus[seatId];
    const showtimeId = Number(this.showId);

    try {
      if (isSelecting) {
        // Đang chọn ghế - gọi API reserve
        const response = await this.seatReservationService.reserveSeat(
          seatId,
          showtimeId
        );

        if (!response?.success) {
          this.messageService.add({
            severity: 'error',
            summary: 'Không thể giữ ghế',
            detail: response?.message || 'Ghế đã được người khác chọn',
            life: 3000,
          });
          return;
        }

        // Reserve thành công
        this.seatStatus[seatId] = true;
        this.selectedSeats.add(seatId);

        // Xử lý ghế đôi
        if (seatId.startsWith('H')) {
          const pairSeatId = this.getPairSeatId(seatId);
          if (pairSeatId) {
            await this.seatReservationService.reserveSeat(
              pairSeatId,
              showtimeId
            );
            this.seatStatus[pairSeatId] = true;
            this.selectedSeats.add(pairSeatId);
          }
        }
      } else {
        // Đang bỏ chọn - gọi API release
        await this.seatReservationService.releaseSeat(seatId, showtimeId);

        this.seatStatus[seatId] = false;
        this.selectedSeats.delete(seatId);

        // Xử lý ghế đôi
        if (seatId.startsWith('H')) {
          const pairSeatId = this.getPairSeatId(seatId);
          if (pairSeatId) {
            await this.seatReservationService.releaseSeat(
              pairSeatId,
              showtimeId
            );
            this.seatStatus[pairSeatId] = false;
            this.selectedSeats.delete(pairSeatId);
          }
        }
      }
    } catch (error) {
      console.error('Error toggling seat:', error);
      this.messageService.add({
        severity: 'error',
        summary: 'Lỗi',
        detail: 'Không thể thực hiện thao tác. Vui lòng thử lại.',
        life: 3000,
      });
    }

    this.updateSelectedSeats();
  }

  // Helper method để lấy ghế đôi pair
  private getPairSeatId(seatId: string): string | null {
    if (!seatId.startsWith('H')) return null;

    const seatNumber = parseInt(seatId.substring(1), 10);
    const pairSeatNumber = this.doubleSeats
      .find((pair) => pair.includes(seatNumber))
      ?.find((seat) => seat !== seatNumber);

    return pairSeatNumber !== undefined ? `H${pairSeatNumber}` : null;
  }

  isSeatSelected(seatId: string): boolean {
    // Trả về trạng thái hiện tại của ghế (đã đặt hoặc chưa)
    return this.seatStatus[seatId];
  }

  isBooked(seatBooked: string): boolean {
    return this.seatBooked[seatBooked];
  }

  getSelectedSeats(): string[] {
    const selectedSeats: string[] = [];

    Object.keys(this.seatStatus).forEach((seatId) => {
      if (this.seatStatus[seatId]) {
        if (seatId.startsWith('H')) {
          const seatNumber = parseInt(seatId.substring(1), 10);
          const pairSeatNumber = this.doubleSeats
            .find((pair) => pair.includes(seatNumber))
            ?.find((seat) => seat !== seatNumber);
          const pairSeatId = `H${pairSeatNumber}`;

          // Kiểm tra nếu cặp ghế đôi này chưa được thêm vào danh sách
          if (
            !selectedSeats.includes(`${seatId}-${pairSeatId}`) &&
            !selectedSeats.includes(`${pairSeatId}-${seatId}`)
          ) {
            selectedSeats.push(`${seatId}-${pairSeatId}`);
          }
        } else {
          selectedSeats.push(seatId);
        }
      }
    });

    return selectedSeats;
  }

  updateSelectedSeats(): void {
    this.selectedSeats1 = this.getSelectedSeats().join(', ');
  }
  selectCombo(evt: any) {
    console.log(evt.target.value);
    this.comboId = evt.target.value;
  }

  // Method để lấy số lượng combo đã chọn
  getComboQuantity(comboId: number): number {
    const combo = this.lastElementsArray.find(
      (c: any) => c.comboId === comboId
    );
    return combo ? combo.quantity : 0;
  }

  // Method tăng số lượng combo
  increaseCombo(combo: Combo) {
    const existingIndex = this.lastElementsArray.findIndex(
      (c: any) => c.comboId === combo.id
    );
    if (existingIndex >= 0) {
      this.lastElementsArray[existingIndex].quantity++;
    } else {
      this.lastElementsArray.push({
        comboId: combo.id,
        bookingId: null,
        quantity: 1,
        price: combo.price,
      });
    }
  }

  // Method giảm số lượng combo
  decreaseCombo(combo: Combo) {
    const existingIndex = this.lastElementsArray.findIndex(
      (c: any) => c.comboId === combo.id
    );
    if (existingIndex >= 0) {
      this.lastElementsArray[existingIndex].quantity--;
      if (this.lastElementsArray[existingIndex].quantity <= 0) {
        this.lastElementsArray.splice(existingIndex, 1);
      }
    }
  }

  // Method lấy tên combo từ id
  getComboName(comboId: number): string {
    const combo = this.combos?.find((c) => c.id === comboId);
    return combo ? combo.name : '';
  }

  async buyTicket() {
    if (!(this.ticketForm.valid && this.selectedSeats1 !== '')) {
      this.messageService.add({
        severity: 'error',
        summary: 'Đặt vé thất bại',
        detail: 'Vui lòng nhập đủ thông tin',
      });
      return;
    }

    const seats = this.getSelectedSeatList();
    if (!this.validateSeatSelection(seats)) {
      return;
    }

    this.total = await this.calculateTotalAmount(seats);
    this.paymentMethod = 'cash';
    this.visible = true;
  }
  onValueChange(evt: any, id: number, price: number) {
    var quantity = evt.target.value;

    if (quantity >= 0) {
      this.comboDetails.push({
        comboId: id,
        bookingId: null,
        quantity: quantity,
        price: price,
      });
      console.log(this.comboDetails);

      const lastElementsMap = new Map<number, any>();
      this.comboDetails.forEach((element) => {
        // Cập nhật hoặc thêm phần tử vào map với key là comboId
        lastElementsMap.set(element.comboId, element);
      });

      this.lastElementsArray = Array.from(lastElementsMap.values());

      // Loại bỏ các phần tử có quantity = 0
      this.lastElementsArray = this.lastElementsArray.filter(
        (element) => element.quantity > 0
      );

      console.log(this.lastElementsArray);
    }
  }
  checkShow() {
    this.showTimeService.findById(Number(this.showId)).then(
      (res) => {
        if (
          res.showDate < this.datePipe.transform(this.todayDate, 'dd/MM/yyyy')
        ) {
          this.router.navigate(['/cinema'], { queryParams: { status: false } });
        } else {
        }
      },
      (err) => {
        console.error(err);
      }
    );
  }

  // ============ SEAT RESERVATION METHODS ============

  ngOnDestroy() {
    // Giải phóng tất cả ghế khi rời trang
    this.releaseAllSeatsOnLeave();

    // Hủy tất cả subscriptions
    this.subscriptions.forEach((sub) => sub.unsubscribe());
  }

  // Xử lý khi user đóng tab/trình duyệt
  @HostListener('window:beforeunload', ['$event'])
  onBeforeUnload(event: BeforeUnloadEvent) {
    this.releaseAllSeatsOnLeave();
  }

  private async initializeSeatReservation() {
    try {
      // Kết nối SignalR và join showtime
      await this.seatReservationService.joinShowtime(Number(this.showId));

      // Lấy trạng thái ghế hiện tại
      await this.loadSeatStatus();

      // Lắng nghe cập nhật realtime khi ghế bị giữ
      const reservedSub = this.seatReservationService.seatReserved$.subscribe(
        (data) => {
          console.log('Seat reserved by another user:', data);
          this.reservedByOthers[data.seatName] = true;
          this.reservationExpiry[data.seatName] = data.expiresAt;

          // Hiển thị thông báo nhẹ
          this.messageService.add({
            severity: 'info',
            summary: 'Ghế đã được giữ',
            detail: `Ghế ${data.seatName} vừa được người khác chọn`,
            life: 3000,
          });
        }
      );
      this.subscriptions.push(reservedSub);

      // Lắng nghe khi ghế được giải phóng
      const releasedSub = this.seatReservationService.seatReleased$.subscribe(
        (data) => {
          console.log('Seat released:', data);
          delete this.reservedByOthers[data.seatName];
          delete this.reservationExpiry[data.seatName];
        }
      );
      this.subscriptions.push(releasedSub);
    } catch (error) {
      console.error('Error initializing seat reservation:', error);
    }
  }

  private async loadSeatStatus() {
    try {
      const statuses = await this.seatReservationService.getSeatStatus(
        Number(this.showId)
      );

      // Reset trạng thái
      this.reservedByOthers = {};
      this.reservationExpiry = {};

      statuses?.forEach((status: SeatStatus) => {
        if (status.status === 'reserved' && !status.isOwnReservation) {
          this.reservedByOthers[status.seatName] = true;
          if (status.expiresAt) {
            this.reservationExpiry[status.seatName] = status.expiresAt;
          }
        } else if (status.status === 'reserved' && status.isOwnReservation) {
          // Khôi phục ghế mình đã chọn từ trước
          this.seatStatus[status.seatName] = true;
          this.selectedSeats.add(status.seatName);
        }
      });

      this.updateSelectedSeats();
      this.seatReservationService.updateSeatStatusList(statuses || []);
    } catch (error) {
      console.error('Error loading seat status:', error);
    }
  }

  private async releaseAllSeatsOnLeave() {
    try {
      await this.seatReservationService.releaseAllSeats(Number(this.showId));
    } catch (error) {
      console.error('Error releasing seats:', error);
    }
  }

  // Kiểm tra ghế có bị người khác giữ không
  isReservedByOthers(seatId: string): boolean {
    return this.reservedByOthers[seatId] === true;
  }

  // Kiểm tra ghế có thể chọn không (không bị booked và không bị reserved)
  canSelectSeat(seatId: string): boolean {
    return !this.isBooked(seatId) && !this.isReservedByOthers(seatId);
  }
}
