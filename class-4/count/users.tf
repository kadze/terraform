#COUNT
resource "aws_iam_user" "users" {
  count = length(var.users)
  name = var.users[count.index]
}

variable users {
  type = list(string)
  default = ["alice", "john", "marat", "kelly", "admin"]
  description = "List of IAM users"
}

#FOR_EACH
resource "aws_iam_user" "users2" {
  #for_each works with a set or map
  for_each = toset(var.users2)
  name = each.value
}

variable "users2" {
  type = list(string)
  default = ["bob", "jimmy", "aslan", "sam", "aaron"]
  description = "List of IAM users"
}