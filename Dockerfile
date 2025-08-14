FROM python:3.12-slim

# Build argument for GA ID
ARG GA_ID
ENV GA_ID=${GA_ID}

WORKDIR /app

# Install Streamlit
RUN pip install streamlit

# Copy application files
COPY app.py .
COPY scripts/inject_ga.sh /tmp/inject_ga.sh

# Execute GA injection script with GA_ID
RUN chmod +x /tmp/inject_ga.sh && GA_ID=${GA_ID} /tmp/inject_ga.sh && rm /tmp/inject_ga.sh

# Expose port
EXPOSE 8501

# Start application
CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]
