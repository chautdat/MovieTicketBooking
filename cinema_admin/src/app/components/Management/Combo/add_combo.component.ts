import { OnInit, Component } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { ActivatedRoute, Router } from '@angular/router';
import { MessageService } from 'primeng/api';
import { Combo } from 'src/app/models/combo.model';
import { ComboService } from 'src/app/services/combo.service';

@Component({
  templateUrl: './add_combo.component.html',
})
export class AddComboComponent implements OnInit {
  constructor(
    private comboService: ComboService,
    private formBuilder: FormBuilder,
    private messageService: MessageService,
    private router: Router,
    private route: ActivatedRoute
  ) {}
  combos: Combo[];
  addComboForm: FormGroup;
  isEdit = false;
  comboId?: number;
  ngOnInit(): void {
    this.addComboForm = this.formBuilder.group({
      name: ['', Validators.required],
      price: ['', Validators.required],
    });

    // Check edit mode
    this.route.queryParams.subscribe((params) => {
      const id = params['id'];
      if (id) {
        this.isEdit = true;
        this.comboId = Number(id);
        this.loadCombo(this.comboId);
      }
    });

    this.comboService.findAll().then((res) => {
      this.combos = res as Combo[];
    });
  }

  private loadCombo(id: number) {
    this.comboService.findById(id).then(
      (combo: Combo) => {
        if (combo) {
          this.addComboForm.patchValue({
            name: combo.name,
            price: combo.price,
          });
        }
      },
      () => {
        this.messageService.add({
          severity: 'error',
          summary: 'Lỗi',
          detail: 'Không tải được combo',
        });
      }
    );
  }

  add() {
    if (!this.addComboForm.valid) {
      this.messageService.add({
        severity: 'error',
        summary: 'Lỗi',
        detail: 'Vui lòng nhập đủ thông tin',
      });
      return;
    }

    const payload: any = {
      ...this.addComboForm.value,
      status: true,
    };

    if (this.isEdit && this.comboId) {
      payload.id = this.comboId;
      this.comboService.edit(payload).then(
        () => {
          this.messageService.add({
            severity: 'success',
            summary: 'Thành công',
            detail: 'Cập nhật combo thành công',
          });
          setTimeout(() => {
            this.router.navigate(['/admin/combo']);
          }, 1000);
        },
        () => {
          this.messageService.add({
            severity: 'error',
            summary: 'Lỗi',
            detail: 'Cập nhật combo thất bại',
          });
        }
      );
    } else {
      this.comboService.create(payload).then(
        () => {
          this.messageService.add({
            severity: 'success',
            summary: 'Thành công',
            detail: 'Thêm combo thành công',
          });
          setTimeout(() => {
            this.router.navigate(['/admin/combo']);
          }, 1000);
        },
        () => {
          this.messageService.add({
            severity: 'error',
            summary: 'Lỗi',
            detail: 'Thêm combo thất bại',
          });
        }
      );
    }
  }
}
