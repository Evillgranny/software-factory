/**
 * Example of code that links its spec. An agent that opens this function sees the link and reads
 * the spec before changing the code; the reviewer and QA check the change against the same spec.
 */

/** The shortest time before a booking at which a client can still move it. */
const MIN_NOTICE_MS = 2 * 60 * 60 * 1000

export interface Slot {
  id: string
  barberId: string
  startsAt: Date
  bookingId: string | null
}

export interface Booking {
  id: string
  barberId: string
  slotId: string
  startsAt: Date
}

/** Why a reschedule was refused; each reason is a scenario of the spec. */
export type RescheduleRefusal = 'slot-taken' | 'slot-passed' | 'too-close' | 'other-barber'

export type RescheduleResult =
  | { ok: true; booking: Booking }
  | { ok: false; reason: RescheduleRefusal }

/** The storage the function needs; a test passes a fake. */
export interface BookingStore {
  findBooking(bookingId: string): Promise<Booking>
  findSlot(slotId: string): Promise<Slot>
  /** Moves the booking in one transaction; returns false when the slot was taken meanwhile. */
  moveBooking(bookingId: string, slotId: string): Promise<boolean>
}

/**
 * Moves a booking to another slot.
 * Rules and edge cases: {@link docs/specs/example-reschedule.md}
 */
export async function rescheduleBooking(
  store: BookingStore,
  bookingId: string,
  slotId: string,
  now: Date,
): Promise<RescheduleResult> {
  const booking = await store.findBooking(bookingId)
  const slot = await store.findSlot(slotId)

  if (slot.barberId !== booking.barberId) {
    return { ok: false, reason: 'other-barber' }
  }
  if (booking.startsAt.getTime() - now.getTime() < MIN_NOTICE_MS) {
    return { ok: false, reason: 'too-close' }
  }
  if (slot.startsAt.getTime() <= now.getTime()) {
    return { ok: false, reason: 'slot-passed' }
  }
  if (slot.bookingId !== null || !(await store.moveBooking(bookingId, slotId))) {
    return { ok: false, reason: 'slot-taken' }
  }

  return { ok: true, booking: { ...booking, slotId, startsAt: slot.startsAt } }
}
