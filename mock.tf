resource "okta_app_oauth" "mock_app" {
  label                     = "Mock App"
  admin_note                = "TF Managed"
  type                      = "web"
  token_endpoint_auth_method = "client_secret_basic"
  grant_types               = ["authorization_code"]
  redirect_uris             = ["http://localhost:3000/callback"]
  post_logout_redirect_uris = ["http://localhost:3000/"]
  login_uri = "http://localhost:3000/"
  response_types            = ["code"]
  hide_web = false
  login_mode = "SPEC"

}


data "okta_group" "production" {
  name = "app_mock_production"
  type = "OKTA_GROUP"
}

data "okta_group" "owners" {
  name = "app_mock_owner"
  type = "OKTA_GROUP"
}


resource "okta_app_group_assignments" "production_assign" {
  app_id = okta_app_oauth.mock_app.id
  group {
    id       = data.okta_group.production.id
    priority = 1
  }
  group {
    id       = data.okta_group.owners.id
    priority = 2
  }
}
