import { OnInit, Component } from '@angular/core';
import { Cinema } from 'src/app/models/cinema.model';
import { CinemaService } from 'src/app/services/cinema.service';
import { MessageService } from 'primeng/api';
import { ConfirmationService } from 'primeng/api';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';

@Component({
  templateUrl: './cinema.component.html',
  styleUrls: ['./cinema.component.css'],
})
export class CinemaComponent implements OnInit {
  constructor(
    private cinemaService: CinemaService,
    private messageService: MessageService,
    private confirmationService: ConfirmationService,
    private fb: FormBuilder
  ) {}
  cinemas: Cinema[] = [];
  editVisible = false;
  addVisible = false;
  editForm: FormGroup;
  addForm: FormGroup;
  editingCinemaId: number | null = null;

  private isSuccess(res: any): boolean {
    return res?.Status === true || res?.status === true;
  }

  loadCinemas() {
    this.cinemaService
      .findAll()
      .then((res) => {
        const resp: any = res;
        const data = resp?.data ?? resp?.Data ?? resp ?? [];
        const list = Array.isArray(data) ? data : [];
        this.cinemas = list.map((x) => ({
          id: x.id ?? x.Id,
          name: x.name ?? x.Name,
          city: x.city ?? x.City,
          district: x.district ?? x.District,
          status: x.status ?? x.Status,
        })) as Cinema[];
      })
      .catch((err) => {
        console.error(err);
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: 'Không tải được danh sách rạp',
        });
      });
  }

  ngOnInit(): void {
    this.editForm = this.fb.group({
      name: ['', Validators.required],
      city: ['', Validators.required],
      district: ['', Validators.required],
      status: [true],
    });
    this.addForm = this.fb.group({
      name: ['', Validators.required],
      city: ['', Validators.required],
      district: ['', Validators.required],
      status: [true],
    });
    this.loadCinemas();
  }

  async deleteCinema(c: Cinema) {
    this.confirmationService.confirm({
      key: 'confirmDialog',
      message: `Xóa rạp "${c.name}"?`,
      acceptLabel: 'Xóa',
      rejectLabel: 'Huỷ',
      accept: async () => {
        try {
          const res: any = await this.cinemaService.delete(c.id);
          if (this.isSuccess(res)) {
            this.messageService.add({
              severity: 'success',
              summary: 'Thành công',
              detail: 'Đã xóa rạp (đặt không hoạt động)',
            });
            this.loadCinemas();
          } else {
            this.messageService.add({
              severity: 'error',
              summary: 'Lỗi',
              detail: 'Xóa thất bại',
            });
          }
        } catch (err) {
          console.error(err);
          this.messageService.add({
            severity: 'error',
            summary: 'Lỗi',
            detail: 'Xóa thất bại',
          });
        }
      },
    });
  }

  openEdit(c: Cinema) {
    this.editingCinemaId = c.id ?? (c as any).Id;
    this.editForm.patchValue({
      name: c.name,
      city: c.city,
      district: c.district,
      status: c.status,
    });
    this.editVisible = true;
  }

  async submitEdit() {
    if (!this.editingCinemaId || this.editForm.invalid) {
      this.messageService.add({
        severity: 'warn',
        summary: 'Thiếu thông tin',
        detail: 'Vui lòng nhập đủ tên/TP/quận',
      });
      return;
    }
    const payload: Cinema = {
      id: this.editingCinemaId,
      ...this.editForm.value,
    };
    try {
      const res: any = await this.cinemaService.update(payload);
      if (this.isSuccess(res)) {
        this.messageService.add({
          severity: 'success',
          summary: 'Thành công',
          detail: 'Cập nhật rạp thành công',
        });
        this.editVisible = false;
        this.loadCinemas();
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

  openAddDialog() {
    this.addForm.reset({ status: true });
    this.addVisible = true;
  }

  async submitAdd() {
    if (this.addForm.invalid) {
      this.messageService.add({
        severity: 'warn',
        summary: 'Thiếu thông tin',
        detail: 'Vui lòng nhập đủ tên/TP/quận',
      });
      return;
    }
    const cinema: Cinema = { id: 0, ...this.addForm.value };
    try {
      const res: any = await this.cinemaService.create(cinema);
      if (this.isSuccess(res)) {
        this.messageService.add({
          severity: 'success',
          summary: 'Thành công',
          detail: 'Thêm rạp thành công',
        });
        this.addVisible = false;
        this.loadCinemas();
      } else {
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: 'Thêm rạp thất bại',
        });
      }
    } catch (err) {
      console.error(err);
      this.messageService.add({
        severity: 'error',
        summary: 'Lỗi',
        detail: 'Thêm rạp thất bại',
      });
    }
  }

  async addCinema() {
    this.openAddDialog();
  }

  async toggleStatus(c: Cinema) {
    const payload: Cinema = { ...c, status: !c.status };
    // đảm bảo id có giá trị từ API (Id hoặc id)
    if (!payload.id && (c as any).Id) {
      payload.id = (c as any).Id;
    }
    try {
      const res: any = await this.cinemaService.update(payload);
      if (this.isSuccess(res)) {
        this.messageService.add({
          severity: 'success',
          summary: 'Thành công',
          detail: 'Đã cập nhật trạng thái',
        });
        this.loadCinemas();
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
