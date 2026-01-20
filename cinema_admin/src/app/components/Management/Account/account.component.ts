import { OnInit, Component } from '@angular/core';
import { Account } from 'src/app/models/account.model';
import { Cinema } from 'src/app/models/cinema.model';
import { AccountService } from 'src/app/services/account.service';
import { CinemaService } from 'src/app/services/cinema.service';
import { MessageService, ConfirmationService } from 'primeng/api';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';

@Component({
  templateUrl: './account.component.html',
})
export class AccountComponent implements OnInit {
  constructor(
    private accountService: AccountService,
    private messageService: MessageService,
    private confirmationService: ConfirmationService,
    private fb: FormBuilder
  ) {}
  accounts: Account[] = [];
  editVisible = false;
  editForm: FormGroup;
  editingAccount: Account | null = null;

  loadAccounts() {
    this.accountService.findAll().then((res) => {
      this.accounts = res as Account[];
    });
  }

  ngOnInit(): void {
    this.editForm = this.fb.group({
      username: ['', Validators.required],
      email: ['', [Validators.required, Validators.email]],
      phone: ['', Validators.required],
      verify: [0],
    });
    this.loadAccounts();
  }

  async deleteAccount(acc: Account) {
    this.confirmationService.confirm({
      key: 'confirmDialog',
      message: `Bạn có chắc muốn xóa tài khoản "${acc.username}"?`,
      header: 'Xác nhận xóa',
      icon: 'pi pi-exclamation-triangle',
      acceptLabel: 'Xóa',
      rejectLabel: 'Hủy',
      accept: async () => {
        try {
          const res: any = await this.accountService.delete(acc.id);
          console.log('Delete response:', res);

          // Kiểm tra nhiều format response
          const isSuccess =
            res?.Status === true ||
            res?.status === true ||
            res?.Status === 'true';

          if (isSuccess) {
            this.messageService.add({
              severity: 'success',
              summary: 'Thành công',
              detail: 'Đã xóa tài khoản',
            });
            this.loadAccounts();
          } else {
            this.messageService.add({
              severity: 'error',
              summary: 'Lỗi',
              detail: res?.Message || res?.message || 'Xóa thất bại',
            });
          }
        } catch (err: any) {
          console.error('Delete error:', err);
          this.messageService.add({
            severity: 'error',
            summary: 'Lỗi',
            detail: err?.error?.Message || err?.message || 'Xóa thất bại',
          });
        }
      },
    });
  }

  openEditDialog(acc: Account) {
    this.editingAccount = acc;
    this.editForm.patchValue({
      username: acc.username,
      email: acc.email,
      phone: acc.phone,
      verify: acc.verify,
    });
    this.editVisible = true;
  }

  async submitEdit() {
    if (this.editForm.invalid || !this.editingAccount) {
      this.messageService.add({
        severity: 'warn',
        summary: 'Thiếu thông tin',
        detail: 'Vui lòng nhập đầy đủ',
      });
      return;
    }
    const payload: Account = {
      ...this.editingAccount,
      ...this.editForm.value,
      password: '', // để giữ nguyên mật khẩu cũ
    };
    try {
      const res: any = await this.accountService.update(payload);
      if (res?.Status) {
        this.messageService.add({
          severity: 'success',
          summary: 'Thành công',
          detail: 'Cập nhật thành công',
        });
        this.editVisible = false;
        this.loadAccounts();
      } else {
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: 'Cập nhật thất bại',
        });
      }
    } catch (err) {
      console.error(err);
      this.messageService.add({
        severity: 'error',
        summary: 'Lỗi',
        detail: 'Cập nhật thất bại',
      });
    }
  }
}
