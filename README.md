# aur-yt-tools

Suite de wrappers para `yt-dlp` empaquetada como dúo de `haku-os` (`aur-yt-tools` + `aur-yt-tools-arch`).

## Herramientas incluidas

- `yt-audio`: descarga de audio musical en Opus con carátula 1:1 y post-procesado.
- `yt-audio-playlist`: descarga de playlists de audio/podcasts en Opus con historial.
- `yt-video`: descarga de video individual (`<=1080p` MP4) con pre-chequeo de subtítulos y menú de calidades.
- `yt-video-playlist`: descarga de playlists de video (`<=1080p` MP4) con perfil único e historial.
- `yt-x`: descarga de videos de X (Twitter) con cookies de Chrome por defecto.
- `yt-dlp-music-postprocess`: normalización de tags y carátula cuadrada 1:1 para audio.
- `yt-common.sh`: helpers compartidos instalados en `/usr/local/lib/yt-tools/yt-common.sh`.

## Directorio de descargas

Resolución dinámica: `YT_BASE_DIR` → `/zt/yt-downloads` (si existe `/zt`) → `$HOME/yt-downloads`.

## Instalación

```bash
make PREFIX=/usr/local install
```

## Pruebas

```bash
make check
make test
```
