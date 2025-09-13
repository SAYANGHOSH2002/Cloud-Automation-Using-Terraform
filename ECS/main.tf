module "Iam1" {
    source = "./modules/Iam1"
    # username = var.username
    policy_name = var.policy_name
}