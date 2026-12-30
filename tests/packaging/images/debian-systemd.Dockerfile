FROM debian:13@sha256:db311a288aef4e4e0a3c2c1de9a948150774c7a16ac449fc117c899faff8902c

# policy-rc.d keeps services from starting while an image is built; a booted
# system has none.
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl procps systemd systemd-sysv \
 && rm -rf /var/lib/apt/lists/* \
 && rm -f /usr/sbin/policy-rc.d

STOPSIGNAL SIGRTMIN+3
CMD ["/sbin/init"]
