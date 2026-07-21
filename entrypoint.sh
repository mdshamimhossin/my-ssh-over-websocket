#!/bin/sh

# SSH হোস্ট কি (Host Keys) স্বয়ংক্রিয়ভাবে তৈরি করা
ssh-keygen -A

# SSH সার্ভিস ব্যাকগ্রাউন্ডে চালু করা
/usr/sbin/sshd

# wstunnel সার্ভার চালু করা (যা পোর্ট ৮০৮০ থেকে লোকাল SSH পোর্ট ২২-এ ট্রাফিক পাঠাবে)
wstunnel --server ws://0.0.0.0:8080 --tunnel 127.0.0.1:22
