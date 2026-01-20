import { Component, OnInit } from '@angular/core';
import { ActivatedRoute, Router } from '@angular/router';
import { MessageService } from 'primeng/api';
import { PaymentService } from 'src/app/services/payment.service';
import { BookingService } from 'src/app/services/booking.service';
import { ComboService } from 'src/app/services/combo.service';

@Component({
  templateUrl: './payment-return.component.html',
})
export class PaymentReturnComponent implements OnInit {
  status: 'pending' | 'success' | 'fail' = 'pending';
  message = 'Đang kiểm tra trạng thái thanh toán...';

  constructor(
    private route: ActivatedRoute,
    public router: Router,
    private paymentService: PaymentService,
    private bookingService: BookingService,
    private comboService: ComboService,
    private messageService: MessageService
  ) {}

  async ngOnInit(): Promise<void> {
    const query = this.route.snapshot.queryParamMap;

    // ZaloPay trả về status trong query params
    const zlpStatus = query.get('status');
    const transId =
      query.get('apptransid') || localStorage.getItem('zlp_trans_id');

    // Lấy thông tin booking đã lưu
    const pendingBookingStr = localStorage.getItem('zlp_pending_booking');

    if (!pendingBookingStr) {
      this.status = 'fail';
      this.message = 'Không tìm thấy thông tin đặt vé.';
      return;
    }

    const pendingBooking = JSON.parse(pendingBookingStr);

    // ZaloPay status: 1 = thành công, -49 = hủy, khác = thất bại
    if (zlpStatus === '1') {
      try {
        // Thanh toán thành công → Tạo booking
        const bookingRes = await this.bookingService.create(
          pendingBooking.booking
        );
        const bookingId = bookingRes.id ?? bookingRes.Id;

        if (!bookingId) {
          throw new Error('Không tạo được booking');
        }

        // Tạo booking details (ghế)
        for (const seatName of pendingBooking.seats) {
          const seatInfo = await this.bookingService.findSeatByName(seatName);
          await this.bookingService.createBookingDetails({
            bookingId,
            seatId: seatInfo.id,
          });
        }

        // Tạo combo details
        if (pendingBooking.combos && pendingBooking.combos.length > 0) {
          for (const combo of pendingBooking.combos) {
            combo.bookingId = bookingId;
            await this.comboService.createComboDetails(combo);
          }
        }

        // Tạo payment record
        const ticketNumber = Math.floor(100000 + Math.random() * 900000);
        const payment = {
          bookingId,
          paymentType: 2, // ZaloPay
          transactionNo: transId || `ZLP-${Date.now()}`,
          ticketNumber: ticketNumber,
          qr: ticketNumber.toString(),
          description: 'Thanh toán ZaloPay',
          price: pendingBooking.total,
        };
        const paymentRes = await this.paymentService.create(payment);
        const paymentId = paymentRes?.id ?? paymentRes?.Id;

        // Gửi email xác nhận
        await this.sendReceipt(pendingBooking.booking.email, ticketNumber);

        // Xóa dữ liệu tạm
        localStorage.removeItem('zlp_pending_booking');
        localStorage.removeItem('zlp_trans_id');

        this.status = 'success';
        this.message =
          'Thanh toán thành công! Đang chuyển đến trang chi tiết vé...';
        this.messageService.add({
          severity: 'success',
          summary: 'Thanh toán thành công',
          detail: 'Cảm ơn bạn đã thanh toán với ZaloPay.',
        });

        if (paymentId) {
          setTimeout(
            () => this.router.navigate(['/thank-you', paymentId]),
            2000
          );
        }
      } catch (err) {
        console.error('Error creating booking after payment:', err);
        this.status = 'fail';
        this.message = 'Có lỗi khi tạo đơn đặt vé. Vui lòng liên hệ hỗ trợ.';
      }
    } else {
      // Thanh toán thất bại hoặc hủy → không tạo gì
      localStorage.removeItem('zlp_pending_booking');
      localStorage.removeItem('zlp_trans_id');

      this.status = 'fail';
      this.message =
        zlpStatus === '-49'
          ? 'Bạn đã hủy thanh toán.'
          : 'Thanh toán không thành công.';
      this.messageService.add({
        severity: 'warn',
        summary: 'Thanh toán thất bại',
        detail: this.message,
      });
    }
  }

  private async sendReceipt(email: string, ticketNumber: number) {
    try {
      const emailPayload = {
        from: 'atun123456789cu@gmail.com',
        to: email,
        subject: 'Xác nhận đặt vé thành công - CGV Cinema',
        content: 'Mã vé của bạn là ' + ticketNumber,
      };
      await this.paymentService.sendMail(emailPayload);
    } catch (err) {
      console.error('Error sending receipt:', err);
    }
  }
}
