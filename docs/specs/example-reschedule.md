# Spec: reschedule a booking

Example spec for the booking service from the article. A spec describes behaviour, names the code
that implements it and the tests that check it. People change specs; agents read them and propose
changes in a pull request.

## Scenarios

1. **Move to a free future slot.** A client with an upcoming booking picks a free slot of the same
   barber later than now. The booking moves to the new slot, the old slot becomes free, and the
   client gets a confirmation.
2. **The slot is already taken.** Between opening the picker and confirming, someone books the
   slot. The booking stays where it was, and the client sees "This time was just taken" with the
   picker open again.
3. **The slot has passed.** The chosen slot starts now or earlier. The booking stays where it was,
   and the client sees "This time has already passed". The server never throws for this case.
4. **The booking is too close.** The booking starts in less than 2 hours. Rescheduling is not
   offered; the client sees the shop's phone number instead.
5. **Another barber.** The chosen slot belongs to another barber. The booking stays where it was:
   moving to another barber is a new booking, not a reschedule.

## Rules

- "Now" is the shop's local time.
- The check for a taken slot and the move happen in one transaction.
- A failed reschedule leaves the booking unchanged.

## Implemented by

- `examples/reschedule.ts` — `rescheduleBooking`

## Checked by

| Scenario | Test |
| --- | --- |
| 1 | `reschedule.test.ts` › should move the booking when the slot is free and in the future |
| 2 | `reschedule.test.ts` › should keep the booking when the slot is taken |
| 3 | `reschedule.test.ts` › should keep the booking when the slot has passed |
| 4 | `reschedule.test.ts` › should refuse when the booking starts in less than 2 hours |
| 5 | `reschedule.test.ts` › should refuse when the slot belongs to another barber |

A scenario without a row in this table is not done.
