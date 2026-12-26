## Build the livescoreboard_app image
## Usage:
##   docker build -t livescoreboard_app ./livescoreboard_app
##   docker run --name livescoreboard_app --rm -p5000:5000 livescoreboard_app

# Use a maintained Node LTS base (Node 20). Node 16 is EOL and its Debian buster
# repositories have been moved to archive, causing apt 404 errors.
FROM node:20-bookworm-slim

# Install supervisor (for process management) and build tools required for native modules
# like better-sqlite3. Clean up apt lists to keep image small.
RUN apt-get update \
	&& apt-get install -y --no-install-recommends \
	   supervisor \
	   build-essential \
	   python3 \
	&& rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy only package manifest first for better build caching
COPY app/package*.json ./

# Install dependencies (better-sqlite3 will compile using the build tools above)
RUN npm install

# Copy the rest of the application source
COPY app .

# Optional: If native modules misbehave you can uncomment the following line
# RUN npm rebuild better-sqlite3 || true

# Configure supervisor
COPY supervisord.conf /etc/supervisord.conf

CMD ["supervisord", "-c", "/etc/supervisord.conf"]
