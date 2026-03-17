#!/bin/bash

# install_dependencies.sh

set -e  # Exit immediately if a command exits with a non-zero status

# Function to install a software tool
install_tool() {
    local tool_name=$1
    local install_command=$2
    local version_check_command=$3

    echo "Installing $tool_name..."

    # Check if the tool is already installed
    if command -v $tool_name &> /dev/null; then
        echo "$tool_name is already installed. Checking version..."
        $version_check_command
        return 0
    fi

    # Install the tool
    eval "$install_command"

    # Verify the installation
    if command -v $tool_name &> /dev/null; then
        echo "$tool_name installed successfully."
    else
        echo "$tool_name installation failed!" >&2
        exit 1
    fi
}

# Install Trimmomatic
install_tool "trimmomatic" "sudo apt-get install -y trimmomatic" "trimmomatic -version"

# Install Kraken
install_tool "kraken" "sudo apt-get install -y kraken" "kraken --version"

# Install BWA
install_tool "bwa" "sudo apt-get install -y bwa" "bwa
--version"

# Install MEGAHIT
install_tool "megahit" "sudo apt-get install -y megahit" "megahit -v"

# Install QUAST
install_tool "quast" "sudo apt-get install -y quast" "quast --version"

# Install Abricate
install_tool "abricate" "sudo apt-get install -y abricate" "abricate --version"

# All tools installed
echo "All dependencies have been installed successfully!"