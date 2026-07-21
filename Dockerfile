FROM ubuntu:22.04

RUN apt-get update && apt-get install -y openssh-server npm && rm -rf /var/lib/apt/lists/*

RUN mkdir /var/run/sshd
# বিল্ডের সময়ই হোস্ট কি জেনারেট করে রাখা
RUN ssh-keygen -A 

RUN useradd -m -s /bin/bash alex
RUN echo 'alex:alex' | chpasswd

RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

RUN npm install -g wstunnel

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080
CMD ["/entrypoint.sh"]
