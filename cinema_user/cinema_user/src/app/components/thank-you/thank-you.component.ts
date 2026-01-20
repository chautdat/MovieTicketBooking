import { Component, OnInit, OnDestroy } from '@angular/core';
import { ActivatedRoute, Router } from '@angular/router';
import { PaymentService } from 'src/app/services/payment.service';

@Component({
  selector: 'app-thank-you',
  templateUrl: './thank-you.component.html',
  styleUrls: ['./thank-you.component.css'],
})
export class ThankYouComponent implements OnInit, OnDestroy {
  ticketDetails: any = null;
  loading = true;
  error = false;
  countdown = 15; // Đếm ngược 15 giây
  private countdownInterval: any;

  constructor(
    private route: ActivatedRoute,
    private router: Router,
    private paymentService: PaymentService
  ) {}

  ngOnInit(): void {
    const paymentId = this.route.snapshot.paramMap.get('paymentId');
    if (paymentId) {
      this.loadTicketDetails(Number(paymentId));
    } else {
      this.error = true;
      this.loading = false;
    }
  }

  ngOnDestroy(): void {
    if (this.countdownInterval) {
      clearInterval(this.countdownInterval);
    }
  }

  loadTicketDetails(paymentId: number): void {
    this.paymentService.findById(paymentId).then(
      (res: any) => {
        this.ticketDetails = res;
        this.loading = false;
        this.startCountdown();
      },
      (err) => {
        console.error('Error loading ticket details:', err);
        this.error = true;
        this.loading = false;
      }
    );
  }

  startCountdown(): void {
    this.countdownInterval = setInterval(() => {
      this.countdown--;
      if (this.countdown <= 0) {
        this.goToHome();
      }
    }, 1000);
  }

  goToHome(): void {
    if (this.countdownInterval) {
      clearInterval(this.countdownInterval);
    }
    this.router.navigate(['/']);
  }

  goToTicketDetails(): void {
    if (this.countdownInterval) {
      clearInterval(this.countdownInterval);
    }
    if (this.ticketDetails?.id) {
      this.router.navigate(['/ticket-details', this.ticketDetails.id]);
    }
  }

  printTicket(): void {
    window.print();
  }

  getSeats(): string {
    if (!this.ticketDetails?.booking?.bookingDetails) {
      return '';
    }
    return this.ticketDetails.booking.bookingDetails
      .map((detail: any) => detail.seatName || detail.seat?.name)
      .filter((name: string) => name)
      .join(', ');
  }
}
