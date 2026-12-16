require 'microsoft_kiota_abstractions'
require_relative '../../../models/error_response_body'
require_relative '../../../models/get_subscription_detail_schema'
require_relative '../../api'
require_relative '../subscriptions'
require_relative './auto_renew/auto_renew_request_builder'
require_relative './cancel/cancel_request_builder'
require_relative './invoices/invoices_request_builder'
require_relative './item'
require_relative './items/items_request_builder'
require_relative './portal/portal_request_builder'

module Salable
    module SDK
        module Api
            module Subscriptions
                module Item
                    ## 
                    # Builds and executes requests for operations under #api#subscriptions#{id}
                    class SubscriptionsItemRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                        ## 
                        # The autoRenew property
                        def auto_renew()
                            return Salable::SDK::Api::Subscriptions::Item::AutoRenew::AutoRenewRequestBuilder.new(@path_parameters, @request_adapter)
                        end
                        ## 
                        # The cancel property
                        def cancel()
                            return Salable::SDK::Api::Subscriptions::Item::Cancel::CancelRequestBuilder.new(@path_parameters, @request_adapter)
                        end
                        ## 
                        # The invoices property
                        def invoices()
                            return Salable::SDK::Api::Subscriptions::Item::Invoices::InvoicesRequestBuilder.new(@path_parameters, @request_adapter)
                        end
                        ## 
                        # The items property
                        def items()
                            return Salable::SDK::Api::Subscriptions::Item::Items::ItemsRequestBuilder.new(@path_parameters, @request_adapter)
                        end
                        ## 
                        # The portal property
                        def portal()
                            return Salable::SDK::Api::Subscriptions::Item::Portal::PortalRequestBuilder.new(@path_parameters, @request_adapter)
                        end
                        ## 
                        ## Instantiates a new SubscriptionsItemRequestBuilder and sets the default values.
                        ## @param path_parameters Path parameters for the request
                        ## @param request_adapter The request adapter to use to execute the requests.
                        ## @return a void
                        ## 
                        def initialize(path_parameters, request_adapter)
                            super(path_parameters, request_adapter, "{+baseurl}/api/subscriptions/{id}{?expand}")
                        end
                        ## 
                        ## Permanently deletes a subscription. This endpoint is only available in test mode. For recurring subscriptions that are not already canceled, this will first cancel the subscription on Stripe before deleting it.
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a Fiber of void
                        ## 
                        def delete(request_configuration=nil)
                            request_info = self.to_delete_request_information(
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
                            return @request_adapter.send_no_response_content_async(request_info, error_mapping)
                        end
                        ## 
                        ## Retrieves the details of a subscription.
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a Fiber of get_subscription_detail_schema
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
                            return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::GetSubscriptionDetailSchema.create_from_discriminator_value(pn) }, error_mapping)
                        end
                        ## 
                        ## Permanently deletes a subscription. This endpoint is only available in test mode. For recurring subscriptions that are not already canceled, this will first cancel the subscription on Stripe before deleting it.
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a request_information
                        ## 
                        def to_delete_request_information(request_configuration=nil)
                            request_info = MicrosoftKiotaAbstractions::RequestInformation.new()
                            unless request_configuration.nil?
                                request_info.add_headers_from_raw_object(request_configuration.headers)
                                request_info.add_request_options(request_configuration.options)
                            end
                            request_info.url_template = @url_template
                            request_info.path_parameters = @path_parameters
                            request_info.http_method = :DELETE
                            request_info.headers.try_add('Accept', 'application/json')
                            return request_info
                        end
                        ## 
                        ## Retrieves the details of a subscription.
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
                        ## @return a subscriptions_item_request_builder
                        ## 
                        def with_url(raw_url)
                            raise StandardError, 'raw_url cannot be null' if raw_url.nil?
                            return SubscriptionsItemRequestBuilder.new(raw_url, @request_adapter)
                        end

                        ## 
                        # Retrieves the details of a subscription.
                        class SubscriptionsItemRequestBuilderGetQueryParameters
                            ## 
                            # Expand related resources inline. Accepts a comma-separated list. Supported values: `owner`, `subscriptionPlans`.
                            attr_accessor :expand
                        end
                    end
                end
            end
        end
    end
end
