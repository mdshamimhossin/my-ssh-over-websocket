FROM ubuntu:22.04

# প্রয়োজনীয় প্যাকেজ ও SSH ইন্সটল
RUN apt-get update && apt-get install -y openssh-server npm && rm -rf /var/lib/apt/lists/*

# SSH ডিরেক্টরি তৈরি
RUN mkdir /var/run/sshd

# 'alex' ইউজার তৈরি এবং পাসওয়ার্ড 'alex' সেটআপ করা
RUN useradd -m -s /bin/bash alex
RUN echo 'alex:alex' | chpasswd

# SSH রিমোট লগইন পারমিশন কনফিগারেশন
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# WebSocket Tunnel ইন্সটল
RUN npm install -g wstunnel

# স্টার্ট স্ক্রিপ্ট কপি এবং এক্সিকিউট পারমিশন
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080
CMD ["/entrypoint.sh"]
