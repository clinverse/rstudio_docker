docker run -d \
  --name rstudio \
  -p 8989:8787 \
  -e USER=anirban \
  -e PASSWORD=123456 \
  -e USERID=$(id -u) \
  -e GROUPID=$(id -g) \
  -v /media/anirban-shaw/BKUP/Projects/:/home/rstudio/Projects/ \
  rstudio
