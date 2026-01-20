import { MessageService, ConfirmationService } from 'primeng/api';
import { OnInit, Component } from '@angular/core';
import { Router } from '@angular/router';
import { Payment } from 'src/app/models/payment.model';
import { PaymentService } from 'src/app/services/payment.service';

@Component({
  templateUrl: './payment.component.html',
})
export class PaymentComponent implements OnInit {
  payments: Payment[] = [];
  sortedPayments: Payment[] = [];
  currentSortColumn: string = '';
  sortDirection: 'asc' | 'desc' = 'asc';

  constructor(
    private paymentService: PaymentService,
    private messageService: MessageService,
    private confirmationService: ConfirmationService,
    private router: Router
  ) {}

  ngOnInit(): void {
    this.loadPayments();
  }

  loadPayments(): void {
    this.paymentService.findAll().then((res) => {
      this.payments = res as Payment[];
      this.sortedPayments = [...this.payments]; // Sao chép dữ liệu ban đầu để sử dụng cho sắp xếp
    });
  }

  confirmDelete(paymentId: number): void {
    this.confirmationService.confirm({
      key: 'confirmDialog',
      message: 'Bạn có chắc muốn xóa giao dịch này?',
      header: 'Xác nhận xóa',
      icon: 'pi pi-exclamation-triangle',
      acceptLabel: 'Xóa',
      rejectLabel: 'Hủy',
      accept: () => {
        this.deletePayment(paymentId);
      },
    });
  }

  async deletePayment(id: number): Promise<void> {
    try {
      const res: any = await this.paymentService.delete(id);
      console.log('Delete payment response:', res);

      const isSuccess = res?.Status === true || res?.status === true;

      if (isSuccess) {
        this.messageService.add({
          severity: 'success',
          summary: 'Thành công',
          detail: 'Đã xóa giao dịch',
        });
        this.loadPayments();
      } else {
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: res?.Message || res?.message || 'Xóa thất bại',
        });
      }
    } catch (err: any) {
      console.error('Delete payment error:', err);
      this.messageService.add({
        severity: 'error',
        summary: 'Lỗi',
        detail: err?.error?.Message || err?.message || 'Xóa thất bại',
      });
    }
  }

  sortTable(column: string): void {
    if (this.currentSortColumn === column) {
      this.sortDirection = this.sortDirection === 'asc' ? 'desc' : 'asc';
    } else {
      this.currentSortColumn = column;
      this.sortDirection = 'asc';
    }

    this.sortedPayments.sort((a, b) => {
      let comparison = 0;

      if (a[column] > b[column]) {
        comparison = 1;
      } else if (a[column] < b[column]) {
        comparison = -1;
      }

      return this.sortDirection === 'asc' ? comparison : -comparison;
    });
  }

  getSortIcon(column: string): string {
    if (this.currentSortColumn === column) {
      return this.sortDirection === 'asc'
        ? 'bx bx-up-arrow-alt'
        : 'bx bx-down-arrow-alt';
    }
    return 'bx bx-sort';
  }
}
