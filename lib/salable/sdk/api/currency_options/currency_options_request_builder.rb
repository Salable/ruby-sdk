require 'microsoft_kiota_abstractions'
require_relative '../../models/error_response_body'
require_relative '../../models/get_currency_options_list_schema'
require_relative '../api'
require_relative './currency_options'
require_relative './item/currency_options_item_request_builder'

module Salable
    module SDK
        module Api
            module CurrencyOptions
                ## 
                # Builds and executes requests for operations under #api#currency-options
                class CurrencyOptionsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                    ## 
                    ## Gets an item from the Salable::SDK.api.currencyOptions.item collection
                    ## @param id Resource ID
                    ## @return a currency_options_item_request_builder
                    ## 
                    def by_id(id)
                        raise StandardError, 'id cannot be null' if id.nil?
                        url_tpl_params = @path_parameters.clone
                        url_tpl_params["id"] = id
                        return Salable::SDK::Api::CurrencyOptions::Item::CurrencyOptionsItemRequestBuilder.new(url_tpl_params, @request_adapter)
                    end
                    ## 
                    ## Instantiates a new CurrencyOptionsRequestBuilder and sets the default values.
                    ## @param path_parameters Path parameters for the request
                    ## @param request_adapter The request adapter to use to execute the requests.
                    ## @return a void
                    ## 
                    def initialize(path_parameters, request_adapter)
                        super(path_parameters, request_adapter, "{+baseurl}/api/currency-options{?after*,before*,expand,limit*,price*,priceId*}")
                    end
                    ## 
                    ## List Currency Options
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a Fiber of get_currency_options_list_schema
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
                        return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::GetCurrencyOptionsListSchema.create_from_discriminator_value(pn) }, error_mapping)
                    end
                    ## 
                    ## List Currency Options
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
                    ## @return a currency_options_request_builder
                    ## 
                    def with_url(raw_url)
                        raise StandardError, 'raw_url cannot be null' if raw_url.nil?
                        return CurrencyOptionsRequestBuilder.new(raw_url, @request_adapter)
                    end

                    ## 
                    # List Currency Options
                    class CurrencyOptionsRequestBuilderGetQueryParameters
                        attr_accessor :after
                        attr_accessor :before
                        attr_accessor :expand
                        ## 
                        # The number of records returned in a response. Value between 1 and 100. Defaults to 25.
                        attr_accessor :limit
                        ## 
                        # Returns only currency options linked to this price ID.
                        attr_accessor :price
                        ## 
                        # Deprecated: use `price` instead.
                        attr_accessor :price_id

                        ## 
                        ## Maps the query parameters names to their encoded names for the URI template parsing.
                        ## @param original_name The original query parameter name in the class.
                        ## @return a string
                        ## 
                        def get_query_parameter(original_name)
                            raise StandardError, 'original_name cannot be null' if original_name.nil?
                            case original_name
                            when "price_id"
                                return "priceId"
                            else
                                return original_name
                            end
                        end
                    end
                end
            end
        end
    end
end
