import { Component, ElementRef, OnInit, ViewChild } from '@angular/core';
import { Show } from 'src/app/models/show.model';
import { ShowAPIService } from 'src/app/services/showAPI.service';
import * as moment from 'moment';
import { MovieService } from 'src/app/services/movie.service';
import { Movie } from 'src/app/models/movie.model';
import { ShowTime } from 'src/app/models/showtime.model';
import { DatePipe } from '@angular/common';
import { ShowTimeService } from 'src/app/services/showTime.service';
import { ActivatedRoute, Router } from '@angular/router';
import { CinemaService } from 'src/app/services/cinema.service';
import { Cinema } from 'src/app/models/cinema.model';
import { DomSanitizer, SafeUrl } from '@angular/platform-browser';

@Component({
  templateUrl: './homecinema.component.html',
  styleUrls: ['./homecinema.component.css'],
})
export class HomeCinemaComponent implements OnInit {
  todayDate1: Date = new Date();
  todayDate2: Date = new Date();
  todayDate3: Date = new Date();
  todayDate4: Date = new Date();
  todayDate5: Date = new Date();
  todayDate6: Date = new Date();
  todayDate7: Date = new Date();
  myParam: string | undefined;
  date1: number;
  date2: number;
  date3: number;
  date4: number;
  date5: number;
  date6: number;
  date7: number;

  constructor(
    private movieService: MovieService,
    private datePipe: DatePipe,
    private showTimeService: ShowTimeService,
    private router: Router,
    private route: ActivatedRoute,
    private cinemaService: CinemaService
  ) {}
  movies: Movie[] = [];
  displayMovies: Movie[] = [];
  dateSelected: Date;
  cinemas: Cinema[] = [];
  cinemaId: number = 0;
  dateSelectedString: string;
  hoursString: string;
  ngOnInit() {
    this.route.queryParams.subscribe((params) => {
      this.myParam = params['status'];
      if (this.myParam == 'false') {
        alert('Hiện không có suất chiếu phù hợp');
      }
    });

    // Setup dates
    this.date1 = this.todayDate1.setDate(this.todayDate1.getDate() + 0);
    this.date2 = this.todayDate2.setDate(this.todayDate2.getDate() + 1);
    this.date3 = this.todayDate3.setDate(this.todayDate3.getDate() + 2);
    this.date4 = this.todayDate4.setDate(this.todayDate4.getDate() + 3);
    this.date5 = this.todayDate5.setDate(this.todayDate5.getDate() + 4);
    this.date6 = this.todayDate6.setDate(this.todayDate6.getDate() + 5);
    this.date7 = this.todayDate7.setDate(this.todayDate7.getDate() + 6);

    this.dateSelected = new Date();
    this.dateSelectedString = this.datePipe.transform(
      this.dateSelected,
      'dd/MM/yyyy'
    );

    // Load cinemas
    this.cinemaService.findAll().then(
      (res) => {
        console.log('Cinema API Response:', res);
        const data = res?.data ?? res?.Data ?? res ?? [];
        this.cinemas = Array.isArray(data) ? data : [];
        console.log('Cinemas loaded:', this.cinemas);

        if (this.cinemas.length > 0) {
          this.cinemaId = this.cinemas[0]?.id ?? 0;
          console.log('Selected cinemaId:', this.cinemaId);
          this.loadMovies();
        } else {
          console.warn('No cinemas found!');
          this.movies = [];
          this.displayMovies = [];
        }
      },
      (err) => {
        console.error('Error loading cinemas:', err);
      }
    );
  }
  selectCinema(evt: any) {
    const selectedId = Number(evt.target.value);
    this.cinemaId = Number.isFinite(selectedId) ? selectedId : 0;
    console.log('Cinema selected:', this.cinemaId);
    if (this.cinemaId > 0) {
      this.loadMovies();
    }
  }

  check(evt: any) {
    var value: any = evt.target.value;
    console.log('Date selected:', value);
    this.dateSelectedString = value;
    if (this.cinemaId > 0) {
      this.loadMovies();
    }
  }
  convertDateToString(date: Date) {
    const formattedDate = moment(date).format('DD-MM-YYYY');
    console.log('AAAAAAAAAAAAAAAAAAAAa', formattedDate);
    return formattedDate;
  }
  checkHours(hours: string): boolean {
    // Legacy, replaced by isShowtimeDisabled
    return false;
  }

  // Phương thức để cắt chuỗi showDate
  getFormattedDate(date: string): string {
    const dt = this.toDate(date);
    return this.datePipe.transform(dt, 'HH:mm') || '';
  }

  // Kiểm tra suất chiếu đã qua hoặc không hợp lệ
  isShowtimeDisabled(showTime: ShowTime): boolean {
    const dt = this.toDate(showTime.showDate);
    if (!dt) return true;
    const now = new Date();
    return dt.getTime() <= now.getTime();
  }

  private toDate(value: string): Date {
    if (!value) return null;

    // Xử lý format "dd/MM/yyyy HH:mm" từ API
    // Ví dụ: "04/01/2026 16:30"
    const parts = value.split(' ');
    if (parts.length >= 2) {
      const dateParts = parts[0].split('/');
      const timeParts = parts[1].split(':');

      if (dateParts.length === 3) {
        const day = parseInt(dateParts[0], 10);
        const month = parseInt(dateParts[1], 10) - 1; // Month is 0-indexed
        const year = parseInt(dateParts[2], 10);
        const hours = timeParts.length >= 1 ? parseInt(timeParts[0], 10) : 0;
        const minutes = timeParts.length >= 2 ? parseInt(timeParts[1], 10) : 0;

        const d = new Date(year, month, day, hours, minutes);
        return isNaN(d.getTime()) ? null : d;
      }
    }

    // Fallback: thử parse trực tiếp
    const d = new Date(value);
    return isNaN(d.getTime()) ? null : d;
  }

  private loadMovies() {
    if (!this.dateSelectedString || !this.cinemaId) {
      console.warn('Missing dateSelectedString or cinemaId', {
        date: this.dateSelectedString,
        cinemaId: this.cinemaId,
      });
      this.movies = [];
      this.displayMovies = [];
      return;
    }

    console.log('Loading movies for:', {
      date: this.dateSelectedString,
      cinemaId: this.cinemaId,
    });

    this.movieService.findAll(this.dateSelectedString, this.cinemaId).then(
      (res) => {
        console.log('Movies API Response:', res);
        this.movies = this.normalizeMovies(res);
        console.log('Normalized movies:', this.movies);
        this.updateMovieSubs(this.movies);
        console.log('Display movies:', this.displayMovies);
      },
      (err) => {
        console.error('Error loading movies:', err);
        this.movies = [];
        this.displayMovies = [];
      }
    );
  }

  private normalizeMovies(res: any): Movie[] {
    const data = res?.data ?? res?.Data ?? res ?? [];
    if (!Array.isArray(data)) return [];
    return data.map((movie: any) => {
      const showtimesRaw = movie?.showtimes ?? movie?.Showtimes ?? [];
      const showtimes = this.normalizeShowtimes(showtimesRaw);
      return {
        id: movie?.id ?? movie?.Id,
        title: movie?.title ?? movie?.Title,
        description: movie?.description ?? movie?.Description,
        duration: movie?.duration ?? movie?.Duration,
        genre: movie?.genre ?? movie?.Genre,
        trailer: movie?.trailer ?? movie?.Trailer,
        actor: movie?.actor ?? movie?.Actor,
        publisher: movie?.publisher ?? movie?.Publisher,
        releaseDate: movie?.releaseDate ?? movie?.ReleaseDate,
        photo: movie?.photo ?? movie?.Photo,
        status: movie?.status ?? movie?.Status,
        age: movie?.age ?? movie?.Age,
        director: movie?.director ?? movie?.Director,
        listSubId: movie?.listSubId ?? movie?.ListSubId ?? [],
        listSubName: movie?.listSubName ?? movie?.ListSubName ?? [],
        showtimes: showtimes,
        subs: [],
      } as Movie;
    });
  }

  private normalizeShowtimes(raw: any): ShowTime[] {
    const items = Array.isArray(raw) ? raw : [];
    return items.map((item) => ({
      id: item?.id ?? item?.Id,
      cinemaName: item?.cinemaName ?? item?.CinemaName,
      subId: item?.subId ?? item?.SubId,
      subName: item?.subName ?? item?.SubName,
      showDate: item?.showDate ?? item?.ShowDate,
    }));
  }

  private updateMovieSubs(movies: Movie[]) {
    movies.forEach((m) => {
      const uniqueShowtimes = new Map<number, ShowTime>();
      m.showtimes.forEach((s) => {
        if (!uniqueShowtimes.has(s.subId)) {
          uniqueShowtimes.set(s.subId, s);
        }
      });
      m.subs = Array.from(uniqueShowtimes.values());
    });
    this.displayMovies = movies.filter((m) => m.showtimes.length > 0);
  }
}
