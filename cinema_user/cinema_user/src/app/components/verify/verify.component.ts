import { Component, OnInit } from '@angular/core';
import { ActivatedRoute, Router } from '@angular/router';
import { AccountService } from '../../services/account.service';
import { MessageService } from 'primeng/api';

@Component({
  selector: 'app-verify',
  templateUrl: './verify.component.html',
  styleUrls: ['./verify.component.css'],
})
export class VerifyComponent implements OnInit {
  email: string = '';
  code: string = '';
  verifying: boolean = true;
  success: boolean = false;
  message: string = '';

  constructor(
    private route: ActivatedRoute,
    public router: Router,
    private accountService: AccountService,
    private messageService: MessageService
  ) {}

  ngOnInit(): void {
    // Lấy email và code từ URL query params
    this.route.queryParams.subscribe((params) => {
      this.email = params['email'] || '';
      this.code = params['code'] || '';

      if (this.email && this.code) {
        this.verifyEmail();
      } else {
        this.verifying = false;
        this.message = 'Thiếu thông tin xác thực. Vui lòng kiểm tra lại link.';
      }
    });
  }

  async verifyEmail() {
    try {
      const response: any = await this.accountService.verifyEmail(
        this.email,
        this.code
      );

      this.verifying = false;
      this.success = true;
      this.message = response.message || 'Xác thực email thành công!';

      this.messageService.add({
        severity: 'success',
        summary: 'Thành công',
        detail: this.message,
        life: 3000,
      });

      // Chuyển về trang login sau 3 giây
      setTimeout(() => {
        this.router.navigate(['/login']);
      }, 3000);
    } catch (error: any) {
      this.verifying = false;
      this.success = false;
      this.message =
        error.error?.message || 'Xác thực thất bại. Vui lòng thử lại.';

      this.messageService.add({
        severity: 'error',
        summary: 'Lỗi',
        detail: this.message,
        life: 3000,
      });
    }
  }
}
