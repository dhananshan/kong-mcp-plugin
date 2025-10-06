#!/usr/bin/env python3
import os
import kong_pdk.pdk.kong as kong

Schema =[
     {"message": {"type": "string"}}
]

version = '0.2.0'
priority = 0

# This is an example plugin that add a header to the response

class Plugin(object):
    def __init__(self, config):
        self.config = config

    def access(self, kong: kong.kong):
        kong.log.info("myplugin access phase called")
        message = self.config.get('message', 'hello')
        kong.response.set_header("x-hello-from-python", message)
        kong.response.set_header("x-python-pid", str(os.getpid()))
        return
    
handler = Plugin    