variable "authentik_url" {
  type = string
}

variable "authentik_token" {
  type      = string
  sensitive = true
}

variable "groups" {
  type    = set(string)
  default = []
}

variable "users" {
  type = map(object({
    name   = string
    email  = string
    groups = optional(list(string), [])
  }))
  default = {}
}

variable "oauth2_applications" {
  type = map(object({
    name               = string
    group              = optional(string, "")
    icon               = optional(string, "")
    description        = optional(string, "")
    redirect_uris      = list(string)
    client_type        = optional(string, "confidential")
    restrict_to_groups = optional(list(string), [])
  }))
  default = {}
}

variable "passkey_login" {
  description = "Login host that gets the passkey flow, e.g. { domain = \"auth.example.com\" }. null keeps authentik's default login."
  type = object({
    domain = string
  })
  default = null
}
