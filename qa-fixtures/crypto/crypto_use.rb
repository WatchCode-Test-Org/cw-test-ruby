require "openssl"
require "digest"
require "bcrypt"

def strong
  OpenSSL::Cipher.new("aes-256-gcm").encrypt # @cbom AES-256-GCM
end

def weak(data)
  OpenSSL::Cipher.new("des-ede3-cbc").encrypt # @cbom 3DES-CBC
  OpenSSL::Cipher.new("aes-128-ecb").encrypt # @cbom AES-128-ECB
  Digest::MD5.hexdigest(data) # @cbom MD5
  Digest::SHA1.hexdigest(data) # @cbom SHA-1
  OpenSSL::PKey::RSA.new(1024) # @cbom RSA-1024
end

def other(secret, data)
  OpenSSL::PKey::EC.generate("prime256v1") # @cbom EC-P-256
  OpenSSL::HMAC.hexdigest("SHA256", secret, data) # @cbom HMAC-SHA-256
  BCrypt::Password.create(secret) # @cbom bcrypt
end
