FROM 'ubuntu:latest'

ARG DEBIAN_FRONTEND=noninteractive

RUN apt update -y && apt upgrade -y
RUN apt install -y --no-install-recommends \
    ca-certificates curl gnupg \
    jq build-essential libssl-dev libffi-dev python3 python3-venv python3-dev python3-pip

# docker
RUN install -m 0755 -d /etc/apt/keyrings
RUN curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
RUN chmod a+r /etc/apt/keyrings/docker.gpg

RUN echo \
  "deb [arch="$(dpkg --print-architecture)" signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  "$(. /etc/os-release && echo "$VERSION_CODENAME")" stable" | \
  tee /etc/apt/sources.list.d/docker.list > /dev/null

RUN apt-get update

RUN apt install --no-install-recommends -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin
RUN \
    echo "ulimits: $(ulimit -Sn):$(ulimit -Hn)"; \
    sed -i 's/ulimit -Hn/# ulimit -Hn/g' /etc/init.d/docker; \
    service docker start; \
    rm -rf /var/cache/apt;

# action-runner
RUN useradd -m runner -g docker

WORKDIR /home/runner

ARG RUNNER_VERSION="2.311.0"

RUN curl -O -L https://github.com/actions/runner/releases/download/v${RUNNER_VERSION}/actions-runner-linux-x64-${RUNNER_VERSION}.tar.gz \
    && tar xzf ./actions-runner-linux-x64-${RUNNER_VERSION}.tar.gz

RUN chown -R runner ~runner && /home/runner/bin/installdependencies.sh

# add additional dependencies
RUN apt install -y --no-install-recommends \
    openjdk-17-jdk maven

# add start script
COPY start-runner.sh start.sh .
RUN chmod +x start-runner.sh start.sh

ENTRYPOINT ["./start.sh"]
