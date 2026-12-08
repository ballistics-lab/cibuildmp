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

FROM quay.io/pypa/musllinux_1_2_x86_64@sha256:2454dbb78e7ce3bc46ecdaf503d16b54cf01b334b2b445e1d323d8b86be48894 AS musllinux_1_2_x86_64
FROM quay.io/pypa/musllinux_1_2_i686@sha256:7d08c0c56c2664e7ef61e3e1ef1bb2cd1a1f353c1254702f33cab37fbef8d564 AS musllinux_1_2_i686
FROM quay.io/pypa/musllinux_1_2_aarch64@sha256:7d5d2e0dea0621ba2d623a0ddf04d442892d67aeb04e2178b5579ed676dd80b0 AS musllinux_1_2_aarch64
FROM quay.io/pypa/musllinux_1_2_ppc64le@sha256:190fb96d662c1fd77fd7004a3b4fd3ed60f5f59b503dfe06fab1a63fc3f72a0f AS musllinux_1_2_ppc64le
FROM quay.io/pypa/musllinux_1_2_s390x@sha256:b273e99ee1009e2a0e75f81349bbb8bd0a051a5ee5d7adc704e362f9c6487d90 AS musllinux_1_2_s390x
FROM quay.io/pypa/musllinux_1_2_armv7l@sha256:41ce406e2b101cda0eba7cb8fd7d7066a40e1c068962a5aebbfe508f3b79241c AS musllinux_1_2_armv7l
FROM quay.io/pypa/musllinux_1_2_riscv64@sha256:b307f07e87826d0cf8ed5f6136de9543b1f8535f37410c5cdd3e1a04ee7e96ae AS musllinux_1_2_riscv64
FROM quay.io/pypa/manylinux_2_31_armv7l@sha256:750a744761ed42b6ff30459e63e32a388f5854213895a55cad5f3536941c364d AS manylinux_2_31_armv7l
FROM quay.io/pypa/manylinux_2_39_riscv64@sha256:40c8f40501164fd07ab51bf2a5ed8108083a96070c3ae3385dc296593b430903 AS manylinux_2_39_riscv64
