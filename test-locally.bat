docker build -t dorimon/task-flow-manager-test .
docker stop task-flow-manager
docker run -d -p 8083:80 --rm --name task-flow-manager dorimon/task-flow-manager-test
