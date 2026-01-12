# Add cloudflare gpg key
sudo mkdir -p --mode=0755 /usr/share/keyrings
curl -fsSL https://pkg.cloudflare.com/cloudflare-public-v2.gpg | sudo tee /usr/share/keyrings/cloudflare-public-v2.gpg >/dev/null

# Add this repo to your apt repositories
echo 'deb [signed-by=/usr/share/keyrings/cloudflare-public-v2.gpg] https://pkg.cloudflare.com/cloudflared any main' | sudo tee /etc/apt/sources.list.d/cloudflared.list

# install cloudflared
sudo apt-get update && sudo apt-get install cloudflared

# Verify installation
sudo cloudflared service install eyJhIjoiNGViZGVkOWJhYjA5OWQ1YzliOTgzYThiZmU5OTFjNDIiLCJ0IjoiMjYyMzk0MmItNGEwNi00MGUyLTk1YTEtZTIyZTllOTUyODczIiwicyI6IlpqRm1NVFV5TnpRdFl6WXlZUzAwWVRkbUxUa3dObVV0TW1WaU16azFaRGMzTnpNeSJ9