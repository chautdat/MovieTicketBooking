import { Component, OnInit } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { Router } from '@angular/router';
import { MessageService } from 'primeng/api';
import { CinemaService } from 'src/app/services/cinema.service';
import { Cinema } from 'src/app/models/cinema.model';

@Component({
  templateUrl: './add_cinema.component.html',
})
export class AddCinemaComponent implements OnInit {
  addCinemaForm: FormGroup;

  constructor(
    private fb: FormBuilder,
    private cinemaService: CinemaService,
    private messageService: MessageService,
    private router: Router
  ) {}

  ngOnInit(): void {
    this.addCinemaForm = this.fb.group({
      name: ['', Validators.required],
      city: ['', Validators.required],
      district: ['', Validators.required],
      status: [true]
    });
  }

  async submit() {
    if (this.addCinemaForm.invalid) {
      this.messageService.add({severity: 'warn', summary: 'Thiếu thông tin', detail: 'Vui lòng nhập đủ tên/TP/quận'});
      return;
    }
    const payload: Cinema = {
      ...this.addCinemaForm.value,
      status: !!this.addCinemaForm.value.status
    } as Cinema;
    try {
      const res: any = await this.cinemaService.create(payload);
      if (res?.Status === true || res?.status === true || res?.data?.Status === true) {
        this.messageService.add({severity: 'success', summary: 'Thành công', detail: 'Thêm rạp thành công'});
        setTimeout(() => this.router.navigate(['/admin/cinema']), 800);
      } else {
        const msg = res?.Message || res?.message || 'Thêm rạp thất bại';
        this.messageService.add({severity: 'error', summary: 'Lỗi', detail: msg});
      }
    } catch (err: any) {
      console.error(err);
      const msg = err?.error?.message || err?.error?.Message || 'Thêm rạp thất bại';
      this.messageService.add({severity: 'error', summary: 'Lỗi', detail: msg});
    }
  }
}
