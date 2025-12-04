.PHONY: deploy

REMOTE_HOST=dev-151

deploy:
	rsync -avz --exclude-from=.rsyncignore . $(REMOTE_HOST):/data/torna-mcp/
	ssh $(REMOTE_HOST) "cd /data/torna-mcp && bash scripts/docker-deploy.sh"