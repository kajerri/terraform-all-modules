resource "aws_account_alternate_contact" "operations" {
  count = var.is_gov_cloud ? 0 : 1

  alternate_contact_type = "OPERATIONS"

  name          = "Operations"
  title         = "Operations"
  email_address = "operations@successkpi.com"
  phone_number  = "+1 571 406 4266"
}

resource "aws_account_alternate_contact" "security" {
  count = var.is_gov_cloud ? 0 : 1

  alternate_contact_type = "SECURITY"

  name          = "Security"
  title         = "Security"
  email_address = "security@successkpi.com"
  phone_number  = "+1 571 406 4266"
}


resource "aws_account_alternate_contact" "billing" {
  count                  = var.is_gov_cloud ? 0 : 1
  alternate_contact_type = "BILLING"

  name          = "Operations"
  title         = "Operations"
  email_address = "operations@successkpi.com"
  phone_number  = "+1 571 406 4266"
}
