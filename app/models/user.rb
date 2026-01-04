class User < ApplicationRecord
    # bcrypted passwored
    has_secure_password

    # validation
    # presence mean prevent null or empty string
    validates :username, presence: true, uniqueness: true
    validates :email, presence: true, uniqueness: true
end
