#!python
# -*- coding: utf-8 -*-
##############################################################
#
# emulation of GCstar scanner
#

import sys
import time
import socket

print "Starting"
s = socket.socket(
    socket.AF_INET, socket.SOCK_STREAM)

s.connect(("127.0.0.1", int(sys.argv[1])))
print "Connected"

if len(sys.argv) > 2:
    code = sys.argv[2]
else:
    code = '9782330024307'

# 9782330024307 : Silo
# 2723493407 : Vertical 2
# 2330024304 : Silo => Amazon
# 9782266206907 : Secrets (Robert Jordan) => NooSFere
# 2265081574 : Le réveil des Titans => NooSFere

data = "<scans><scan format='EAN_13'>"+code+"</scan></scans>\n"
print "Sending ", data
s.send(data)
#print "Sent - Waiting"
#response = s.recv(1024)
#print "Response:",response

time.sleep(10)
s.close()
time.sleep(10)

print "Starting"
s = socket.socket(
    socket.AF_INET, socket.SOCK_STREAM)

s.connect(("127.0.0.1", int(sys.argv[1])))
print "Connected"

# Vertical 2
# 
data = "<scans><scan format='EAN_13'>9782723493406</scan></scans>\n"
print data
s.send(data)
print "Sent - Waiting"
time.sleep(15)
print "Closing"
s.close()

