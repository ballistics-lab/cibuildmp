# Not a build step. Dependabot's own docker ecosystem, pointed at this
# directory (.github/dependabot.yml), reads `FROM` lines and opens a PR
# when the digest a tag currently resolves to moves -- this file exists so
# it has something to read for the nine `unix` cells that have no
# Dockerfile of their own (record 0044/0058: `armv7l`'s `manylinux_2_31`,
# `riscv64`'s `manylinux_2_39`, and every `musllinux_1_2` cell -- each
# verified to be a bare `FROM` and nothing else, so publishing a second
# copy under a cibuildmp name would have been pure overhead). The other
# five `unix` Dockerfiles already carry a real, buildable `FROM
# quay.io/pypa/...@sha256:...` of their own and need no entry here;
# duplicating them would just be two things Dependabot has to agree with
# each other.
#
# `bin/update_docker.py --pypa` is what actually moves a pin in
# `resources/pinned_pypa_images.toml` -- a Dependabot PR against this file
# is a notification that a base moved, not a fix: bumping the real pin is
# still a maintainer's own reviewed decision (a new base can mean a new
# libc floor, not just routine hygiene -- that script's own docstring).
# `FROM` lines below are copied verbatim from that file's own cells, kept
# in the same order.

FROM quay.io/pypa/musllinux_1_2_x86_64@sha256:3eb2e2af0b4746cdaeb1a12e40bbe9a92162c46453036133c40fb4e233baada2 AS musllinux_1_2_x86_64
FROM quay.io/pypa/musllinux_1_2_i686@sha256:4514a14dd7ba1e86e2998cf4c653589093e933762cf3827dc4871858b770929a AS musllinux_1_2_i686
FROM quay.io/pypa/musllinux_1_2_aarch64@sha256:c32dae7865a1962ed35654bd0d001f75c2414cc8220c6f3cd6067633b69a3df6 AS musllinux_1_2_aarch64
FROM quay.io/pypa/musllinux_1_2_ppc64le@sha256:59c67667cb42c57ec615b15575f9554216b5882582e1916d68175a47339dd709 AS musllinux_1_2_ppc64le
FROM quay.io/pypa/musllinux_1_2_s390x@sha256:c0d84e2276c759d1e1df372c128060bc85dc0da1c3aac8661e2424ea979ea3ac AS musllinux_1_2_s390x
FROM quay.io/pypa/musllinux_1_2_armv7l@sha256:b6752c2ad6a02083e33b3b929fe62f40fbd38ff2c9cd7932cf4cdc8cc86989f6 AS musllinux_1_2_armv7l
FROM quay.io/pypa/musllinux_1_2_riscv64@sha256:157092e60fb2e64b51abf94e096af97ff5599eb11ebfa95673bb9925e2c5519e AS musllinux_1_2_riscv64
FROM quay.io/pypa/manylinux_2_31_armv7l@sha256:e1d09f7281e800d0a408cbb39fff73e06ed09b95b9ecc237f087a74e8ae26204 AS manylinux_2_31_armv7l
FROM quay.io/pypa/manylinux_2_39_riscv64@sha256:4a685fd4f6fac0b792d92daaa434eef41cf8f9655dd2b8c05b59e52e5b349c0a AS manylinux_2_39_riscv64
