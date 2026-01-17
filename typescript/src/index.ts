import { bookings } from "./data.js";
import { BookingStatus, type Booking } from "./type.js";

function confirmedBookings(bookings: Booking[]): Booking[] {
    const result: Booking[] = [];

    for (let i = 0; i < bookings.length; i++) {
        const booking = bookings[i];

        if (!booking) continue;
        if (booking.status === BookingStatus.CONFIRMED) {
            result.push(booking);
        }
    }

    return result;
}
console.log(confirmedBookings(bookings))
