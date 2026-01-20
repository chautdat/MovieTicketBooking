import { AccountService } from './../../services/account.service';
import {
  ChangeDetectorRef,
  Component,
  ElementRef,
  OnInit,
  AfterViewInit,
} from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { Router } from '@angular/router';
import * as moment from 'moment';
import { MessageService } from 'primeng/api';
import { Account, AccountLogin } from 'src/app/models/account.model';
import { AuthService } from 'src/app/services/auth.service';
import { jwtDecode } from 'jwt-decode';

declare let google: any;

interface DecodedToken {
  sub: string;
  email: string;
  name: string;
}

@Component({
  templateUrl: './login_signup.component.html',
  styleUrls: ['./login_signup.component.css'],
})
export class Login_SignupComponent implements OnInit, AfterViewInit {
  signupForm: FormGroup;
  loginForm: FormGroup;
  randomNumber = Math.floor(100000 + Math.random() * 900000);
  newAccount: Account;
  account: Account;
  authenticatedAccount: boolean;

  constructor(
    private el: ElementRef,
    private formBuilder: FormBuilder,
    private accountService: AccountService,
    private router: Router,
    private cdr: ChangeDetectorRef,
    private messageService: MessageService,
    private authService: AuthService
  ) {
    this.signupForm = this.formBuilder.group({
      username: ['', Validators.required],
      email: ['', [Validators.required, Validators.email]],
      phone: ['', Validators.required],
      gender: ['', Validators.required],
      birthday: ['', Validators.required],
      password: ['', Validators.required],
      confirmPassword: ['', Validators.required],
    });

    this.loginForm = this.formBuilder.group({
      emailLogin: ['', [Validators.required, Validators.email]],
      passwordLogin: ['', Validators.required],
    });
  }

  ngOnInit(): void {}

  ngAfterViewInit(): void {
    this.loadGoogleSignIn();
  }

  async signUp(): Promise<void> {
    // Kiểm tra mật khẩu xác nhận
    if (
      this.signupForm.value.password !== this.signupForm.value.confirmPassword
    ) {
      this.messageService.add({
        severity: 'error',
        summary: 'Xác nhận lại mật khẩu',
        detail:
          'Mật khẩu xác nhận không trùng với mật khẩu bạn tạo. Vui lòng nhập lại',
        life: 2000, // 2 giây
      });
      return;
    }

    // Kiểm tra tính hợp lệ của form
    if (!this.signupForm.valid) {
      this.messageService.add({
        severity: 'error',
        summary: 'Đăng ký thất bại',
        detail: 'Vui lòng nhập đầy đủ thông tin',
        life: 2000, // 2 giây
      });
      return;
    }

    try {
      // Định dạng ngày sinh - Format YYYY-MM-DD cho C# DateTime
      const birthday = this.signupForm.value.birthday;
      console.log('Birthday input:', birthday);

      const formattedBirthday = moment(birthday, 'DD/MM/YYYY').format(
        'YYYY-MM-DD'
      );
      console.log('Formatted birthday:', formattedBirthday);

      // Khởi tạo đối tượng newAccount
      this.newAccount = {
        id: 0,
        username: this.signupForm.value.username,
        email: this.signupForm.value.email,
        password: this.signupForm.value.password,
        phone: this.signupForm.value.phone,
        gender: this.signupForm.value.gender,
        birthday: formattedBirthday,
        securitycode: this.randomNumber.toString(),
        verify: 0,
        role: 1,
        created: new Date().toISOString().split('T')[0],
      };

      console.log(
        'Sending account data:',
        JSON.stringify(this.newAccount, null, 2)
      );

      // Tạo tài khoản
      const createRes = await this.accountService.create(this.newAccount);
      console.log('Create response:', createRes);

      // Kiểm tra response
      if (
        !createRes ||
        createRes.Status === false ||
        createRes.status === false
      ) {
        this.messageService.add({
          severity: 'error',
          summary: 'Đăng ký thất bại',
          detail:
            createRes?.Message ||
            createRes?.message ||
            'Không thể tạo tài khoản. Vui lòng thử lại.',
          life: 2500, // 2.5 giây
        });
        return;
      }

      // Tìm account vừa tạo
      const accountRes = await this.accountService.findByEmail(
        this.newAccount.email
      );

      if (!accountRes) {
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: 'Không tìm thấy tài khoản vừa tạo',
          life: 2000, // 2 giây
        });
        return;
      }

      this.account = accountRes;
      localStorage.setItem('account', JSON.stringify(this.account));

      // Hiển thị thông báo thành công
      this.messageService.add({
        severity: 'success',
        summary: 'Đăng ký thành công',
        detail: 'Chào mừng bạn đến với DQP CINEMA!',
        life: 2000,
      });

      // Tự động chuyển về trang chủ sau 1 giây
      setTimeout(() => {
        this.router.navigate(['/home']);
      }, 1000);
    } catch (error: any) {
      console.error('Error during signup:', error);
      this.messageService.add({
        severity: 'error',
        summary: 'Đăng ký thất bại',
        detail:
          error?.error?.Message ||
          error?.error?.message ||
          error?.message ||
          'Đã có lỗi xảy ra. Vui lòng thử lại.',
        life: 2500, // 2.5 giây - lỗi quan trọng
      });
    }
  }

  async login(): Promise<void> {
    if (!this.loginForm.valid) {
      this.messageService.add({
        severity: 'error',
        summary: 'Đăng nhập thất bại',
        detail: 'Bạn vui lòng nhập đầy đủ thông tin',
        life: 2000, // 2 giây
      });
      return;
    }

    const loginAccount: AccountLogin = {
      email: this.loginForm.value.emailLogin,
      password: this.loginForm.value.passwordLogin,
    };

    try {
      const res = await this.accountService.login(loginAccount);

      if (res.status) {
        this.account = res.data;
        console.log(this.account);

        // BỎ verify check - mọi account đã tự động verify khi đăng ký
        // if (this.account.verify !== 1) { ... }

        this.accountService.setAccount(this.account);
        this.messageService.add({
          severity: 'success',
          summary: 'Đăng nhập thành công',
          detail: 'Chào mừng bạn quay trở lại!',
          life: 1500,
        });
        this.router.navigate(['/home']);
      } else {
        this.messageService.add({
          severity: 'error',
          summary: 'Đăng nhập thất bại',
          detail: 'Email hoặc mật khẩu không đúng',
          life: 2500,
        });
      }
    } catch (error) {
      console.error('Login error:', error);
      this.messageService.add({
        severity: 'error',
        summary: 'Đăng nhập thất bại',
        detail: 'Đã có lỗi xảy ra. Vui lòng thử lại.',
        life: 2500,
      });
    }
  }

  toggleSignUp(event: Event): void {
    event.preventDefault();
    const forms = this.el.nativeElement.querySelector('.forms');
    forms.classList.toggle('show-signup');
  }

  loadGoogleSignIn(): void {
    if (typeof google !== 'undefined') {
      google.accounts.id.initialize({
        client_id:
          '431046856348-tqmndkgqdfuudqvp3n0j8ltvdqoqmtr2.apps.googleusercontent.com',
        callback: this.handleGoogleResponse.bind(this),
      });

      google.accounts.id.renderButton(
        document.getElementById('googleSignInButton'),
        { theme: 'outline', size: 'large', width: 370 }
      );
    }
  }

  handleGoogleResponse(response: any): void {
    if (response.credential) {
      const idToken = response.credential;

      try {
        const decodedToken: DecodedToken = jwtDecode(idToken);
        console.log('Decoded token:', decodedToken);

        this.authService.googleRegister(idToken).subscribe(
          (res: any) => {
            if (res && res.status) {
              this.account = res.data;
              this.accountService.setAccount(this.account);

              this.messageService.add({
                severity: 'success',
                summary: 'Đăng nhập thành công',
                detail: 'Chào mừng bạn đến với DQP CINEMA!',
              });

              this.router.navigate(['/home']);
            } else {
              this.messageService.add({
                severity: 'error',
                summary: 'Đăng nhập thất bại',
                detail: res?.message || 'Không thể đăng nhập bằng Google',
              });
            }
          },
          (error) => {
            console.error('Google login error:', error);
            this.messageService.add({
              severity: 'error',
              summary: 'Đăng nhập thất bại',
              detail: 'Đã có lỗi xảy ra khi đăng nhập bằng Google',
            });
          }
        );
      } catch (error) {
        console.error('Error decoding token:', error);
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: 'Không thể xác thực với Google',
        });
      }
    }
  }

  togglePasswordVisibility(event: Event): void {
    event.preventDefault();
    const icon = event.target as HTMLElement;
    const input = icon.previousElementSibling as HTMLInputElement;

    if (input) {
      if (input.type === 'password') {
        input.type = 'text';
        icon.classList.remove('bx-hide');
        icon.classList.add('bx-show');
      } else {
        input.type = 'password';
        icon.classList.remove('bx-show');
        icon.classList.add('bx-hide');
      }
    }
  }
}
