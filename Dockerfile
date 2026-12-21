FROM ruby:4.0.10-bookworm

RUN apt-get update -qq && \
    apt-get install -y \
    build-essential \
    default-libmysqlclient-dev \cd ~/projects/DepartmentStudentApplication
    default-mysql-client \
    pkg-config \
    nodejs \
    npm && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile Gemfile.lock ./

RUN gem install bundler -v 4.0.18 && \
    bundle _4.0.18_ install

COPY . .

EXPOSE 3001

CMD ["bash", "-c", "rm -f tmp/pids/server.pid && bundle exec rails s -b 0.0.0.0 -p 3001"]