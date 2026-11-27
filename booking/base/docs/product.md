# Product

## Purpose

ShopWorks is an online platform that car repair shops use to take and run their bookings. Each shop has its own booking page, which it gives to its clients. A client chooses a service for their car, such as diagnostics, maintenance or tyre fitting, and books a free time slot for it; for a long repair whose time can only be estimated, the client instead books a time to drop the car off and leave it. The client can reschedule or cancel up to a set time before the visit; some services need a deposit, paid online or, where the shop allows it, in cash at the visit. The shop confirms the booking, assigns a mechanic and a service bay, and gives the client a cost estimate. During the visit, extra work is done only after the client approves it, and a job that needs parts waits for them. The client follows the status of their car, gets a reminder before the visit and a notice when the car is ready, and pays the balance online or at the counter at pickup.

ShopWorks serves shops in one country, the United Kingdom, in English, with prices in pounds sterling (GBP). Each shop has one location. Clients and shop staff use it as a web application that works on phones and desktops; clients get notices by SMS and email.

## Users

- **Client** — a person who books services for their car. A client signs in with a one-time code sent to their phone number or email address, without a password. One client account works at every shop on ShopWorks.
- **Shop owner** — sets up a shop: its services and prices, deposits, opening hours, service bays and staff accounts; and pays the shop's subscription to ShopWorks. A shop owner can also do everything a manager does, since in a small shop the owner often runs the bookings. A shop has one or more owners.
- **Manager** — runs a shop's bookings day to day: confirms bookings, assigns mechanics and service bays, gives cost estimates, prices the extra work mechanics report, and records payments taken at the counter. A shop has a few managers.
- **Mechanic** — sees the jobs assigned to them, moves a job through its statuses, and reports extra work found during a visit.
- **Platform operator** — the owner of ShopWorks and their team: they set up each new shop with its first shop owner account, and run the shop subscriptions.

A shop sees only its own bookings and the client details those bookings need.

## Goals

- Clients book, reschedule and cancel at any time without calling the shop, so the shop takes fewer phone calls.
- Shops lose less bay and mechanic time to no-shows and late cancellations, through deposits, a cancellation cut-off and reminders.
- Clients face no surprise costs: they get a cost estimate before the visit and approve or decline every piece of extra work before it is done, and the shop keeps a record of each decision.
- The owner of ShopWorks earns recurring revenue from shop subscriptions.

## Out of scope

- A marketplace: clients do not search, compare or review shops on ShopWorks; they reach a shop through its own booking page.
- Shops signing themselves up: the platform operator sets up every shop.
- Branches: a business with several locations has a separate shop for each one.
- Handling client money: deposits and online balance payments go straight to the shop's own account with a payment provider and never pass through ShopWorks; ShopWorks takes no commission.
- Parts ordering and stock: ShopWorks only shows that a job is waiting for parts.
- Tax invoices and bookkeeping: ShopWorks gives the client an itemised bill and payment receipts; VAT invoices stay in the shop's own accounting system.
- Native mobile applications.
- Messengers such as WhatsApp or Telegram as notice channels.
- More than one country, language or currency.
