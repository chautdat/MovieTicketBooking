import { PaymentService } from 'src/app/services/payment.service';
import { Injectable } from '@angular/core';
import { CanActivate, Router } from '@angular/router';
import { AccountService } from './account.service';
import { Account } from '../models/account.model';
import { MessageService } from 'primeng/api';
@Injectable()
export class BlockTicketDetailsService implements CanActivate {
  constructor(private paymentService: PaymentService, private router: Router) {}

  canActivate() {
    // Cho phép nếu vừa thanh toán xong HOẶC đã đăng nhập
    if (this.paymentService.isPassed()) {
      return true;
    }

    // Kiểm tra đã đăng nhập chưa
    const account = localStorage.getItem('account');
    if (account) {
      return true;
    }

    // Chưa đăng nhập thì chuyển về trang login
    this.router.navigate(['/login']);
    return false;
  }
}
