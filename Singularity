BootStrap: docker
From: ubuntu:22.04

%environment
    export PATH=/usr/local/bin:$PATH
    export CONDA_ENVS_PATH=/opt/miniforge/envs

%files
    .singularityignore /.singularityignore

    singularity_tmp/backend /srv/hgapp/app/backend
    singularity_tmp/frontend /srv/hgapp/app/frontend
    singularity_tmp/pipeline /mnt/repository/pipeline

%post
    export DEBIAN_FRONTEND=noninteractive

    find /srv/ -type f -name ".env*" -exec rm -f {} +
    find /mnt/ -type f -name ".env*" -exec rm -f {} +

    # MINIFORGE, CONDA
    export PATH=/opt/miniforge/bin:$PATH

    # DATABASE
    mkdir -p /data/db

    # BACKEND, FRONTEND
    mkdir -p /srv/hgapp/app/backend
    mkdir -p /srv/hgapp/app/frontend
    mkdir -p /mnt/repository/pipeline

    # WORKDIR
    cd /srv/hgapp

%runscript
    echo "Singularity runscript executed."
    # DATABASE
    # mongod --dbpath /data/db --logpath /var/log/mongodb.log --fork
    # pm2 start ecosystem.config.js --env production
