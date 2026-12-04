#!/bin/bash
# Generate a local self-signed certificate on first run. Keys are never committed.
if [ ! -f certs/cert.pem ] || [ ! -f certs/key.pem ]; then
  bash ./generate_cert.sh
fi
sudo .venv/bin/streamlit run app.py --server.port 443 --server.sslCertFile certs/cert.pem --server.sslKeyFile certs/key.pem --browser.gatherUsageStats false
