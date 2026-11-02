require 'microsoft_kiota_abstractions'
require_relative '../api'
require_relative './account_session/account_session_request_builder'
require_relative './stripe'

module Salable
    module SDK
        module Api
            module Stripe
                ## 
                # Builds and executes requests for operations under #api#stripe
                class StripeRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                    ## 
                    # The accountSession property
                    def account_session()
                        return Salable::SDK::Api::Stripe::AccountSession::AccountSessionRequestBuilder.new(@path_parameters, @request_adapter)
                    end
                    ## 
                    ## Instantiates a new StripeRequestBuilder and sets the default values.
                    ## @param path_parameters Path parameters for the request
                    ## @param request_adapter The request adapter to use to execute the requests.
                    ## @return a void
                    ## 
                    def initialize(path_parameters, request_adapter)
                        super(path_parameters, request_adapter, "{+baseurl}/api/stripe")
                    end
                end
            end
        end
    end
end
