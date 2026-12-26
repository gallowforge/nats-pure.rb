# Prints the date Ruby sees and checks each test certificate against its CA with Ruby's OpenSSL at that date.
require "openssl"

puts "ruby #{RUBY_VERSION}, #{OpenSSL::OPENSSL_LIBRARY_VERSION}"
puts "ruby sees: #{Time.now.utc}"

dir = "spec/configs/certs"
{
  "nats-service.localhost/ca.pem" => %w[nats-service.localhost/server.pem nats-service.localhost/fakeserver.pem nats-service.localhost/client.pem],
  "ca.pem" => %w[server.pem client-cert.pem]
}.each do |ca, leaves|
  store = OpenSSL::X509::Store.new
  store.add_file(File.join(dir, ca))
  ca_cert = OpenSSL::X509::Certificate.new(File.read(File.join(dir, ca)))
  puts "#{ca}: not_after #{ca_cert.not_after.utc}"
  leaves.each do |leaf|
    cert = OpenSSL::X509::Certificate.new(File.read(File.join(dir, leaf)))
    ok = store.verify(cert)
    puts "  verify #{leaf}: #{ok ? "ok" : store.error_string} (not_after #{cert.not_after.utc})"
  end
end
