require 'microsoft_kiota_abstractions'
require_relative '../../../models/error_response_body'
require_relative '../../../models/get_subscription_plan_line_item_schema'
require_relative '../../../models/update_subscription_plan_line_item_schema'
require_relative '../../api'
require_relative '../subscription_plan_line_items'
require_relative './item'
require_relative './sync/sync_request_builder'

module Salable
    module SDK
        module Api
            module SubscriptionPlanLineItems
                module Item
                    ## 
                    # Builds and executes requests for operations under #api#subscription-plan-line-items#{id}
                    class SubscriptionPlanLineItemsItemRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                        ## 
                        # The sync property
                        def sync()
                            return Salable::SDK::Api::SubscriptionPlanLineItems::Item::Sync::SyncRequestBuilder.new(@path_parameters, @request_adapter)
                        end
                        ## 
                        ## Instantiates a new SubscriptionPlanLineItemsItemRequestBuilder and sets the default values.
                        ## @param path_parameters Path parameters for the request
                        ## @param request_adapter The request adapter to use to execute the requests.
                        ## @return a void
                        ## 
                        def initialize(path_parameters, request_adapter)
                            super(path_parameters, request_adapter, "{+baseurl}/api/subscription-plan-line-items/{id}{?expand}")
                        end
                        ## 
                        ## Retrieves the details of a subscription plan line item.
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a Fiber of get_subscription_plan_line_item_schema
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
                            return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::GetSubscriptionPlanLineItemSchema.create_from_discriminator_value(pn) }, error_mapping)
                        end
                        ## 
                        ## Updates the quantity of a subscription plan line item. The new quantity must be within the line item's configured minimum and maximum bounds, and cannot be lower than the current number of grantees on the attached group. For Stripe subscriptions, a proration behaviour must be specified.
                        ## @param body The request body
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a Fiber of void
                        ## 
                        def put(body, request_configuration=nil)
                            raise StandardError, 'body cannot be null' if body.nil?
                            request_info = self.to_put_request_information(
                                body, request_configuration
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
                        ## Retrieves the details of a subscription plan line item.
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
                        ## Updates the quantity of a subscription plan line item. The new quantity must be within the line item's configured minimum and maximum bounds, and cannot be lower than the current number of grantees on the attached group. For Stripe subscriptions, a proration behaviour must be specified.
                        ## @param body The request body
                        ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                        ## @return a request_information
                        ## 
                        def to_put_request_information(body, request_configuration=nil)
                            raise StandardError, 'body cannot be null' if body.nil?
                            request_info = MicrosoftKiotaAbstractions::RequestInformation.new()
                            unless request_configuration.nil?
                                request_info.add_headers_from_raw_object(request_configuration.headers)
                                request_info.add_request_options(request_configuration.options)
                            end
                            request_info.set_content_from_parsable(@request_adapter, 'application/json', body)
                            request_info.url_template = @url_template
                            request_info.path_parameters = @path_parameters
                            request_info.http_method = :PUT
                            request_info.headers.try_add('Accept', 'application/json')
                            return request_info
                        end
                        ## 
                        ## Returns a request builder with the provided arbitrary URL. Using this method means any other path or query parameters are ignored.
                        ## @param raw_url The raw URL to use for the request builder.
                        ## @return a subscription_plan_line_items_item_request_builder
                        ## 
                        def with_url(raw_url)
                            raise StandardError, 'raw_url cannot be null' if raw_url.nil?
                            return SubscriptionPlanLineItemsItemRequestBuilder.new(raw_url, @request_adapter)
                        end

                        ## 
                        # Retrieves the details of a subscription plan line item.
                        class SubscriptionPlanLineItemsItemRequestBuilderGetQueryParameters
                            ## 
                            # Expand related resources inline. Accepts a comma-separated list. Supported values: `lineItem`, `subscriptionPlan`.
                            attr_accessor :expand
                        end
                    end
                end
            end
        end
    end
end
