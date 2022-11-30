# Docker Compose

This example uses Docker Compose to manage the containers and services deployed as a part of the Cal.com stack.

## Requirements

Make sure you have `docker` & `docker compose` installed on the server / system. Both are installed by most docker utilities, including Docker Desktop and Rancher Desktop.

Note: `docker compose` without the hyphen is now the primary method of using docker-compose, per the Docker documentation.

Note: If you previously deployed using the community version of Cal.com/docker, there has been a change of the primary web app service from `calendso` to `web`.

## Running Cal.com Enterprise with Docker Compose

1. Clone calcom/deployment

    ```bash
    git clone https://github.com/calcom/deployment.git
    ```

2. Change into the directory

    ```bash
    cd deployment/docker-compose
    ```

3. Prepare your configuration: Rename `.env.example` to `.env` and then update `.env`

    Note: If using a managed tool compatible with docker-compose, you may be required to configure environmental variables or secrets elsewhere

    ```bash
    cp .env.example .env
    ```

    Most configurations can be left as-is, but for configuration options see [Important Run-time variables](#important-run-time-variables) below. 
    
    Update the appropriate values in your .env file, then proceed.

5. Pull the latest images

    ```bash
    docker-compose pull
    ```

5. Start Cal.com via docker compose

    (Most basic users, and for First Run) To run the complete stack, which includes a local Postgres database, Cal.com web app, and Prisma Studio:

    ```bash
    docker compose up -d
    ```

    To run Cal.com web app and Prisma Studio against a remote database, ensure that DATABASE_URL is configured for an available database and run:

    ```bash
    docker compose up -d web studio
    ```

    To run only the Cal.com web app, ensure that DATABASE_URL is configured for an available database and run:

    ```bash
    docker compose up -d web
    ```

    Similarly, to run only the Cal.com web app, ensure that DATABASE_URL is configured for an available database and run:

    ```bash
    docker compose up -d api
    ```

    **Note: to run in attached mode for debugging, remove `-d` from your desired run command.**

6. Open a browser to [http://localhost:3000](http://localhost:3000), or your defined NEXT_PUBLIC_WEBAPP_URL. The first time you run Cal.com, a setup wizard will initialize. Define your first user, and you're ready to go!

## Updating Cal.com

1. Stop the Cal.com stack

    ```bash
    docker compose down
    ```

2. Pull the latest changes

    ```bash
    docker compose pull
    ```
3. Update env vars as necessary.

4. Re-start the Cal.com stack

    ```bash
    docker compose up -d
    ```

## Support

For deployment-related issues, please use the Issues tab in this repository. 

Otherwise, please use the following resources for support.

<p align="left">
    <br />
    <a href="https://cal.com/slack">Slack</a>
    <br />
    <a href="https://cal.com">Website</a>
    <br />
    <a href="https://github.com/calcom/cal.com/issues">Core Cal.com related Issues</a>
    <br />
    <a href="https://github.com/calcom/docker/issues">Container Image specific Issues</a>
    <br />
    <a href="https://github.com/calcom/deployment/issues">Deployment specific Issues</a>
    <br />
    <a href="https://cal.com/roadmap">Roadmap</a>
</p>