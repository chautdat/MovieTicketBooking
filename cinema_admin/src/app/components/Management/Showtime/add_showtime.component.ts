import { DatePipe } from '@angular/common';
import { Component, OnInit } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { Router } from '@angular/router';
import { MessageService } from 'primeng/api';
import { Cinema } from 'src/app/models/cinema.model';
import { Movie } from 'src/app/models/movie.model';
import { Room } from 'src/app/models/room.model';
import { ShowTime } from 'src/app/models/showtime.model';
import { Sub } from 'src/app/models/sub.model';
import { CinemaService } from 'src/app/services/cinema.service';
import { MovieService } from 'src/app/services/movie.service';
import { RoomService } from 'src/app/services/room.service';
import { ShowtimeService } from 'src/app/services/showtime.service';
import { SubService } from 'src/app/services/sub.service';

@Component({
  templateUrl: './add_showtime.component.html',
})
export class AddShowtimeComponent implements OnInit {
  addShowtimeForm: FormGroup;
  constructor(
    private roomService: RoomService,
    private cinemaService: CinemaService,
    private formBuilder: FormBuilder,
    private movieService: MovieService,
    private showtimeService: ShowtimeService,
    private messageService: MessageService,
    private subService: SubService,
    private router: Router,
    private datePipe: DatePipe
  ) {}
  rooms: Room[];
  cinemas: Cinema[];
  movies: Movie[];
  subs: Sub[];
  ngOnInit(): void {
    this.addShowtimeForm = this.formBuilder.group({
      showDate: ['', Validators.required],
      cinemaId: [0, Validators.required],
      movieId: [0, Validators.required],
      subId: [0, Validators.required],
      roomId: [0, Validators.required],
    });
    this.cinemaService.findAll().then((res) => {
      console.log('Cinema API Response in Add Showtime:', res);
      const resp: any = res;
      const data = resp?.data ?? resp?.Data ?? resp ?? [];
      const list = Array.isArray(data) ? data : [];

      this.cinemas = list.map((x: any) => ({
        id: x.id ?? x.Id,
        name: x.name ?? x.Name,
        city: x.city ?? x.City,
        district: x.district ?? x.District,
        status: x.status ?? x.Status,
      })) as Cinema[];

      this.cinemas = [
        { id: -1, name: 'Chọn Rạp', city: 'No', district: 'No', status: true },
        ...this.cinemas,
      ];
      console.log('Processed Cinemas in Add Showtime:', this.cinemas);
    });
    this.subService.findAll().then((res) => {
      console.log('Sub API Response in Add Showtime:', res);
      const resp: any = res;
      const data = resp?.data ?? resp?.Data ?? resp ?? [];
      this.subs = Array.isArray(data) ? data : [];
      console.log('Processed Subs in Add Showtime:', this.subs);
    });
    this.movieService.findAll().then((res) => {
      console.log('Movie API Response in Add Showtime:', res);
      const resp: any = res;
      const data = resp?.data ?? resp?.Data ?? resp ?? [];
      this.movies = Array.isArray(data) ? data : [];
      console.log('Processed Movies in Add Showtime:', this.movies);
    });

    this.addShowtimeForm.get('cinemaId')?.valueChanges.subscribe((cinemaId) => {
      if (cinemaId) {
        if (cinemaId == -1) {
          this.rooms = [];
        } else {
          this.updateRooms(cinemaId);
        }
      } else {
        this.rooms = [];
      }
    });
  }

  // Cập Nhật Lại List Rooms Khi Cinema Được Chọn
  updateRooms(cinemaId: number): void {
    this.roomService.findByCinemaId(cinemaId).then((res) => {
      this.rooms = res as Room[];
      // Reset roomId if no rooms available
      this.addShowtimeForm.get('roomId')?.reset();
    });
  }
  add() {
    console.log('Form value:', this.addShowtimeForm.value);
    console.log('Form valid:', this.addShowtimeForm.valid);

    if (this.addShowtimeForm.valid) {
      const formValue = this.addShowtimeForm.value;

      // Kiểm tra showDate có giá trị không
      if (!formValue.showDate) {
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: 'Vui lòng chọn ngày giờ chiếu',
        });
        return;
      }

      // Format datetime thành yyyy-MM-dd HH:mm:ss để backend parse
      const dateObj = new Date(formValue.showDate);
      const year = dateObj.getFullYear();
      const month = String(dateObj.getMonth() + 1).padStart(2, '0');
      const day = String(dateObj.getDate()).padStart(2, '0');
      const hours = String(dateObj.getHours()).padStart(2, '0');
      const minutes = String(dateObj.getMinutes()).padStart(2, '0');
      const seconds = String(dateObj.getSeconds()).padStart(2, '0');
      const formattedDate = `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`;

      // Tạo payload với PascalCase để match C# model
      const payload: any = {
        ShowDate: formattedDate, // PascalCase
        CinemaId: Number(formValue.cinemaId),
        RoomId: Number(formValue.roomId),
        MovieId: Number(formValue.movieId),
        SubId: Number(formValue.subId),
        Status: true,
      };

      console.log('Payload gửi lên API:', payload);
      this.showtimeService.create(payload).then(
        (res) => {
          console.log('API Response:', res);
          this.messageService.add({
            severity: 'success',
            summary: 'Thành công',
            detail: 'Thêm Suất Chiếu thành công',
          });
          setTimeout(() => {
            this.router.navigate(['/admin/showtime']);
          }, 2000);
        },
        (err) => {
          console.error('API Error:', err);
          console.error('Error response:', err.error);
          console.error('Error status:', err.status);
          this.messageService.add({
            severity: 'error',
            summary: 'Lỗi',
            detail:
              err.error?.message || err.message || 'Thêm Suất Chiếu thất bại',
          });
        }
      );
    } else {
      this.messageService.add({
        severity: 'error',
        summary: 'Lỗi',
        detail: 'Vui lòng nhập đủ thông tin',
      });
    }
  }
}
