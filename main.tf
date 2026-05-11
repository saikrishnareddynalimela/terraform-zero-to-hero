resource "local_file" "secret" {

    content  = "hello world "
  filename = "$secret.txt"
}