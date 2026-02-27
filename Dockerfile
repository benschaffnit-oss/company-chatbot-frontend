FROM python:3.12-slim

# Upgrade pip to avoid any old bugs during install
RUN pip install --upgrade pip

WORKDIR /app
COPY requirements.txt .
RUN ls -la /app                  # Show all files in /app
RUN cat /app/requirements.txt    # Print the EXACT contents Docker sees
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
# Use the global install path (this is where pip usually puts binaries in slim images)
CMD ["/usr/local/bin/streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]