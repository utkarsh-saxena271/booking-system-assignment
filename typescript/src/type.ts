// ENUMS
export enum BookingStatus{
    PENDING,
    CONFIRMED,
    CANCELLED
}

// Interfaces
export interface User{
    id: number,
    name: string,
    email: string,
    isActive?: boolean
}

// Types
export type Event = {
    id: number,
    title: string,
    location: string,
    price: number,
    isPaid: boolean
}



export interface Booking{
    user:User,
    event: Event,
    status: BookingStatus,
    bookingDate: Date
}