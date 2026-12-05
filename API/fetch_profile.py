#!/usr/bin/env python3
# Author: Jayant
import json, urllib.request

url = "https://api.github.com/users/jayantratheecserobotics-cpu"
with urllib.request.urlopen(url) as r:
    data = json.load(r)
print(f"Name: {data['name']}\nRepos: {data['public_repos']}\nFollowers: {data['followers']}")
