Dockerfile to build esp32 rust.

```
docker run -t --rm -e HOME=/tmp -u root:root -v $PWD:/project -w /project esp-rust:latest cargo build
```
