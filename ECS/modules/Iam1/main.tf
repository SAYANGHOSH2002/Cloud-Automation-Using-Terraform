resource "aws_iam_role" "iam_role_ecs" {
    name = var.name   
    assume_role_policy = data.aws_iam_policy_document.iam_policy.json
}

# resource "aws_iam_access_key" "credentials" {
#     user = aws_iam_user.iam_user1.name
# }

# resource "aws_iam_user_login_profile" "credentials" {
#     user = aws_iam_user.iam_user1.name
#     password_reset_required = true
# }

# resource "aws_iam_user_policy" "ecs_policy" {
#     assume_role_policy = data.aws_iam_policy_document.assume_role_policy.json
# }

data "aws_iam_policy_document" "iam_policy" {
    statement {
        actions = ["sts:AssumeRole"]
        principals {
            type = "Service"
            identifiers = ["ecs-tasks.amazonaws.com"]
        }
    }
}