SHELL := /bin/bash

HOST ?= 0.0.0.0
LOCAL_IP ?= $(shell ifconfig | awk '/inet / && $$2 != "127.0.0.1" {print $$2; exit}')
HUGO_PORT ?= 1313
ADMIN_PORT ?= 8765
TOKEN ?= 123456

.PHONY: help preview admin dev test

help:
	@printf '%s\n' \
	  'make preview  启动 Hugo 本地预览' \
	  'make admin    启动说明书上传后台' \
	  'make dev      同时启动预览和后台，Ctrl+C 一起停止' \
	  'make test     运行后台测试' \
	  '' \
	  '可覆盖端口，例如：make dev HUGO_PORT=1314 ADMIN_PORT=8766 TOKEN=123456'

preview:
	@echo "博客预览：http://$(LOCAL_IP):$(HUGO_PORT)/docs/"
	hugo server --bind $(HOST) --baseURL http://$(LOCAL_IP):$(HUGO_PORT) --buildDrafts --buildFuture --buildExpired --renderToMemory --noBuildLock

admin:
	bash tools/blog-admin/start.sh --host $(HOST) --port $(ADMIN_PORT) --token $(TOKEN)

dev:
	@echo "博客预览：http://$(LOCAL_IP):$(HUGO_PORT)/docs/"
	@echo "后台地址会在启动后显示访问码。按 Ctrl+C 同时停止两个服务。"
	@trap 'kill $$hugo_pid $$admin_pid 2>/dev/null; wait $$hugo_pid $$admin_pid 2>/dev/null' INT TERM EXIT; \
	  hugo server --bind $(HOST) --baseURL http://$(LOCAL_IP):$(HUGO_PORT) --buildDrafts --buildFuture --buildExpired --renderToMemory --noBuildLock & hugo_pid=$$!; \
	  bash tools/blog-admin/start.sh --host $(HOST) --port $(ADMIN_PORT) --token $(TOKEN) & admin_pid=$$!; \
	  wait $$hugo_pid $$admin_pid

test:
	tools/blog-admin/.venv/bin/python -m unittest discover -s tools/blog-admin -p 'test_*.py'
