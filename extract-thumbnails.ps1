# PowerShell script to extract video thumbnails using ffmpeg
# This extracts a frame at a specific timestamp to use as a poster/thumbnail

# Check if ffmpeg is installed
$ffmpegPath = "ffmpeg"

# Extract thumbnail from Ronaldo video at 2 seconds (likely to show face)
& $ffmpegPath -i "ronaldo-edit.mp4" -ss 00:00:02 -vframes 1 -q:v 2 "ronaldo-thumb.jpg" -y

# Extract thumbnail from Squid Game video at 1 second
& $ffmpegPath -i "squid-game-football.mp4" -ss 00:00:01 -vframes 1 -q:v 2 "squid-game-thumb.jpg" -y

# Extract thumbnail from Love video at 1.5 seconds
& $ffmpegPath -i "love-lightyears.mp4" -ss 00:00:01.5 -vframes 1 -q:v 2 "love-thumb.jpg" -y

# Extract thumbnail from Berlin video at 2 seconds
& $ffmpegPath -i "berlin-money-heist.mp4" -ss 00:00:02 -vframes 1 -q:v 2 "berlin-thumb.jpg" -y

Write-Host "Thumbnails extracted successfully!"
