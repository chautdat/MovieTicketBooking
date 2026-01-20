import { BookingService } from './../../../services/booking.service';
import { OnInit, Component } from '@angular/core';
import { Booking, BookingDetails } from 'src/app/models/booking.model';

@Component({
  templateUrl: './booking.component.html',
  styleUrls: ['./booking.component.css'],
})
export class BookingComponent implements OnInit {
  visible: boolean = false;
  bookingDetails: BookingDetails;
  bookings: Booking[] = [];
  filteredBookings: Booking[] = [];
  searchText: string = '';

  // Sorting
  sortColumn: string = '';
  sortDirection: 'asc' | 'desc' = 'asc';

  constructor(private bookingService: BookingService) {}

  ngOnInit(): void {
    this.loadBookings();
  }

  loadBookings(): void {
    this.bookingService.findAll().then(
      (res) => {
        console.log(res);
        this.bookings = res as Booking[];
        this.filteredBookings = [...this.bookings];

        if (this.bookings.length > 0) {
          this.bookingService.findById(this.bookings[0].id).then((res) => {
            this.bookingDetails = res as BookingDetails;
            console.log(this.bookingDetails);
          });
        }
      },
      (err) => {
        console.error('Error loading bookings:', err);
        this.bookings = [];
        this.filteredBookings = [];
      }
    );
  }

  filterBookings(): void {
    if (!this.searchText.trim()) {
      this.filteredBookings = [...this.bookings];
      return;
    }

    const searchLower = this.searchText.toLowerCase().trim();
    this.filteredBookings = this.bookings.filter(
      (booking) =>
        booking.name?.toLowerCase().includes(searchLower) ||
        booking.movie?.toLowerCase().includes(searchLower) ||
        booking.email?.toLowerCase().includes(searchLower) ||
        booking.phone?.includes(searchLower)
    );
  }

  sortTable(column: string): void {
    if (this.sortColumn === column) {
      this.sortDirection = this.sortDirection === 'asc' ? 'desc' : 'asc';
    } else {
      this.sortColumn = column;
      this.sortDirection = 'asc';
    }

    this.filteredBookings.sort((a, b) => {
      const aValue = a[column];
      const bValue = b[column];

      if (aValue === null || aValue === undefined) return 1;
      if (bValue === null || bValue === undefined) return -1;

      let comparison = 0;
      if (typeof aValue === 'string') {
        comparison = aValue.localeCompare(bValue);
      } else {
        comparison = aValue < bValue ? -1 : aValue > bValue ? 1 : 0;
      }

      return this.sortDirection === 'asc' ? comparison : -comparison;
    });
  }

  getSortIcon(column: string): string {
    if (this.sortColumn !== column) {
      return 'bx bx-sort-alt-2';
    }
    return this.sortDirection === 'asc' ? 'bx bx-sort-up' : 'bx bx-sort-down';
  }

  showDialog(bookingId: number): void {
    this.visible = true;
    this.bookingService.findById(bookingId).then(
      (res) => {
        this.bookingDetails = res as BookingDetails;
        console.log(this.bookingDetails);
      },
      (err) => {
        console.error('Error loading booking details:', err);
      }
    );
  }

  // Delete booking methods
  deleteDialogVisible: boolean = false;
  selectedBooking: any = null;

  confirmDelete(booking: any): void {
    this.selectedBooking = booking;
    this.deleteDialogVisible = true;
  }

  deleteBooking(): void {
    if (this.selectedBooking) {
      this.bookingService.delete(this.selectedBooking.id).then(
        (res) => {
          if (res.status) {
            // Xóa thành công, reload danh sách
            this.loadBookings();
            this.deleteDialogVisible = false;
            this.selectedBooking = null;
          } else {
            console.error('Xóa vé thất bại');
          }
        },
        (err) => {
          console.error('Error deleting booking:', err);
        }
      );
    }
  }

  // Statistics methods
  getTotalSeats(): number {
    return this.bookings.reduce(
      (total, booking) => total + (booking.countTicket || 0),
      0
    );
  }

  getTotalCombos(): number {
    return this.bookings.reduce(
      (total, booking) => total + (booking.countCombo || 0),
      0
    );
  }

  getTodayBookings(): number {
    const today = new Date();
    const todayStr = `${String(today.getDate()).padStart(2, '0')}/${String(
      today.getMonth() + 1
    ).padStart(2, '0')}/${today.getFullYear()}`;

    return this.bookings.filter((booking) => {
      if (!booking.created) return false;
      return booking.created.startsWith(todayStr);
    }).length;
  }
}
