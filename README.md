# Event Booking API

Events management and booking system built with Rails API.

## Features

- **Events Management**: Create and manage events with capacity tracking
- **Booking System**: Book tickets for events with race condition prevention
- **RESTful API**: Full REST API for events and bookings
- **PostgreSQL**: Production-ready database

## Requirements

- Ruby 3.2.9
- PostgreSQL
- Bundler

## Setup

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd event-app
   ```

2. Install dependencies:
   ```bash
   bundle install
   ```

3. Create and setup database:
   ```bash
   rails db:create
   rails db:migrate
   ```

4. Start the server:
   ```bash
   rails server
   ```

The API will be available at `http://localhost:3000`

## Running Tests

Run the test suite:

```bash
rails test
```
