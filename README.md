# GSL Guardian - Backend Foundation

## App Summary
GSL Guardian is a grassroots advocacy platform designed to save the Great Salt Lake from ecological collapse. The application serves two primary user groups: local residents who want to stay informed about the lake's health (e.g., current elevation and toxic dust threats) and activists ready to take direct action through petitions, donations, and merchandise support. The product provides a centralized hub for real-time environmental data and clear calls to action, such as demanding water-rights reform from the Utah State Legislature. By moving from a static prototype to a database-backed system, GSL Guardian can now securely collect and track citizen signatures, ensuring that every voice is accurately represented when lobbying for the restoration of Utah's most vital ecosystem.

## Tech Stack
*   **Frontend:** HTML5, CSS3 (Tailwind CSS), JavaScript (Vanilla ES6).
*   **Backend:** Node.js, Express.
*   **Database:** PostgreSQL (running in Docker).
*   **Containerization:** Docker Compose.

## Architecture Diagram
```text
[ User Browser ] <--> [ Frontend (Vanilla JS) ] <--> [ Node/Express API ] <--> [ PostgreSQL DB ]
```

## Prerequisites
*   **Node.js & npm:** [Download Here](https://nodejs.org/en/download/)
    *   Verify: `node -v`
*   **Docker Desktop:** [Download Here](https://www.docker.com/products/docker-desktop/)
    *   Verify: `docker --version`
*   **PostgreSQL Client (psql):** [Download Here](https://www.postgresql.org/download/)
    *   Verify: `psql --version`

## Installation and Setup
1.  **Clone the Repository:**
    ```sh
    git clone <repository-url>
    cd GSL_Prototype
    ```
2.  **Start the Database:**
    ```sh
    # This project reuses the dino-camp-postgres container logic for local testing
    # Or you can create a dedicated one:
    docker run --name gsl-db -e POSTGRES_USER=gsl_user -e POSTGRES_PASSWORD=gsl_password -e POSTGRES_DB=gsl_guardian -p 5432:5432 -d postgres
    ```
3.  **Initialize Schema:**
    ```sh
    psql -h localhost -U gsl_user -d gsl_guardian -f db/schema.sql
    psql -h localhost -U gsl_user -d gsl_guardian -f db/seed.sql
    ```
4.  **Install Backend:**
    ```sh
    cd backend
    npm install
    ```

## Running the Application
1.  **Start Backend:**
    ```sh
    cd backend
    npm run dev
    ```
2.  **View Frontend:**
    Open the `index.html` file in the root directory using a local server (like Live Server) or simply double-click it. Ensure it points to `http://localhost:4000` for API calls.

## Verifying the Vertical Slice
To verify that the application correctly persists data:
1.  Go to the **"Action"** tab.
2.  Fill out the **"Sign Petition"** form with your name and email.
3.  Click **"Sign Petition"**.
4.  **Confirmation:** A success alert will appear, and the signature count/progress bar will update in real-time.
5.  **Gift Persistence:** Go to the **Donation Gifts** section (via the Donate button). Select a gift, go to the cart, and fill out the shipping form.
6.  **Persistence Check:** Refresh the page. The updated signature count will load from the backend, and you can verify the shipping data exists in the `shipping_addresses` and `merch_claims` tables in the database.
