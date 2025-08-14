#!/bin/bash

# Check if GA_ID is provided
if [ -z "$GA_ID" ]; then
    echo "Error: GA_ID environment variable is required"
    echo "Usage: GA_ID=G-XXXXXXXXXX ./inject_ga.sh"
    exit 1
fi

echo "Using GA ID: $GA_ID"

# Find Streamlit's index.html file
POSSIBLE_PATHS=(
    "/usr/local/lib/python3.12/site-packages/streamlit/static/index.html"
    "$(python3 -c "import streamlit; import os; print(os.path.join(os.path.dirname(streamlit.__file__), 'static', 'index.html'))" 2>/dev/null || echo "")"
)

STREAMLIT_PATH=""
for path in "${POSSIBLE_PATHS[@]}"; do
    if [ -f "$path" ]; then
        STREAMLIT_PATH="$path"
        echo "Found Streamlit path: $path"
        break
    fi
done

if [ -z "$STREAMLIT_PATH" ]; then
    echo "Error: Streamlit index.html not found"
    exit 1
fi

# GA code template with variable substitution
GA_CODE="<!-- Google tag (gtag.js) -->
<script async src=\"https://www.googletagmanager.com/gtag/js?id=$GA_ID\"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', '$GA_ID');

  // PostMessage listener for Streamlit events
  window.addEventListener('message', function(event) {
    if (event.data && event.data.type === 'ga_event') {
      console.log('GA Event:', event.data);
      gtag('event', event.data.event_name, {
        'event_category': event.data.event_category,
        'event_label': event.data.event_label
      });
    }
  });
</script>"

# Use Python to safely inject HTML
python3 -c "
try:
    with open('$STREAMLIT_PATH', 'r') as f:
        html = f.read()
    
    if 'gtag' not in html:
        modified = html.replace('</head>', '''$GA_CODE''' + '</head>')
        with open('$STREAMLIT_PATH', 'w') as f:
            f.write(modified)
        print('GA code successfully injected with ID: $GA_ID')
    else:
        print('GA code already exists, skipping injection')
except Exception as e:
    print(f'Injection failed: {e}')
    exit(1)
"

echo "GA integration completed"
