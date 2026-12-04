#!/bin/bash

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
source $DIR/../../.env

# The name ("authelia") is part of the redirect URI declared in the Authelia configuration
echo "### Adding Authelia as an OIDC authentication source"
docker exec git sh -c "su -c 'gitea admin auth add-oauth --name authelia --provider openidConnect --key gitea --secret \"${GITEA_OIDC_CLIENT_SECRET}\" --auto-discover-url https://${AUTH_DOMAIN}/.well-known/openid-configuration --scopes \"openid email profile\"' git"
