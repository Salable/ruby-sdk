require 'microsoft_kiota_abstractions'
require_relative '../../api'
require_relative '../payment_integrations'
require_relative './item'
require_relative './onboarding/onboarding_request_builder'

module Salable
    module SDK
        module Api
            module PaymentIntegrations
                module Item
                    ## 
                    # Builds and executes requests for operations under #api#payment-integrations#{id}
                    class PaymentIntegrationsItemRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                        ## 
                        # The onboarding property
                        def onboarding()
                            return Salable::SDK::Api::PaymentIntegrations::Item::Onboarding::OnboardingRequestBuilder.new(@path_parameters, @request_adapter)
                        end
                        ## 
                        ## Instantiates a new PaymentIntegrationsItemRequestBuilder and sets the default values.
                        ## @param path_parameters Path parameters for the request
                        ## @param request_adapter The request adapter to use to execute the requests.
                        ## @return a void
                        ## 
                        def initialize(path_parameters, request_adapter)
                            super(path_parameters, request_adapter, "{+baseurl}/api/payment-integrations/{id}")
                        end
                    end
                end
            end
        end
    end
end
