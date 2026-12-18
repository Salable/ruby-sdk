require 'microsoft_kiota_abstractions'
require_relative '../../models/create_salable_only_subscription_request_schema'
require_relative '../../models/create_salable_only_subscription_response_schema'
require_relative '../../models/error_response_body'
require_relative '../../models/get_subscription_list_schema'
require_relative '../api'
require_relative './batch/batch_request_builder'
require_relative './item/subscriptions_item_request_builder'
require_relative './subscriptions'

module Salable
    module SDK
        module Api
            module Subscriptions
                ## 
                # Builds and executes requests for operations under #api#subscriptions
                class SubscriptionsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                    ## 
                    # The batch property
                    def batch()
                        return Salable::SDK::Api::Subscriptions::Batch::BatchRequestBuilder.new(@path_parameters, @request_adapter)
                    end
                    ## 
                    ## Gets an item from the Salable::SDK.api.subscriptions.item collection
                    ## @param id Resource ID
                    ## @return a subscriptions_item_request_builder
                    ## 
                    def by_id(id)
                        raise StandardError, 'id cannot be null' if id.nil?
                        url_tpl_params = @path_parameters.clone
                        url_tpl_params["id"] = id
                        return Salable::SDK::Api::Subscriptions::Item::SubscriptionsItemRequestBuilder.new(url_tpl_params, @request_adapter)
                    end
                    ## 
                    ## Instantiates a new SubscriptionsRequestBuilder and sets the default values.
                    ## @param path_parameters Path parameters for the request
                    ## @param request_adapter The request adapter to use to execute the requests.
                    ## @return a void
                    ## 
                    def initialize(path_parameters, request_adapter)
                        super(path_parameters, request_adapter, "{+baseurl}/api/subscriptions{?after*,before*,expand,id*,limit*,owner*,plans,price*,priceId*,products,search*,sort*,status*,stripePrice*,stripePriceId*}")
                    end
                    ## 
                    ## Returns a list of your subscriptions. By default, subscriptions are sorted by creation date in descending order.
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a Fiber of get_subscription_list_schema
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
                        return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::GetSubscriptionListSchema.create_from_discriminator_value(pn) }, error_mapping)
                    end
                    ## 
                    ## Creates a Salable Only Subscription
                    ## @param body The request body
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a Fiber of create_salable_only_subscription_response_schema
                    ## 
                    def post(body, request_configuration=nil)
                        raise StandardError, 'body cannot be null' if body.nil?
                        request_info = self.to_post_request_information(
                            body, request_configuration
                        )
                        error_mapping = Hash.new
                        error_mapping["400"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["401"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["403"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["404"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["405"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["409"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["429"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["500"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::CreateSalableOnlySubscriptionResponseSchema.create_from_discriminator_value(pn) }, error_mapping)
                    end
                    ## 
                    ## Returns a list of your subscriptions. By default, subscriptions are sorted by creation date in descending order.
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
                    ## Creates a Salable Only Subscription
                    ## @param body The request body
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a request_information
                    ## 
                    def to_post_request_information(body, request_configuration=nil)
                        raise StandardError, 'body cannot be null' if body.nil?
                        request_info = MicrosoftKiotaAbstractions::RequestInformation.new()
                        unless request_configuration.nil?
                            request_info.add_headers_from_raw_object(request_configuration.headers)
                            request_info.add_request_options(request_configuration.options)
                        end
                        request_info.set_content_from_parsable(@request_adapter, 'application/json', body)
                        request_info.url_template = @url_template
                        request_info.path_parameters = @path_parameters
                        request_info.http_method = :POST
                        request_info.headers.try_add('Accept', 'application/json')
                        return request_info
                    end
                    ## 
                    ## Returns a request builder with the provided arbitrary URL. Using this method means any other path or query parameters are ignored.
                    ## @param raw_url The raw URL to use for the request builder.
                    ## @return a subscriptions_request_builder
                    ## 
                    def with_url(raw_url)
                        raise StandardError, 'raw_url cannot be null' if raw_url.nil?
                        return SubscriptionsRequestBuilder.new(raw_url, @request_adapter)
                    end

                    ## 
                    # Returns a list of your subscriptions. By default, subscriptions are sorted by creation date in descending order.
                    class SubscriptionsRequestBuilderGetQueryParameters
                        ## 
                        # Return records after this cursor for forward pagination. Use the `nextCursor` from a previous response.
                        attr_accessor :after
                        ## 
                        # Return records before this cursor for backwards pagination. Use the `previousCursor` from a previous response.
                        attr_accessor :before
                        ## 
                        # Expand related resources inline. Accepts a comma-separated list. Supported values: `owner`, `subscriptionPlans`.
                        attr_accessor :expand
                        ## 
                        # Returns only the subscription with this exact ID.
                        attr_accessor :id
                        ## 
                        # The number of records returned in a response. Value between 1 and 100. Defaults to 25.
                        attr_accessor :limit
                        ## 
                        # Returns only subscriptions belonging to this owner ID or value.
                        attr_accessor :owner
                        ## 
                        # Accepts a comma-separated list of plan IDs. Returns subscriptions that include any of the specified plan IDs.
                        attr_accessor :plans
                        ## 
                        # Returns subscriptions that include a subscription plan line item linked to this price ID.
                        attr_accessor :price
                        ## 
                        # Deprecated: use `price` instead.
                        attr_accessor :price_id
                        ## 
                        # Accepts a comma-separated list of product IDs. Returns subscriptions that include a plan belonging to any of the specified product IDs.
                        attr_accessor :products
                        ## 
                        # Search across subscription IDs, Stripe subscription IDs, owner values, plan IDs, plan names, product IDs, product names, price IDs, and Stripe price IDs.
                        attr_accessor :search
                        ## 
                        # Sort results by a field and direction. Supported values: id:asc, id:desc, stripeSubscriptionId:asc, stripeSubscriptionId:desc, owner:asc, owner:desc, status:asc, status:desc, cancelAtPeriodEnd:asc, cancelAtPeriodEnd:desc, createdAt:asc, createdAt:desc, updatedAt:asc, updatedAt:desc.
                        attr_accessor :sort
                        ## 
                        # Accepts a comma-separated list of statuses (eg `active,canceled`).
                        attr_accessor :status
                        ## 
                        # Returns subscriptions that include a subscription plan line item with this Stripe price ID.
                        attr_accessor :stripe_price
                        ## 
                        # Deprecated: use `stripePrice` instead.
                        attr_accessor :stripe_price_id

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
                            when "stripe_price"
                                return "stripePrice"
                            when "stripe_price_id"
                                return "stripePriceId"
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
