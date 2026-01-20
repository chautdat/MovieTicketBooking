import { OnInit, Component } from '@angular/core';

import { Router } from '@angular/router';
import { MessageService, ConfirmationService } from 'primeng/api';
import { Combo } from 'src/app/models/combo.model';
import { ComboService } from 'src/app/services/combo.service';

@Component({
  templateUrl: './combo.component.html',
})
export class ComboComponent implements OnInit {
  constructor(
    private comboService: ComboService,
    private messageService: MessageService,
    private router: Router,
    private confirmationService: ConfirmationService
  ) {}
  combos: Combo[];
  ngOnInit(): void {
    this.comboService.findAll().then((res) => {
      this.combos = res as Combo[];
    });
  }
  confirmDelete(comboId: number): void {
    this.confirmationService.confirm({
      message: 'Bạn có chắc muốn xóa combo này?',
      acceptLabel: 'Xóa',
      rejectLabel: 'Huỷ',
      accept: () => this.delete(comboId)
    });
  }
  confirmUpdate(comboId: number): void {
    this.router.navigate(['/admin/add-combo'], {
      queryParams: { id: comboId },
    });
  }
  delete(id: number) {
    console.log(id);
    this.comboService.delete(id).then(
      (res) => {
        this.messageService.add({
          severity: 'success',
          summary: 'Thành công',
          detail: 'Xoá combo thành công',
        });
        this.comboService.findAll().then((res) => {
          this.combos = res as Combo[];
        });
      },
      (err) => {
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: 'Xóa combo thất bại',
        });
      }
    );
  }
}
