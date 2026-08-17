#!/usr/bin/with-contenv bashio

TUNNEL_TOKEN=$(bashio::config 'tunnel_token')
LOG_LEVEL=$(bashio::config 'log_level')

if bashio::var.is_empty "${TUNNEL_TOKEN}"; then
    bashio::log.fatal "tunnel_token is required. Set it in the add-on configuration."
    exit 1
fi

# Fail loudly if the bundled binary was built for another architecture. Without
# this the only symptom is "exec format error" from the CMD, which reads like a
# broken add-on rather than a wrong image.
if ! AGENT_VERSION=$(/usr/local/bin/tunnel-agent --version 2>&1); then
    bashio::log.fatal "The bundled tunnel agent does not run on this machine ($(uname -m))."
    bashio::log.fatal "${AGENT_VERSION}"
    bashio::log.fatal "Please report this at https://github.com/Nubulus-Network/ha-addon-nubulus-tunnel/issues"
    exit 1
fi

export TUNNEL_TOKEN
export LOG_LEVEL

bashio::log.info "Starting Nubulus Tunnel agent (${AGENT_VERSION}, arch=$(uname -m), log_level=${LOG_LEVEL})"

exec /usr/local/bin/tunnel-agent
