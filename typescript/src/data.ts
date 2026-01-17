import { BookingStatus, type Booking, type Event, type User } from "./type.js";

export const users: User[] = [
    {
        id: 1,
        name: "utkarsh",
        email: "utkarsh@utkarsh.com",
        isActive: false
    },
    {
        id: 2,
        name: "sushant",
        email: "sushant@sushant.com",
        isActive: false
    }
]
export const events: Event[] = [
    {
        id: 1,
        title: "Music Concert",
        location: "Delhi",
        price: 2000,
        isPaid: false
    },
    {
        id: 2,
        title: "Startup Meetup",
        location: "Mumbai",
        price: 1000,
        isPaid: false
    }
]
export const bookings: Booking[] = [
    {
        user: {
            id: 1,
            name: "utkarsh",
            email: "utkarsh@utkarsh.com",
            isActive: false
        },
        event: {
            id: 1,
            title: "Music Concert",
            location: "Delhi",
            price: 2000,
            isPaid: false
        },
        status: BookingStatus.CONFIRMED,
        bookingDate: new Date("2025-01-10")
    },
    {
        user: {
            id: 2,
            name: "sushant",
            email: "sushant@sushant.com",
            isActive: false
        },
        event: {
            id: 2,
            title: "Startup Meetup",
            location: "Mumbai",
            price: 1000,
            isPaid: false
        },
        status: BookingStatus.CANCELLED,
        bookingDate: new Date("2025-01-11")
    }
]
