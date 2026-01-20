import { Component, OnInit } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { Account, AccountLogin } from 'src/app/models/account.model';
import * as moment from 'moment';
import { AccountService } from 'src/app/services/account.service';
import { Router } from '@angular/router';
import { MessageService } from 'primeng/api';

@Component({
  templateUrl: './profile.component.html',
  styleUrls: ['./profile.component.css'],
})
export class ProfileComponent implements OnInit {
  updateForm: FormGroup;
  showCurrentPassword: boolean = false;
  showNewPassword: boolean = false;
  showConfirmPassword: boolean = false;
  account: Account;

  constructor(
    private fb: FormBuilder,
    private accountService: AccountService,
    private router: Router,
    private messageService: MessageService
  ) {
    this.updateForm = this.fb.group(
      {
        username: ['', Validators.required],
        currentPassword: [''],
        newPassword: [''],
        confirmPassword: [''],
        email: ['', [Validators.required, Validators.email]],
        birthday: ['', Validators.required],
        phone: ['', [Validators.required, Validators.pattern(/^[0-9]{10}$/)]],
        gender: ['', Validators.required],
      },
      { validator: this.matchPassword('newPassword', 'confirmPassword') }
    );
  }

  ngOnInit(): void {
    this.loadAccountData();
  }

  loadAccountData(): void {
    this.accountService.getAccount().subscribe((account) => {
      if (account) {
        this.account = account;
        this.populateForm();
      } else {
        const accountData = localStorage.getItem('account');
        if (accountData) {
          this.account = JSON.parse(accountData);
          this.populateForm();
        } else {
          this.messageService.add({
            severity: 'warn',
            summary: 'Cảnh báo',
            detail:
              'Không tìm thấy thông tin tài khoản. Vui lòng đăng nhập lại.',
            life: 2500,
          });
          this.router.navigate(['/login']);
        }
      }
    });
  }

  populateForm(): void {
    if (this.account) {
      // Convert birthday from DD/MM/YYYY to YYYY-MM-DD for date input
      let birthdayFormatted = '';
      if (this.account.birthday) {
        const birthday = moment(this.account.birthday, [
          'DD/MM/YYYY',
          'YYYY-MM-DD',
        ]);
        if (birthday.isValid()) {
          birthdayFormatted = birthday.format('YYYY-MM-DD');
        }
      }

      this.updateForm.patchValue({
        username: this.account.username || '',
        email: this.account.email || '',
        phone: this.account.phone || '',
        birthday: birthdayFormatted,
        gender: this.account.gender || '',
      });
    }
  }

  async onSubmit() {
    if (!this.updateForm.valid) {
      this.messageService.add({
        severity: 'error',
        summary: 'Lỗi',
        detail: 'Vui lòng điền đầy đủ thông tin hợp lệ',
        life: 2000,
      });
      return;
    }

    const accountData = this.updateForm.value;

    // Convert birthday from YYYY-MM-DD to DD/MM/YYYY HH:mm:ss for API
    const birthday = accountData.birthday;
    const formattedBirthday = moment(birthday, 'YYYY-MM-DD').format(
      'DD/MM/YYYY HH:mm:ss'
    );

    try {
      // Find current account by ID
      const res = await this.accountService.findAccountById(this.account.id);
      const accountFindById = res as Account;

      // Check if user wants to change password
      const wantsPasswordChange =
        accountData.newPassword || accountData.confirmPassword;

      if (wantsPasswordChange) {
        // Validate password change
        if (!accountData.currentPassword) {
          this.messageService.add({
            severity: 'error',
            summary: 'Lỗi',
            detail: 'Vui lòng nhập mật khẩu hiện tại để thay đổi mật khẩu',
            life: 2500,
          });
          return;
        }

        if (accountData.newPassword !== accountData.confirmPassword) {
          this.messageService.add({
            severity: 'error',
            summary: 'Lỗi',
            detail: 'Mật khẩu mới và mật khẩu xác nhận không khớp',
            life: 2500,
          });
          return;
        }

        // Verify current password
        const accountLogin: AccountLogin = {
          email: accountFindById.email,
          password: accountData.currentPassword,
        };

        const loginRes = await this.accountService.login(accountLogin);

        if (!loginRes.status) {
          this.messageService.add({
            severity: 'error',
            summary: 'Cập nhật thất bại',
            detail: 'Mật khẩu hiện tại không đúng',
            life: 2500,
          });
          return;
        }

        // Update with new password
        const updateAccount: Account = {
          id: this.account.id,
          username: accountData.username,
          password: accountData.newPassword,
          birthday: formattedBirthday,
          gender: accountData.gender,
          email: accountData.email,
          phone: accountData.phone,
          securitycode: accountFindById.securitycode,
          verify: accountFindById.verify,
        };

        await this.performUpdate(updateAccount);
      } else {
        // Update without password change
        const updateAccount: Account = {
          id: this.account.id,
          username: accountData.username,
          password: this.account.password,
          birthday: formattedBirthday,
          gender: accountData.gender,
          email: accountData.email,
          phone: accountData.phone,
          securitycode: accountFindById.securitycode,
          verify: accountFindById.verify,
        };

        await this.performUpdate(updateAccount);
      }
    } catch (error: any) {
      console.error('Error updating account:', error);
      this.messageService.add({
        severity: 'error',
        summary: 'Lỗi',
        detail:
          error?.error?.Message ||
          error?.message ||
          'Đã có lỗi xảy ra. Vui lòng thử lại.',
        life: 2500,
      });
    }
  }

  async performUpdate(updateAccount: Account): Promise<void> {
    try {
      const res = await this.accountService.update(updateAccount);

      if (res.status) {
        this.messageService.add({
          severity: 'success',
          summary: 'Cập nhật thành công',
          detail: 'Thông tin tài khoản đã được cập nhật',
          life: 1500,
        });

        // Update localStorage
        localStorage.removeItem('account');
        localStorage.setItem('account', JSON.stringify(updateAccount));

        // Update current account
        this.account = updateAccount;

        // Reset password fields
        this.updateForm.patchValue({
          currentPassword: '',
          newPassword: '',
          confirmPassword: '',
        });

        // Navigate to home after a short delay
        setTimeout(() => {
          this.router.navigate(['/home']);
        }, 1500);
      } else {
        this.messageService.add({
          severity: 'error',
          summary: 'Cập nhật thất bại',
          detail: res.message || 'Không thể cập nhật tài khoản',
          life: 2500,
        });
      }
    } catch (error: any) {
      console.error('Update error:', error);
      this.messageService.add({
        severity: 'error',
        summary: 'Lỗi',
        detail: 'Không thể cập nhật tài khoản',
        life: 2500,
      });
    }
  }

  onCancel(): void {
    this.router.navigate(['/home']);
  }

  togglePasswordVisibility(field: string): void {
    if (field === 'currentPassword') {
      this.showCurrentPassword = !this.showCurrentPassword;
    } else if (field === 'newPassword') {
      this.showNewPassword = !this.showNewPassword;
    } else if (field === 'confirmPassword') {
      this.showConfirmPassword = !this.showConfirmPassword;
    }
  }

  private matchPassword(passwordField: string, confirmPasswordField: string) {
    return (formGroup: FormGroup) => {
      const password = formGroup.get(passwordField)?.value;
      const confirmPassword = formGroup.get(confirmPasswordField)?.value;

      if (password && confirmPassword && password !== confirmPassword) {
        formGroup.get(confirmPasswordField)?.setErrors({ mismatch: true });
      } else {
        const errors = formGroup.get(confirmPasswordField)?.errors;
        if (errors && errors['mismatch']) {
          delete errors['mismatch'];
          formGroup
            .get(confirmPasswordField)
            ?.setErrors(Object.keys(errors).length ? errors : null);
        }
      }
    };
  }
}
