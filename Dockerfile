FROM ruby:3.3

RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends \
      libpq-dev \
      libyaml-dev \
      curl && \
    rm -rf /var/lib/apt/lists/*

ENV BUNDLE_PATH=/bundle
ENV GEM_HOME=/bundle
ENV PATH=/bundle/bin:$PATH

WORKDIR /app

COPY Gemfile Gemfile.lock ./

RUN bundle install

COPY entrypoint.sh /usr/bin/entrypoint.sh
RUN chmod +x /usr/bin/entrypoint.sh

COPY . .

EXPOSE 3000

ENTRYPOINT ["entrypoint.sh"]
CMD ["rails", "server", "-b", "0.0.0.0"]