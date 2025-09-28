# Expense Tracker

A full-stack expense tracking application built with Ruby on Rails, featuring a REST API backend and a frontend application.

## Project Structure

```
ExpenseTrackerProject/
├── backend/          # Rails API (JWT authentication, PostgreSQL)
├── frontend/         # Rails frontend (Hotwire: Turbo + Stimulus)
└── README.md         # This file
```

## Requirements

- Ruby 3.1+
- Rails 8.0+
- PostgreSQL
- Bundler

## Setup Instructions

### 1. Backend Setup (API Server)

```bash
cd backend
bundle install
rails db:create
rails db:migrate
rails db:seed  # Optional: if you have seed data
```

**Run the backend server on port 3001:**
```bash
rails server -p 3001
```

The API will be available at: `http://localhost:3001`

### 2. Frontend Setup

```bash
cd frontend
bundle install
rails db:create  # If frontend has its own database
rails db:migrate
```

**Run the frontend server (default port 3000):**
```bash
rails server
```

The frontend will be available at: `http://localhost:3000`

## Development Workflow

1. **Start the Backend:** Open a terminal and run:
   ```bash
   cd backend && rails server -p 3001
   ```

2. **Start the Frontend:** Open another terminal and run:
   ```bash
   cd frontend && rails server
   ```

3. **Access the Application:**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:3001

## API Documentation

The backend provides a REST API for expense management. The frontend communicates with the backend via HTTP requests using HTTParty.

## Tech Stack

### Backend
- Rails 8.0+ (API mode)
- PostgreSQL database
- JWT authentication
- Puma web server

### Frontend
- Rails 8.0+ (full stack)
- Hotwire (Turbo + Stimulus)
- HTTParty for API communication
- Propshaft for assets

## Testing

Run tests for each application separately:

```bash
# Backend tests
cd backend && rails test

# Frontend tests
cd frontend && rails test
```

https://roadmap.sh/projects/expense-tracker-api