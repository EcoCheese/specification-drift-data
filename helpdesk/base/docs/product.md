# Product

## Purpose

The Helpdesk is the in-house support system of one software company that sells its software to business customers under support contracts. It takes in customers' support requests as tickets, routes them to the team that supports the product concerned, and holds the company to the response and resolution times its contracts promise.

Customer users raise tickets by email or through the web portal. Each ticket concerns one product and has a priority. The contract of that customer that covers the product sets, for each priority, how soon the first response and the resolution are due, counted in the business hours of the contract's business calendar. A ticket for a product that no active contract of the customer covers is accepted without deadlines and flagged for a team lead to decide on.

Agents work in teams, one team per product line. A ticket goes to the queue of the team that owns its product; an email ticket whose product is unclear waits in a triage queue until a team lead sets the product. The team lead assigns tickets, and agents may also take unassigned tickets from their team's queue. Tickets that have used most of the time to a deadline are escalated, and breaches are reported to managers.

While a ticket waits for the customer's reply, its resolution clock is paused. A customer who does not reply is reminded, and the ticket is closed after a set period. A customer can reopen a resolved ticket within a set period, and its resolution clock then resumes. Customers follow the status of their tickets in the portal and rate the support they got; managers see each contract's SLA compliance every month.

## Users

- **Customer user** — a member of a customer's staff. Raises tickets by email or in the portal, replies to agents, reopens resolved tickets and rates the support. Sees the tickets they raised.
- **Support contact** — a customer user whom the customer has named to oversee its support. Also sees all tickets of that customer.
- **Agent** — a member of a support team. Works on tickets in the team's queue: replies to customers, writes internal notes, asks the customer for information, resolves tickets.
- **Team lead** — leads one support team. Assigns and reassigns its tickets, sets the product of tickets in the triage queue, decides on tickets without a contract and receives escalations.
- **Manager** — oversees support. Receives notice of breached deadlines and reads the monthly SLA compliance report and ratings.
- **Administrator** — configures the Helpdesk: customers and customer users, contracts and their targets, business calendars, products and product lines, teams and staff users, and the waiting, reminder and reopen periods. Reviews emails from unknown senders.

## Goals

- Meet the first-response and resolution times of every support contract, and show where they were missed.
- Give every ticket a clear owner: a team by its product and, as soon as possible, an agent.
- Warn team leads early enough to act before a deadline is breached.
- Count SLA time fairly: only business hours of the contract, and not while the company waits for the customer.
- Keep customers informed of where their tickets stand without having to ask.
- Give managers each month a per-contract view of SLA compliance and customer satisfaction.

## Out of scope

- Channels other than email and the web portal: phone, chat and social media.
- A knowledge base or self-help articles for customers.
- Billing, pricing, sales and renewal of contracts; the Helpdesk holds only their support terms.
- Tracking of software defects and development work; these live in the development team's own tracker.
- Serving more than one support company: the Helpdesk is not offered to other organizations.
- Languages other than English.
