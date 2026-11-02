require 'microsoft_kiota_abstractions'
require_relative '../../../../models/error_response_body'
require_relative '../../../../models/get_subscription_invoices_schema'
require_relative '../../../api'
require_relative '../../subscriptions'
require_relative '../item'
require_relative './invoices'

module Salable
    module SDK
        module Api
            module Subscriptions
                module Item
                    module Invoices
                        ## 
                        # Builds and executes requests for operations under #api#subscriptions#{id}#invoices
                        class InvoicesRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                            ## 
                            ## Instantiates a new InvoicesRequestBuilder and sets the default values.
                            ## @param path_parameters Path parameters for the request
                            ## @param request_adapter The request adapter to use to execute the requests.
                            ## @return a void
                            ## 
                            def initialize(path_parameters, request_adapter)
                                super(path_parameters, request_adapter, "{+baseurl}/api/subscriptions/{id}/invoices?id={id}{&expand}")
                            end
                            ## 
                            ## Returns a list of invoices for the specified subscription, including an upcoming invoice preview if the subscription is active and not set to cancel at period end. Not available for Salable-only or perpetual subscriptions.
                            ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                            ## @return a Fiber of get_subscription_invoices_schema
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
                                return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::GetSubscriptionInvoicesSchema.create_from_discriminator_value(pn) }, error_mapping)
                            end
                            ## 
                            ## Returns a list of invoices for the specified subscription, including an upcoming invoice preview if the subscription is active and not set to cancel at period end. Not available for Salable-only or perpetual subscriptions.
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
                            ## @return a invoices_request_builder
                            ## 
                            def with_url(raw_url)
                                raise StandardError, 'raw_url cannot be null' if raw_url.nil?
                                return InvoicesRequestBuilder.new(raw_url, @request_adapter)
                            end

                            ## 
                            # Returns a list of invoices for the specified subscription, including an upcoming invoice preview if the subscription is active and not set to cancel at period end. Not available for Salable-only or perpetual subscriptions.
                            class InvoicesRequestBuilderGetQueryParameters
                                attr_accessor :expand
                                attr_accessor :id
                            end
                        end
                    end
                end
            end
        end
    end
end
