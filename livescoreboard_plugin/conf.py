# Address of the live scoreboard app, as seen from the CTFd container.
# Same VPS: add  extra_hosts: ["host.docker.internal:host-gateway"]  to the ctfd service.
WEBHOOK="http://host.docker.internal:17000"
# Shared secret: must be identical to CTFd_TOKEN in the scoreboard docker-compose.yml
TOKEN="CHANGE_ME_CTFD_TOKEN"
# Optional Discord webhook for first-blood announcements
DISCORD_WEBHOOK=""
