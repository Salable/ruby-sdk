require 'microsoft_kiota_abstractions'
require_relative '../api'
require_relative './ai'
require_relative './conversations/conversations_request_builder'
require_relative './messages/messages_request_builder'

module Salable
    module SDK
        module Api
            module Ai
                ## 
                # Builds and executes requests for operations under #api#ai
                class AiRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                    ## 
                    # The conversations property
                    def conversations()
                        return Salable::SDK::Api::Ai::Conversations::ConversationsRequestBuilder.new(@path_parameters, @request_adapter)
                    end
                    ## 
                    # The messages property
                    def messages()
                        return Salable::SDK::Api::Ai::Messages::MessagesRequestBuilder.new(@path_parameters, @request_adapter)
                    end
                    ## 
                    ## Instantiates a new AiRequestBuilder and sets the default values.
                    ## @param path_parameters Path parameters for the request
                    ## @param request_adapter The request adapter to use to execute the requests.
                    ## @return a void
                    ## 
                    def initialize(path_parameters, request_adapter)
                        super(path_parameters, request_adapter, "{+baseurl}/api/ai")
                    end
                end
            end
        end
    end
end
