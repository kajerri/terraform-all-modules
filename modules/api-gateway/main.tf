data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

data "local_file" "openapi_yaml" {
  filename = "../modules/api-gateway/api.yaml"
}


resource "aws_api_gateway_rest_api" "wallboard_api" {
  name        = var.apigateway_name
  description = "Wallboard reports API Gateway"
  body        = data.local_file.openapi_yaml.content
}

resource "aws_api_gateway_deployment" "api_deployment" {
  rest_api_id = aws_api_gateway_rest_api.wallboard_api.id
  stage_name  = "dev" # Replace with the appropriate stage name
}

# resource "aws_api_gateway_resource" "redirect_resource" {
#   rest_api_id = aws_api_gateway_rest_api.wallboard_api.id
#   parent_id   = aws_api_gateway_rest_api.wallboard_api.root_resource_id
#   path_part   = "proxy-resource"
# }

# resource "aws_api_gateway_method" "redirect_method" {
#   rest_api_id   = aws_api_gateway_rest_api.wallboard_api.id
#   resource_id   = aws_api_gateway_resource.redirect_resource.id
#   http_method   = "ANY"
#   authorization = "NONE"
#   # Integration settings
#   request_parameters = {
#     "method.request.path.proxy" = true
#   }
# }


# resource "aws_api_gateway_integration" "redirect_integration" {
#   rest_api_id             = aws_api_gateway_rest_api.wallboard_api.id
#   resource_id             = aws_api_gateway_resource.redirect_resource.id
#   http_method             = aws_api_gateway_method.redirect_method.http_method
#   integration_http_method = "GET"
#   type                    = "HTTP_PROXY"
#   uri                     = "https://wallboard.na2.successkpi.net/58286549420/wallboard02_245ED86240234B9D6EFCF5B129A8B6D2.html"
# }

# resource "aws_api_gateway_method_response" "redirect_response" {
#   rest_api_id = aws_api_gateway_rest_api.wallboard_api.id
#   resource_id = aws_api_gateway_resource.redirect_resource.id
#   http_method = aws_api_gateway_method.redirect_method.http_method
#   status_code = "200"
# }

# resource "aws_api_gateway_integration_response" "redirect_integration_response" {
#   rest_api_id = aws_api_gateway_rest_api.wallboard_api.id
#   resource_id = aws_api_gateway_resource.redirect_resource.id
#   http_method = aws_api_gateway_method.redirect_method.http_method
#   status_code = aws_api_gateway_method_response.redirect_response.status_code
# }
