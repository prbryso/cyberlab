#!/bin/bash

echo "Creating Cyber Lab Flutter project structure..."

# Core
mkdir -p lib/core/{routing,errors,constants,extensions,state}

# Data
mkdir -p lib/data/{models,repositories,mock}

# Services
mkdir -p lib/services/{password_cracking,encryption,phishing,analytics}

# Theme
mkdir -p lib/theme

# UI
mkdir -p lib/ui/{components,layout,screens,widgets}

# Modules
mkdir -p lib/modules/password_cracking/{ui,logic,data,widgets}
mkdir -p lib/modules/encryption_explorer/{ui,logic,data,widgets}
mkdir -p lib/modules/phishing_detective/{ui,logic,data,widgets}

# Assets
mkdir -p assets/{images,icons,illustrations,mock_data}

# Test
mkdir -p test

echo "Done! Cyber Lab structure created."