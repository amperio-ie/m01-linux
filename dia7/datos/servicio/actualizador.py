#!/usr/bin/env python3
# Proceso de práctica: escucha en 127.0.0.1:4444 y no hace nada más.
import socket, time
s = socket.socket()
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(("127.0.0.1", 4444))
s.listen()
while True:
    time.sleep(60)
