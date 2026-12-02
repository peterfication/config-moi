{ pkgs, pkgsUnstable }:
{
  PKG_CONFIG_PATH = "${pkgs.icu.dev}/lib/pkgconfig:${pkgs.openssl.dev}/lib/pkgconfig";
  CFLAGS = "-I${pkgs.icu.dev}/include -I${pkgs.openssl.dev}/include";
  LDFLAGS = "-L${pkgs.icu.dev}/lib -L${pkgs.openssl.dev}/lib";

  PG16_BIN = "${pkgs.postgresql_16}/bin";
  PG17_BIN = "${pkgs.postgresql_17}/bin";
  PG18_BIN = "${pkgs.postgresql_18}/bin";
  PG19_BIN = "${pkgsUnstable.postgresql_19}/bin";

  # Use it with bundler like this:
  #
  #   BUNDLE_BUILD__PG=$RUBY_PG16_FLAGS  bundle install
  #
  RUBY_PG16_FLAGS = "--with-pg-include=${pkgs.postgresql_16.dev}/include --with-pg-lib=${pkgs.postgresql_16.lib}/lib";
  RUBY_PG17_FLAGS = "--with-pg-include=${pkgs.postgresql_17.dev}/include --with-pg-lib=${pkgs.postgresql_17.lib}/lib";
  RUBY_PG18_FLAGS = "--with-pg-include=${pkgs.postgresql_18.dev}/include --with-pg-lib=${pkgs.postgresql_18.lib}/lib";
  RUBY_PG19_FLAGS = "--with-pg-include=${pkgsUnstable.postgresql_19.dev}/include --with-pg-lib=${pkgsUnstable.postgresql_19.lib}/lib";
}
