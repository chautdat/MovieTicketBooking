import { Component, OnInit } from '@angular/core';
import { Cinema } from 'src/app/models/cinema.model';
import { ShowTime, ShowTimeDetails } from 'src/app/models/showtime.model';
import { CinemaService } from 'src/app/services/cinema.service';
import { ShowtimeService } from 'src/app/services/showtime.service';
import { DropdownModule } from 'primeng/dropdown';
import { Router } from '@angular/router';
import { MessageService, ConfirmationService } from 'primeng/api';
@Component({
  templateUrl: './showtime.component.html',
  styleUrls: ['./showtime.component.css'],
})
export class ShowtimeComponent implements OnInit {
  constructor(
    private showTimeService: ShowtimeService,
    private cinemaService: CinemaService,
    private router: Router,
    private messageService: MessageService,
    private confirmationService: ConfirmationService
  ) {}
  showtimes: ShowTimeDetails[];
  filteredShowtimes: ShowTimeDetails[];
  cinemas: Cinema[];
  cinemaId: number;
  selectedCinema: Cinema; // Cinema được chọn
  sortAscending: boolean = true;
  ngOnInit(): void {
    this.showTimeService.findAll().then((res) => {
      this.showtimes = res as ShowTimeDetails[];
      this.filteredShowtimes = this.showtimes;
    });
    this.cinemaService.findAll().then((res) => {
      console.log('Cinema API Response in Showtime:', res);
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

      // Thêm tùy chọn "Xem tất cả" vào danh sách cinemas
      this.cinemas = [
        { id: 0, name: 'Xem tất cả', city: 'No', district: 'No', status: true },
        ...this.cinemas,
      ];
      console.log('Processed Cinemas in Showtime:', this.cinemas);
    });
  }
  confirmUpdate(showTimeId: number): void {
    this.confirmationService.confirm({
      key: 'confirmDialog',
      message: 'Bạn có chắc muốn sửa suất chiếu này?',
      header: 'Xác nhận sửa',
      icon: 'pi pi-pencil',
      acceptLabel: 'Sửa',
      rejectLabel: 'Hủy',
      accept: () => {
        this.update(showTimeId);
      },
    });
  }
  update(showTimeId: number) {
    this.router.navigate(['/admin/edit-showtime', showTimeId]);
  }

  onCinemaChange(cinema: Cinema) {
    if (cinema) {
      this.cinemaId = cinema.id;
      if (this.cinemaId == 0) {
        this.filteredShowtimes = this.showtimes;
      } else {
        this.showTimeService.findAllByCinema(this.cinemaId).then((res) => {
          this.filteredShowtimes = res as ShowTimeDetails[];
        });
      }
    } else {
      this.filteredShowtimes = this.showtimes; // Nếu không chọn cinema nào thì hiển thị tất cả
    }
  }
  confirmDelete(showTimeId: number): void {
    this.confirmationService.confirm({
      key: 'confirmDialog',
      message: 'Bạn có chắc muốn xóa suất chiếu này?',
      header: 'Xác nhận xóa',
      icon: 'pi pi-exclamation-triangle',
      acceptLabel: 'Xóa',
      rejectLabel: 'Hủy',
      accept: () => {
        this.delete(showTimeId);
      },
    });
  }

  delete(id: number) {
    this.showTimeService.delete(id).then(
      (res) => {
        console.log(res);
        this.messageService.add({
          severity: 'success',
          summary: 'Thành công',
          detail: 'Xoá Suất Chiếu thành công',
        });
        this.showTimeService.findAll().then((resp) => {
          console.log(resp);
          this.filteredShowtimes = resp as ShowTimeDetails[];
        });
      },
      (err) => {
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: 'Xóa Suất Chiếu thất bại',
        });
      }
    );
  }
  sort() {
    this.filteredShowtimes.sort((a, b) => {
      if (this.sortAscending) {
        return a.id - b.id; // Sắp xếp tăng dần
      } else {
        return b.id - a.id; // Sắp xếp giảm dần
      }
    });
    this.sortAscending = !this.sortAscending;
  }
}
