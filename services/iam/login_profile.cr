private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the user name and password create date for a user.
  #
  # This data type is used as a response element in the
  # [CreateLoginProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateLoginProfile.html)
  # and
  # [GetLoginProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetLoginProfile.html)
  # operations.
  class LoginProfile
    # The name of the user, which can be used for signing in to the Amazon Web Services Management
    # Console.
    property user_name : String

    # The date when the password for the user was created.
    property create_date : Time

    # Specifies whether the user is required to set a new password on next sign-in.
    property password_reset_required : Bool | Nil

    # The maximum duration (in seconds) of an Amazon Web Services Sign-In session that uses this login
    # profile (the user name and password).
    #
    # This setting applies only to sessions created through OAuth-based flows
    # (`signin:CreateOAuth2Token`). It does not affect Amazon Web Services Management Console browser
    # sessions or traditional STS sessions.
    #
    # If no value is configured, the existing sign-in session behavior applies.
    property max_signin_session_duration : Int32 | Nil

    def initialize(
      @user_name : String,
      @create_date : Time,
      @password_reset_required : Bool | Nil = nil,
      @max_signin_session_duration : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}UserName", @user_name}

      params << {"#{prefix}CreateDate", Core::QueryValue.time(@create_date)}

      if value = @password_reset_required
        params << {"#{prefix}PasswordResetRequired", Core::QueryValue.bool(value)}
      end

      if value = @max_signin_session_duration
        params << {"#{prefix}MaxSigninSessionDuration", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        user_name: Core::XMLValue.string(node.xpath_node("*[local-name()='UserName']")).not_nil!,
        create_date: Core::XMLValue.time(node.xpath_node("*[local-name()='CreateDate']")).not_nil!,
        password_reset_required: Core::XMLValue.bool(node.xpath_node("*[local-name()='PasswordResetRequired']")),
        max_signin_session_duration: Core::XMLValue.i32(node.xpath_node("*[local-name()='MaxSigninSessionDuration']")),
      )
    end

    def validate! : Nil
      if value = @user_name
        raise Core::ValidationError.new("UserName length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("UserName length must be <= 64") if value.size > 64
        raise Core::ValidationError.new("UserName does not match the required pattern") unless value.matches?(Regex.new("^[\\w+=,.@-]+$"))
      end

      if value = @max_signin_session_duration
        raise Core::ValidationError.new("MaxSigninSessionDuration value must be >= 3600") if value < 3600
        raise Core::ValidationError.new("MaxSigninSessionDuration value must be <= 7776000") if value > 7776000
      end
    end

    def_equals_and_hash(@user_name, @create_date, @password_reset_required, @max_signin_session_duration)
  end
end
