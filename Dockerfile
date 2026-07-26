FROM ruby:3.2.2
RUN apt-get update && apt-get install -y \
   build-essential \
   libpq-dev \
   nodejs \
   postgresql-client \
   yarn

WORKDIR /product-register
COPY Gemfile Gemfile.lock /product-register
RUN bundle install


COPY . /product-register
# コメント
CMD ["sh", "-c", "bundle exec rails db:migrate && bundle exec puma -C config/puma.rb"]