require 'microsoft_kiota_abstractions'
require_relative '../../../models/error_response_body'
require_relative '../../../models/get_token_balance_list_schema'
require_relative '../../api'
require_relative '../tokens'
require_relative './balance'

module Salable
    module SDK
        module Api
            module Tokens
                module Balance
                    ## 
                    # Builds and executes requests for operations under #api#tokens#balance
                    class BalanceRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                        ## 
                        ## Instantiates a new BalanceRequestBuilder and sets the default values.
                        ## @param path_parameters Path parameters for the request
                        ## @param request_adapter The request adapter to use to execute the requests.
                        ## @return a void
                        ## 
                        def initialize(path_parameters, request_adapter)
                            super(path_parameters, request_adapter, "{+baseurl}/api/tokens/balance?owner={owner}{&source*,token*}")
                        end
                        ## 
                        ## Get the token balance for a specific owner, optionally filtered by token slug or source.
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a Fiber of get_token_balance_list_schema
                        ## 
                        def get(request_configuration=nil)
                            request_info = self.to_get_request_information(
                                request_configuration
                            )
                            error_mapping = Hash.new
                            error_mapping["400"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["401"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["403"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["404"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["405"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["429"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            error_mapping["500"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                            return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::GetTokenBalanceListSchema.create_from_discriminator_value(pn) }, error_mapping)
                        end
                        ## 
                        ## Get the token balance for a specific owner, optionally filtered by token slug or source.
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a request_information
                        ## 
                        def to_get_request_information(request_configuration=nil)
                            request_info = MicrosoftKiotaAbstractions::RequestInformation.new()
                            unless request_configuration.nil?
                                request_info.add_headers_from_raw_object(request_configuration.headers)
                                request_info.set_query_string_parameters_from_raw_object(request_configuration.query_parameters)
                                request_info.add_request_options(request_configuration.options)
                            end
                            request_info.url_template = @url_template
                            request_info.path_parameters = @path_parameters
                            request_info.http_method = :GET
                            request_info.headers.try_add('Accept', 'application/json')
                            return request_info
                        end
                        ## 
                        ## Returns a request builder with the provided arbitrary URL. Using this method means any other path or query parameters are ignored.
                        ## @param raw_url The raw URL to use for the request builder.
                        ## @return a balance_request_builder
                        ## 
                        def with_url(raw_url)
                            raise StandardError, 'raw_url cannot be null' if raw_url.nil?
                            return BalanceRequestBuilder.new(raw_url, @request_adapter)
                        end

                        ## 
                        # Get the token balance for a specific owner, optionally filtered by token slug or source.
                        class BalanceRequestBuilderGetQueryParameters
                            ## 
                            # Owner value to retrieve the active token balances for.
                            attr_accessor :owner
                            ## 
                            # Receipt item or Subscription plan line item ID to retrieve the token balance for.
                            attr_accessor :source
                            ## 
                            # Token slug to retrieve the balance for. If omitted all tokens will be returned for the specified owner.
                            attr_accessor :token
                        end
                    end
                end
            end
        end
    end
end
