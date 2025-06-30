# Windows: https://ffmpeg.org/download.html 
#Linux: sudo apt install ffmpeg
 
# pip install yt-dlp
import yt_dlp

url = 'https://www.youtube.com/playlist?list=TU_ID_DE_PLAYLIST'

ydl_opts = {
    'format': 'bestaudio/best',
    'outtmpl': '%(playlist_title)s/%(playlist_index)s - %(title)s.%(ext)s',
    'noplaylist': False,
    'ignoreerrors': True,
    'postprocessors': [
        {  # Extrae el audio
            'key': 'FFmpegExtractAudio',
            'preferredcodec': 'mp3',
            'preferredquality': '192',
        },
        {  # Opcional: Agrega metadatos si están disponibles
            'key': 'FFmpegMetadata',
        }
    ],
}

with yt_dlp.YoutubeDL(ydl_opts) as ydl:
    ydl.download([url])