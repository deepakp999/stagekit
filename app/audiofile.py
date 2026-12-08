import os

def resolve(path: str) -> str:
    """Return the .flac twin of a .wav path if the WAV was compressed; else the path unchanged."""
    if path.endswith(".wav") and not os.path.exists(path):
        flac = path[:-4] + ".flac"
        if os.path.exists(flac):
            return flac
    return path
