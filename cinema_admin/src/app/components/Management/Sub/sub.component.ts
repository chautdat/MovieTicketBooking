import { OnInit, Component } from '@angular/core';
import { Router } from '@angular/router';
import { MessageService, ConfirmationService } from 'primeng/api';
import { Sub } from 'src/app/models/sub.model';
import { SubService } from 'src/app/services/sub.service';

@Component({
  templateUrl: './sub.component.html',
})
export class SubComponent implements OnInit {
  constructor(
    private subService: SubService,
    private messageService: MessageService,
    private confirmationService: ConfirmationService,
    private router: Router
  ) {}
  subs: Sub[];
  editDialogVisible = false;
  selectedSub: Sub | null = null;
  ngOnInit(): void {
    this.subService.findAll().then((res) => {
      this.subs = res as Sub[];
    });
  }
  confirmDelete(subId: number): void {
    this.confirmationService.confirm({
      key: 'confirmDialog',
      message: 'Bạn có chắc muốn xóa phụ đề này?',
      header: 'Xác nhận xóa',
      icon: 'pi pi-exclamation-triangle',
      acceptLabel: 'Xóa',
      rejectLabel: 'Hủy',
      accept: () => {
        this.delete(subId);
      },
    });
  }
  confirmUpdate(subId: number): void {
    // Lấy thông tin phụ đề và mở dialog sửa
    const sub = this.subs.find((s) => s.id === subId);
    if (sub) {
      // Clone object để tránh sửa trực tiếp trên bảng
      this.selectedSub = { ...sub };
      this.editDialogVisible = true;
    }
  }

  onEditSubmit() {
    if (!this.selectedSub) return;
    this.subService.edit(this.selectedSub).then(
      (res) => {
        this.messageService.add({
          severity: 'success',
          summary: 'Thành công',
          detail: 'Cập nhật phụ đề thành công',
        });
        this.editDialogVisible = false;
        // Reload lại danh sách
        this.subService.findAll().then((res) => {
          this.subs = res as Sub[];
        });
      },
      (err) => {
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: 'Cập nhật phụ đề thất bại',
        });
      }
    );
  }
  delete(id: number) {
    this.subService.delete(id).then(
      (res) => {
        this.messageService.add({
          severity: 'success',
          summary: 'Thành công',
          detail: 'Xoá phòng thành công',
        });
        this.subService.findAll().then((res) => {
          this.subs = res as Sub[];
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
}
