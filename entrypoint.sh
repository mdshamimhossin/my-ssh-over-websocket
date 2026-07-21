#!/bin/sh

# লিনাক্স এনভায়রনমেন্টে পোর্ট ভ্যারিয়েবল সেট না থাকলে ডিফল্ট ৮০৮০ ধরা
TARGET_PORT="${PORT:-8080}"

# SSH রান করার জন্য প্রয়োজনীয় হোস্ট কি তৈরি করা
if [ ! -f /etc/ssh/ssh_host_rsa_key ]; then
    ssh-keygen -A
fi

# SSH সার্ভিস ব্যাকগ্রাউন্ডে চালু করা
/usr/sbin/sshd

# wstunnel সার্ভার চালু করা (যা ডাইনামিক পোর্ট থেকে লোকাল SSH পোর্ট ২২-এ ট্রাফিক পাঠাবে)
exec wstunnel --server ws://0.0.0.0:"$TARGET_PORT" --tunnel 127.0.0.1:22
