FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV ANDROID_HOME=/opt/android-sdk
ENV PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator

# Zaroori packages, Fluxbox, VNC aur noVNC install karein
RUN apt-get update && apt-get install -y \
    openjdk-17-jdk wget unzip curl git \
    xvfb fluxbox x11vnc novnc websockify \
    libpulse0 libgl1-mesa-glx libnss3 libxcomposite1 \
    libxcursor1 libxi6 libxtst6 libasound2 \
    && rm -rf /var/lib/apt/lists/*

# Android Command Line Tools download aur setup
RUN mkdir -p $ANDROID_HOME/cmdline-tools && \
    wget -q https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip -O /tmp/cmdline-tools.zip && \
    unzip -q /tmp/cmdline-tools.zip -d $ANDROID_HOME/cmdline-tools && \
    mv $ANDROID_HOME/cmdline-tools/cmdline-tools $ANDROID_HOME/cmdline-tools/latest && \
    rm /tmp/cmdline-tools.zip

# Android SDK, Emulator aur light system image (Android 11 / API 30 fast boot ke liye)
RUN yes | sdkmanager --licenses && \
    sdkmanager "platform-tools" "emulator" "system-images;android-30;google_apis;x86_64"

# Virtual Android Phone (AVD) create karein
RUN echo "no" | avdmanager create avd -n android_phone -k "system-images;android-30;google_apis;x86_64" --device "pixel"

COPY start-android.sh /usr/local/bin/start-android.sh
RUN chmod +x /usr/local/bin/start-android.sh

WORKDIR /workspace
