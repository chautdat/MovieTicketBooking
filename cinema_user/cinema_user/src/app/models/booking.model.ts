export class Booking {
  id: number;
  email: string;
  phone: string;
  name: string;
  showtimeId: number;
}

export class BookingDetails {
  bookingId: number;
  seatId: number;
}
