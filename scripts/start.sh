#!/bin/bash
nomeApp="lab4-app"
npm install 
sudo supervisord
sudo supervisorctl start $nomeApp

