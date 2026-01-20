import { Component, OnInit } from '@angular/core';
import { Router } from '@angular/router';
import { MessageService } from 'primeng/api';
import { PaymentService } from 'src/app/services/payment.service';

@Component({
  selector: 'app-ticket-history',
  templateUrl: './ticket-history.component.html',
  styleUrls: ['./ticket-history.component.css'],
})
export class TicketHistoryComponent implements OnInit {
  history: any[] = [];
  loading = false;
  errorMessage = '';
  accountEmail: string | null = null;

  constructor(
    private paymentService: PaymentService,
    private messageService: MessageService,
    private router: Router
  ) {}

  ngOnInit(): void {
    const accountStr = localStorage.getItem('account');
    const account = accountStr ? JSON.parse(accountStr) : null;
    this.accountEmail = account?.email || account?.Email || null;

    if (!this.accountEmail) {
      this.errorMessage =
        'Bạn cần đăng nhập để xem lịch sử đặt vé. Vui lòng đăng nhập lại.';
      return;
    }

    this.loadHistory();
  }

  async loadHistory(): Promise<void> {
    this.loading = true;
    this.errorMessage = '';
    try {
      const response = await this.paymentService.getHistoryByEmail(
        this.accountEmail!
      );
      const payload = (response as any) ?? {};
      const data = payload.data ?? payload.Data ?? payload;
      this.history = Array.isArray(data) ? data : [];
      if (this.history.length === 0) {
        this.errorMessage = 'Chưa có vé nào được đặt với email này.';
      }
    } catch (err) {
      console.error('Load ticket history error', err);
      this.errorMessage =
        'Không thể tải lịch sử vé. Vui lòng thử lại hoặc liên hệ hỗ trợ.';
      this.messageService.add({
        severity: 'error',
        summary: 'Lỗi',
        detail: this.errorMessage,
      });
    } finally {
      this.loading = false;
    }
  }

  seatsText(item: any): string {
    return (item?.seats || item?.Seats || []).join(', ');
  }

  combosText(item: any): string {
    const combos = item?.combos || item?.Combos || [];
    if (!combos.length) return 'Không có combo';
    return combos
      .map((c: any) => `${c.name || c.Name} x${c.quantity || c.Quantity}`)
      .join(', ');
  }

  paymentLabel(type: number): string {
    if (type === 2) return 'ZaloPay';
    if (type === 1) return 'Tiền mặt';
    return 'Khác';
  }

  goToTicket(item: any) {
    const paymentId = item?.paymentId || item?.PaymentId;
    if (paymentId) {
      this.router.navigate(['/ticket-details', paymentId]);
    }
  }
}
