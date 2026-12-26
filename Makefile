PREFIX ?= /usr/local
DESTDIR ?=

BINS := yt-audio yt-audio-playlist yt-video yt-video-playlist yt-x yt-dlp-music-postprocess
SHELL_SCRIPTS := yt-audio yt-audio-playlist yt-video yt-video-playlist yt-x yt-common.sh tests/test-yt-video.sh tests/test-yt-video-playlist.sh

.PHONY: install test check

install:
	@for b in $(BINS); do \
	  install -Dm755 "$$b" "$(DESTDIR)$(PREFIX)/bin/$$b"; \
	done
	install -Dm644 yt-common.sh "$(DESTDIR)$(PREFIX)/lib/yt-tools/yt-common.sh"

test:
	bash tests/test-yt-video.sh
	bash tests/test-yt-video-playlist.sh

check:
	bash -n $(SHELL_SCRIPTS)
	python3 -m py_compile yt-dlp-music-postprocess
	@if command -v shellcheck >/dev/null 2>&1; then \
	  shellcheck -x -e SC1091,SC2015,SC2154 $(SHELL_SCRIPTS); \
	fi
