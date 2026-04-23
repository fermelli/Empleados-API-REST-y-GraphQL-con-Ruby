FROM ruby:3.3-slim

RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends \
      build-essential \
      git \
      curl \
      libyaml-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install --jobs 4 --retry 3

COPY . .

RUN chmod +x bin/rails bin/rake

EXPOSE 3001

CMD ["bash", "-c", "bundle install && bundle exec rake db:mongoid:create_indexes 2>/dev/null && bundle exec bin/rails server -b 0.0.0.0 -p 3001"]
