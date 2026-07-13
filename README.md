# FloorPlanTo3D API

Flask API and Mask R-CNN pipeline for converting 2D floor plan images into structured outputs used by a 3D visualization client.

## Screenshots

| AI Recognition | Dynamic Generation |
|---|---|
| <img src="assets/screenshots/ai-recognition-network.png" width="420" alt="AI recognition network" /> | <img src="assets/screenshots/dynamic-generation.png" width="420" alt="Dynamic 3D generation" /> |

| Generated 3D View | Spawn Selection | Walkthrough View |
|---|---|---|
| <img src="assets/screenshots/generated-3d-view.png" width="280" alt="Generated 3D floor plan view" /> | <img src="assets/screenshots/spawn-selection.png" width="280" alt="Spawn selection view" /> | <img src="assets/screenshots/walkthrough-view.png" width="280" alt="Walkthrough view" /> |

## Model Weights

The trained model is stored at:

```text
weights/maskrcnn_15_epochs.h5
```

It is not committed in this repository because it is larger than GitHub's normal file limit. Place the trained file at that path before running the API, or upload it separately with Git LFS / Hugging Face storage.

# Deploying this Server to Hugging Face Spaces

This repository contains a Flask-based API using Mask R-CNN. The weights are expected at `weights/maskrcnn_15_epochs.h5`.

The easiest way to host this (for free) is Hugging Face Spaces (Docker mode). The `Dockerfile` in this repo will be used by Spaces to build and run the server.

## Quick checklist before deploying

- Ensure `.gitattributes` exists and includes `*.h5 filter=lfs diff=lfs merge=lfs -text` (Git LFS tracking).
- Make sure your large weights file is pushed via Git LFS (already done if you followed previous steps).
- `requirements.txt` must contain `gunicorn` (present).

## Create a Hugging Face Space

1. Sign in or create a Hugging Face account: https://huggingface.co/
2. Go to https://huggingface.co/spaces and click **Create new Space**.
3. Choose these options:
   - Space name: a unique name (e.g., `floorplan-api`)
   - SDK: **Docker**
   - Hardware: **Free** (provides ~16GB RAM)
4. Click **Create Space**.

## Push your repo to the Space

You can add the Hugging Face Space as a Git remote and push directly. Replace `<HF_USERNAME>` and `<SPACE_NAME>` with your values.

1. Create an access token on Hugging Face: https://huggingface.co/settings/tokens (Scope: `write`)
2. In PowerShell, run:

```powershell
# Add HF remote (only once)
git remote add huggingface https://huggingface.co/spaces/<HF_USERNAME>/<SPACE_NAME>

# Push to HF (you will be prompted for credentials - use your HF username and the token as password)
git push huggingface main
```

Notes:
- If you prefer, you can upload files via the Web UI in the Space's Files tab, but pushing via Git is easier for large repos tracked by Git LFS.
- The build logs will appear on the Space page. HF will run the `Dockerfile` automatically.

## After pushing

- Go to your Space page. You will see build logs. Wait for the build to finish and the app to start.
- The Space will expose a URL where your Flask server is accessible.

## Troubleshooting

- If dependencies fail to install, inspect the logs for the package name and consider pinning versions in `requirements.txt`.
- If you run into memory errors, ensure you selected the Free space hardware (16GB) and you are not using a smaller plan.

## Local testing

Before pushing, you can build and run the Docker image locally (requires Docker Desktop):

```powershell
# Build image
docker build -t floorplan-api:local .

# Run container (map port 7860)
docker run -p 7860:7860 floorplan-api:local
```

Then open http://localhost:7860 in your browser.

---

If you'd like, I can (1) add a small health-route to `application.py` that returns `Server Running`, (2) test building the Docker image here, or (3) walk through pushing to Hugging Face Spaces step-by-step with you.

