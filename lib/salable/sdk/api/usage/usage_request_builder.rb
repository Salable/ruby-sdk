require 'microsoft_kiota_abstractions'
require_relative '../api'
require_relative './record/record_request_builder'
require_relative './usage'

module Salable
    module SDK
        module Api
            module Usage
                ## 
                # Builds and executes requests for operations under #api#usage
                class UsageRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                    ## 
                    # The record property
                    def record()
                        return Salable::SDK::Api::Usage::Record::RecordRequestBuilder.new(@path_parameters, @request_adapter)
                    end
                    ## 
                    ## Instantiates a new UsageRequestBuilder and sets the default values.
                    ## @param path_parameters Path parameters for the request
                    ## @param request_adapter The request adapter to use to execute the requests.
                    ## @return a void
                    ## 
                    def initialize(path_parameters, request_adapter)
                        super(path_parameters, request_adapter, "{+baseurl}/api/usage")
                    end
                end
            end
        end
    end
end
