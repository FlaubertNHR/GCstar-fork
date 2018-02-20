#!python
# -*- coding: utf-8 -*-
##############################################################
#
# emulation of GCstar scanner
#
# args:
#      port to use
#      ISBN code or name of file containing a list of codes
#

import sys
import time
import socket

codes = []

nbCodes = 0;

if len(sys.argv) > 2:
    try:
        with open(sys.argv[2]) as f:
            for l in f.readlines():
                codes.append(l.strip())
    except:
        codes.append(sys.argv[2])
else:
    codes.append('9782330024307')
    codes.append('9782723493406')

print codes

print "Starting"
s = socket.socket(
    socket.AF_INET, socket.SOCK_STREAM)

s.connect(('127.0.0.1', int(sys.argv[1])))
print "Connected"

# 9782330024307 : Silo
# 9782266206907 : Secrets (Robert Jordan) => NooSFere
# 2265081574 : Le réveil des Titans => NooSFere
# 2723493407 : Vertical 2
# 2330024304 : Silo => Amazon
# 9782723493406



def sendEAN(code):
    global nbCodes

    nbCodes += 1
    data = "<scans><scan format='EAN_13'>"+code+"</scan></scans>\n"
    print "Sending ", nbCodes, " : ", data
    s.send(data)
    time.sleep(3)
    #i = raw_input().strip()
    i = 'continue'
    if i == 'end': sys.exit()
    
while True:
    print "Sending all codes"
    for code in codes:
        sendEAN(code)

    
    

