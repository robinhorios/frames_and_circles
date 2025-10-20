# Frames and Circles API

This is a RESTful API developed in Ruby on Rails for managing boards and circles.

## Technologies Used

*   **Backend:** Ruby 3.2.2, Rails 8.0.3 (API-only)
*   **Database:** PostgreSQL
*   **Containerization:** Docker and Docker Compose
*   **Tests:** RSpec, Factory Bot
*   **API documentation:** Rswag (OpenAPI/Swagger)

## Prerequisites

To run this project, you will need to have installed on your machine:

*   [Docker](https://docs.docker.com/get-docker/)
*   [Docker Compose](https://docs.docker.com/compose/install/)

## Installation and Execution

Follow the steps below to set up and start the development environment:

1.  **Clone the repository:**
    ```bash
    git clone git@github.com:robinhorios/frames_and_circles_api.git
    cd frames_and_circles
    ```

2.  **Build the Docker images:**
    This command will download the dependencies and build the image for the Rails application..
    ```bash
    docker compose build
    ```

3.  **Start the services:**
    This command will start the application container and the database container in the background..
    ```bash
    docker compose up -d
    ```

4.  **Prepare the database:**
    The first time you run the project, run the command below to create and prepare the database.
    ```bash
    docker compose exec web rails db:prepare
    ```

After these steps, the API will be running and accessible at `http://localhost:3000`.

## Running the Tests

To run the full test suite (models, validators, and requests), use the following command:

```bash
docker compose exec web bundle exec rspec
```

## API Documentation

All API documentation was generated using the Rswag gem and is available interactively. With the server running, access the following URL in your browser.:

[http://localhost:3000/api-docs](http://localhost:3000/api-docs)

From the Swagger interface, you can view all endpoints, their parameters, and test them directly.