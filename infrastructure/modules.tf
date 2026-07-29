
# -------------------------
# PROD (www.example.com with apex redirect)
# -------------------------
module "website_prod" {
  source              = "./modules/website_ssr"
  project_id          = var.project_id
  environment         = "prod"
  base_domain         = var.base_domain
  lambda_layer_arn = aws_lambda_layer_version.lambda_layer_website_ssr.arn
  lambda_role_arn  = aws_iam_role.lambda_exec_website_ssr.arn
  lambda_zip_path  = data.archive_file.lambda_website_ssr_zip.output_path
  # Cert must include BOTH example.com and www.example.com
  acm_certificate_arn = var.aws_website_acm_arn
}
module "website_dev" {
  source           = "./modules/website_ssr"
  project_id       = var.project_id
  environment      = "dev"
  base_domain      = var.base_domain
  lambda_layer_arn = aws_lambda_layer_version.lambda_layer_website_ssr.arn
  lambda_role_arn  = aws_iam_role.lambda_exec_website_ssr.arn
  lambda_zip_path  = data.archive_file.lambda_website_ssr_zip.output_path
  # Cert must include BOTH example.com and www.example.com
  acm_certificate_arn = var.aws_website_acm_arn
}
module "website_staging" {
  source              = "./modules/website_ssr"
  project_id          = var.project_id
  environment         = "staging"
  base_domain         = var.base_domain
  lambda_layer_arn = aws_lambda_layer_version.lambda_layer_website_ssr.arn
  lambda_role_arn  = aws_iam_role.lambda_exec_website_ssr.arn
  lambda_zip_path  = data.archive_file.lambda_website_ssr_zip.output_path
  # Cert must include BOTH example.com and www.example.com
  acm_certificate_arn = var.aws_website_acm_arn
}
