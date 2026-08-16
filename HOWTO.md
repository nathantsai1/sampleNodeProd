docker (for "permanent" localhost)
->
nginx (reverse proxy)
->
let's encrypt (via opencert) (for greater encryption)

# Instructions

# 1: docker
1. Install Docker Desktop on your local computer
2. follow the instructions to make your own personal account
3. add docker extension to code editor of choice (for me, vscode)
4. make Dockerfile
    1. modify as necessary. you should do ur own reseach to make sure this works
5. Test that Dockerfile works
    1. open Docker Desktop // if not already
    1. run the following commands:<br>
    ```
        $ docker --version // check if docker is here.
        $ docker login // follow instructions to login
        $ docker build -t [name]:[tag] . // the tag being a version number, and the name being a string. tag and colon optional
        $ docker images // see if the iamge is there
        $ docker build -t -t [name]:[version] .
        $ docker run -d -p:[external port]:[internal port] [name]:[version]
        $ curl localhost:[external port]
    ```
    3. if this works do this in linux server
        - if used in 
6. configure nginx file (at least for debian)
    1. follow stuff here https://nginx.org/en/linux_packages.html#Debian
    1. then run this:
        - cd ~
        - mkdir -p etc/nginx/conf.d
        - cd etc/nginx/conf.d
        - vim default.conf
    3. paste contents from default.conf into vim
    4. exit with 'esc', ':wq!'
7. configure docker-compose
    1. run 'vim ~/[pathToWorkspace]/docker-compose.yaml
    2. paste in stuff from docker-compose.yaml
    3. spin this up using 'docker compose up'
8. configure ssl/hhtps communication
    1. try this: https://blog.esc.sh/letsencrypt-nginx-definitive-guide/
    2. I havnen't had smth to try so this should work