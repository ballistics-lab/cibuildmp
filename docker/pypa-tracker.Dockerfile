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

FROM quay.io/pypa/musllinux_1_2_x86_64@sha256:a62adf52e11a6fe6ae5e89dab77a417eab03c015f2cc78367b88ae5757f26ec9 AS musllinux_1_2_x86_64
FROM quay.io/pypa/musllinux_1_2_i686@sha256:a794274127b03490c3e2c73adf32be430cc6ff64d05c12a06125783242239bcd AS musllinux_1_2_i686
FROM quay.io/pypa/musllinux_1_2_aarch64@sha256:8f1ab723cbb01b40f4be5573a9d27fb342a8f320b8321125d4f55c6c16e33673 AS musllinux_1_2_aarch64
FROM quay.io/pypa/musllinux_1_2_ppc64le@sha256:c17f5159549e4d7554090fa702a9bcb58b6dbf06fc7ec947628abe25abf3abcb AS musllinux_1_2_ppc64le
FROM quay.io/pypa/musllinux_1_2_s390x@sha256:4c1cb2d911f858b2f7c2ebb671ad73e0a23a733bafed64f34dd1ea911cc3b4ae AS musllinux_1_2_s390x
FROM quay.io/pypa/musllinux_1_2_armv7l@sha256:1bf4347530cb6d2896f8e4fcd022d156c08c540dc527234727b351af316d93ca AS musllinux_1_2_armv7l
FROM quay.io/pypa/musllinux_1_2_riscv64@sha256:b4e295dca61e342c194fddc41b4e41b7a4ccfa97a27a0db7e0cf65c228a25084 AS musllinux_1_2_riscv64
FROM quay.io/pypa/manylinux_2_31_armv7l@sha256:ac921e564c5259713da99f8c6ab8581a61fdccfa5a6c1458e8edd46c3a160bb9 AS manylinux_2_31_armv7l
FROM quay.io/pypa/manylinux_2_39_riscv64@sha256:33535984735d92989ee93dc22acdced448d1991fe53ec17b4542c326af9f3998 AS manylinux_2_39_riscv64
