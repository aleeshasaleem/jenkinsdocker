FROM mcr.microsoft.com/playwright/java:v1.56.0-noble

USER root

RUN apt-get update && apt-get install -y maven \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

# Remove existing target folder during image build
RUN rm -rf /app/target

# Execute Maven tests without clean plugin
CMD ["mvn", "test"]