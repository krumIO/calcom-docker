# Build-your-own-image steps

## Steps to build Cal.com app frontend (calcom/cal.com)

1. Create and/or update a `.env` file in this directory by copying and renaming the `.env.example` file with your own values.

2. Check out this repository

3. Navigate to this folder

4. Initialize the calcom submodule using

    `git submodule init calcom`

5. Saturate the submodule using

    `git submodule update calcom`

### Troubleshooting

* To remove the submodule run

    `git submodule deinit calcom`

## Steps to build Cal.com API (calcom/api)

<b>NOTE! These steps require usage of SSH key authentication, and access to the calcom/api repository!</b><br/>
Find steps for managing an SSH key with your local machine and Github here: <br/>
https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent

1. Create and/or update a `.env` file in this directory by copying and renaming the `.env.example` file with your own values.

2. Init and saturate the cal.com submodule (steps above)

3. Navigate to the calcom subfolder

4. Initialize the api submodule using

    `./git-setup.sh api`

5. Navigate back to this subfolder (/docker-build)

6. Build the image

    `docker-compose build api`

### Troubleshooting

* "You don't have access to: 'api' module." - This suggests the SSH git authentication was not successful

    * If you do not have access to calcom/api, you must request access with your Cal.com EE Support contact

    * If you DO have access, make sure SSH authentation is set up properly on your machine.

* Creating a local SSH key and adding it to the ssh-agent

    * https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent?platform=linux

* Adding your keypair to your github account

    * https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account

## Steps to run your built images locally

1. Create and/or update a `.env` file in this directory by copying and renaming the `.env.example` file with your own values.

2. Perform the above image build steps

3. Run the images. This deployment version introduces Traefik as a load balancer.

    `docker-compose up`

    or, to run detached:
    
    `docker-compose up -d`
