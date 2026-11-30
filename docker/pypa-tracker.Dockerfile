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

FROM quay.io/pypa/musllinux_1_2_x86_64@sha256:5ac31d94cd3fc293482758b7d5fe6f985b10ae53ad35d03668fb2d8eea37082e AS musllinux_1_2_x86_64
FROM quay.io/pypa/musllinux_1_2_i686@sha256:bab729285fdb1ccf148b80b50a5f0ed221b78488b43426996af4fcd74646d8fc AS musllinux_1_2_i686
FROM quay.io/pypa/musllinux_1_2_aarch64@sha256:eba0b772603fa4674eff55cd1beb7667ae8823406531527278362ed0329f8e24 AS musllinux_1_2_aarch64
FROM quay.io/pypa/musllinux_1_2_ppc64le@sha256:1d0a4b3e099815f1947d0323e4872e85f954b04f5329ea9889fdb84782111a93 AS musllinux_1_2_ppc64le
FROM quay.io/pypa/musllinux_1_2_s390x@sha256:51ec4935286266035147412dd6c37de0051896c2899384f70bf172914f43c3fa AS musllinux_1_2_s390x
FROM quay.io/pypa/musllinux_1_2_armv7l@sha256:1039d22c90e5594ab5fe57ea56a978ce8feae92cc32a1140f13f8da785427acc AS musllinux_1_2_armv7l
FROM quay.io/pypa/musllinux_1_2_riscv64@sha256:c69d4dec6b797d0f94864100b5ea0a8074c4584f2500fba63224d5a090dd0ed4 AS musllinux_1_2_riscv64
FROM quay.io/pypa/manylinux_2_31_armv7l@sha256:94cc62094db3a73427ff0b7f185cd9ebb0556a0142af9d54b6e69f3160de4fe9 AS manylinux_2_31_armv7l
FROM quay.io/pypa/manylinux_2_39_riscv64@sha256:236a7d7c01be9d05c356f51d7052b197fe841dcbf3d013ae093953c6dc793694 AS manylinux_2_39_riscv64
