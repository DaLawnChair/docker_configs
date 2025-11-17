#!/usr/bin/env fish 


: '
Purpose:
    * Run simple commands for building images and files
Notice:
    * ALL commands are hard coded in here. Optional advancements should be used.

Usage: 
    `source docker_commands.fish` # using fish will not save these aliases
'

# Variables 
set path_to_folders "/mnt/sn580/docker"
set save_path_folder "/mnt/sn580/projects"

set orig_dir (pwd)

# Aliases of Commands
cd $path_to_folders
alias docker="sudo docker" # give sudo perms to docker
alias run_docker_build="docker build -f dietpi.dockerfile -t dietpi ."
alias run_docker_run="docker run -it --rm -v $save_path_folder:/workdir dietpi"


# change back to the previous directory
cd $orig_dir

# view available commands with grep
echo -e "\n============== Available commands =================="
alias | grep docker




