#!/bin/bash

touch lib/main.dart

# Theme files
touch lib/theme/{colors.dart,typography.dart,spacing.dart,theme.dart}

# Core routing
touch lib/core/routing/app_router.dart

# Example model
touch lib/data/models/user_model.dart

# Example service
touch lib/services/analytics/analytics_service.dart

# UI placeholders
touch lib/ui/screens/home_screen.dart
touch lib/ui/components/button.dart
touch lib/ui/layout/app_scaffold.dart

# Module placeholders
touch lib/modules/password_cracking/ui/password_screen.dart
touch lib/modules/encryption_explorer/ui/encryption_screen.dart
touch lib/modules/phishing_detective/ui/phishing_screen.dart

echo "Placeholder Dart files created."