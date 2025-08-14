# Streamlit Google Analytics Integration

A simple Streamlit app with GA4 tracking for Docker deployments.

## Quick Start

### 1. Get Your GA4 ID
Get your Measurement ID from Google Analytics (format: `G-XXXXXXXXXX`)

### 2. File Structure
```
your-project/
├── app.py
├── Dockerfile
└── scripts/
    └── inject_ga.sh
```

### 3. Build & Run
```bash
# Replace G-YOUR-ACTUAL-ID with your real GA ID
docker build --build-arg GA_ID=G-YOUR-ACTUAL-ID -t streamlit-ga-test .
docker run -p 8501:8501 streamlit-ga-test
```

### 4. Test
- Open http://localhost:8501
- Click buttons, enter text
- Check browser console for "GA Event:" logs
- Check GA4 Real-time reports

## Deployment

### Heroku
Create `heroku.yml`:
```yaml
build:
  docker:
    web:
      dockerfile: Dockerfile
      args:
        GA_ID: G-YOUR-ACTUAL-ID
```

## Important Notes

- ⚠️ Only works with Docker (not Streamlit Cloud)
- ⚠️ Never commit your GA ID to Git
- ✅ Events tracked: button clicks, text input, dropdown selections

## Troubleshooting

- **No events?** Check browser console and verify GA ID
- **Build fails?** Ensure `--build-arg GA_ID=G-XXXXXXXXXX` is included
- **Container issues?** Check port 8501 is available

