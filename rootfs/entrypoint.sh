#!/usr/bin/env sh

: ${K3S_VERSION}

# -------------------------------------------------------------------------------
#    Liftoff!
# -------------------------------------------------------------------------------
exec env -i \
    HOME="$HOME" \
    K3S_VERSION="$K3S_VERSION" \
    KUBECONFIG="/root/.kube/config" \
    S6_STAGE2_HOOK="/usr/bin/s6-stage2-hook" \
    /init
