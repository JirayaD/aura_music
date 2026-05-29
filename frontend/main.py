import os
from fastapi import FastAPI, HTTPException, BackgroundTasks
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import FileResponse
from ytmusicapi import YTMusic
import yt_dlp

app = FastAPI(title="Aura Music Engine")

# Initialize the YouTube Music client
yt = YTMusic()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/trending")
def get_trending_music():
    # We will search for 'Top Global Songs' to populate the home screen
    results = yt.search("Top Global Songs", filter="songs", limit=20)
    
    formatted_tracks = []
    for track in results:
        # Extract the highest resolution thumbnail available
        thumbnails = track.get("thumbnails", [{"url": ""}])
        high_res_image = thumbnails[-1]["url"] if thumbnails else ""
        
        formatted_tracks.append({
            "id": track.get("videoId"),
            "title": track.get("title"),
            "artist": track.get("artists", [{"name": "Unknown"}])["name"],
            "cover_url": high_res_image
        })
        
    return {"tracks": formatted_tracks}
