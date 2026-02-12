resource "aws_iam_user" "defaule" {
  count = 3
  name = "alice-${count.index}"
  #index starts from 0
}

