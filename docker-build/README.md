# Build-your-own-image steps

## Steps to build Cal.com app frontend (calcom/cal.com)

1. Create and/or update a `.env` file in this directory by copying and renaming the `.env.example` file with your own values.

2. Check out the repository

3. Navigate to this folder

4. Initialize the calcom submodule using

    `git submodule init calcom`

5. Saturate the submodule using

    `git submodule update calcom`

## Steps to build Cal.com API (calcom/api)

1. Create and/or update a `.env` file in this directory by copying and renaming the `.env.example` file with your own values.

2. Init and saturate the cal.com submodule (steps above)

3. Navigate to the calcom/apps subfolder

4. Initialize the api submodule using

    `git submodule init api`

5. Saturate the submodule using

    `git submodule update api`

6. Navigate back to this subfolder (/docker-build)

7. Build the image

    `docker-compose build api`

## Steps to run your built images locally

1. Create and/or update a `.env` file in this directory by copying and renaming the `.env.example` file with your own values.

2. Perform the above image build steps

3. Run the images. This deployment version introduces Traefik as a load balancer.

    `docker-compose up`

    or, to run detached:
    
    `docker-compose up -d`
