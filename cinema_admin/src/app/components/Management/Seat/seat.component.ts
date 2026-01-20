import { OnInit, Component } from '@angular/core';

import { Router } from '@angular/router';
import { MessageService, ConfirmationService } from 'primeng/api';
import { Seat } from 'src/app/models/seat.model';
import { SeatService } from 'src/app/services/seat.service';

@Component({
  templateUrl: './seat.component.html',
})
export class SeatComponent implements OnInit {
  constructor(
    private seatService: SeatService,
    private messageService: MessageService,
    private confirmationService: ConfirmationService,
    private router: Router
  ) {}
  seats: Seat[];
  ngOnInit(): void {
    this.seatService.findAll().then((res) => {
      console.log(res);
      this.seats = res as Seat[];
    });
  }
  confirmDelete(seatId: number): void {
    this.confirmationService.confirm({
      key: 'confirmDialog',
      message: 'Bạn có chắc muốn xóa ghế này?',
      header: 'Xác nhận xóa',
      icon: 'pi pi-exclamation-triangle',
      acceptLabel: 'Xóa',
      rejectLabel: 'Hủy',
      accept: () => {
        this.delete(seatId);
      },
    });
  }
  confirmUpdate(seatId: number): void {
    this.confirmationService.confirm({
      key: 'confirmDialog',
      message: 'Bạn có chắc muốn sửa ghế này?',
      header: 'Xác nhận sửa',
      icon: 'pi pi-pencil',
      acceptLabel: 'Sửa',
      rejectLabel: 'Hủy',
      accept: () => {
        this.update(seatId);
      },
    });
  }
  update(seatId: number) {
    this.router.navigate(['/admin/edit-seat', seatId]);
  }
  delete(id: number) {
    console.log(id);
    this.seatService.delete(id).then(
      (res) => {
        this.messageService.add({
          severity: 'success',
          summary: 'Thành công',
          detail: 'Xoá phòng thành công',
        });
        this.seatService.findAll().then((res) => {
          this.seats = res as Seat[];
        });
      },
      (err) => {
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: 'Xóa phòng thất bại',
        });
      }
    );
  }

  getSeatTypeName(seatType: number): string {
    switch (seatType) {
      case 1:
        return 'Thường';
      case 2:
        return 'VIP';
      case 3:
        return 'Đôi';
      default:
        return 'Khác';
    }
  }
}
