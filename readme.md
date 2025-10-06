## ⚙️ Overview

This Terraform code:

- Creates an **OIDC web application** in Okta (`type = "web"`)
- Uses **Authorization Code** grant and `client_secret_basic` authentication
- Sets up **redirect URIs** for a local app (`http://localhost:3000`)
- Assigns access via two existing groups:
  - `app_mock_production`
  - `app_mock_owner`
- Uses `login_mode = "SPEC"` to make the app visible on the Okta dashboard
