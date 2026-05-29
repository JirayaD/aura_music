import os
import uuid
from fastapi import FastAPI, HTTPException, BackgroundTasks
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import FileResponse
from ytmusicapi import YTMusic
import yt_dlp

app = FastAPI(title="Aura Music Engine")
yt = YTMusic()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

def parse_tracks(results):
    formatted_tracks = []
    for track in results:
        try:
            video_id = track.get("videoId")
            if not video_id:
                continue
            title = track.get("title", "Unknown Title")

            # Parse artist name safely
            artist_name = "Unknown Artist"
            artists_data = track.get("artists")
            if isinstance(artists_data, list) and len(artists_data) > 0:
                first_artist = artists_data[0]  # Fixed: get first element
                if isinstance(first_artist, dict):
                    artist_name = first_artist.get("name", "Unknown Artist")
                elif isinstance(first_artist, str):
                    artist_name = first_artist

            # Parse cover URL safely
            cover_url = ""
            thumbnails_data = track.get("thumbnails")
            if isinstance(thumbnails_data, list) and len(thumbnails_data) > 0:
                # Get the last (usually largest) thumbnail
                last_thumb = thumbnails_data[-1]
                if isinstance(last_thumb, dict):
                    cover_url = last_thumb.get("url", "")
                elif isinstance(last_thumb, str):
                    cover_url = last_thumb

            formatted_tracks.append({
                "id": video_id,
                "title": title,
                "artist": artist_name,
                "cover_url": cover_url
            })
        except Exception:
            # Skip malformed tracks but continue processing others
            continue
    return formatted_tracks

@app.get("/trending")
def get_trending_music():
    results = yt.search("Top Global Songs", filter="songs", limit=20)
    return {"tracks": parse_tracks(results)}

@app.get("/search")
def search_music(q: str):
    results = yt.search(q, filter="songs", limit=20)
    return {"tracks": parse_tracks(results)}

@app.get("/stream/{video_id}")
async def stream_audio(video_id: str, background_tasks: BackgroundTasks):
    # Validate video_id YouTube ID format (basic validation)
    if not video_id or len(video_id) != 11 or not all(c.isalnum() or c in ['-', '_'] for c in video_id):
        raise HTTPException(status_code=400, detail="Invalid video ID")

    # Generate unique filename to prevent race conditions
    file_name = f"temp_{video_id}_{uuid.uuid4().hex}.m4a"

    ydl_opts = {
        'format': 'bestaudio[ext=m4a]/bestaudio/best',
        'outtmpl': file_name,
        'quiet': True,
        'noplaylist': True
    }

    try:
        with yt_dlp.YoutubeDL(ydl_opts) as ydl:
            ydl.download([f"https://www.youtube.com/watch?v={video_id}"])

        # Delete the file immediately after serving it to save space
        background_tasks.add_task(os.remove, file_name)

        return FileResponse(file_name, media_type="audio/mp4")

    except Exception as e:
        # Clean up file if it was created
        if os.path.exists(file_name):
            os.remove(file_name)
        raise HTTPException(status_code=500, detail=str(e))