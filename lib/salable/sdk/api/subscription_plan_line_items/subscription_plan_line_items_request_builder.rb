require 'microsoft_kiota_abstractions'
require_relative '../api'
require_relative './item/subscription_plan_line_items_item_request_builder'
require_relative './subscription_plan_line_items'

module Salable
    module SDK
        module Api
            module SubscriptionPlanLineItems
                ## 
                # Builds and executes requests for operations under #api#subscription-plan-line-items
                class SubscriptionPlanLineItemsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                    ## 
                    ## Gets an item from the Salable::SDK.api.subscriptionPlanLineItems.item collection
                    ## @param id Resource ID
                    ## @return a subscription_plan_line_items_item_request_builder
                    ## 
                    def by_id(id)
                        raise StandardError, 'id cannot be null' if id.nil?
                        url_tpl_params = @path_parameters.clone
                        url_tpl_params["id"] = id
                        return Salable::SDK::Api::SubscriptionPlanLineItems::Item::SubscriptionPlanLineItemsItemRequestBuilder.new(url_tpl_params, @request_adapter)
                    end
                    ## 
                    ## Instantiates a new SubscriptionPlanLineItemsRequestBuilder and sets the default values.
                    ## @param path_parameters Path parameters for the request
                    ## @param request_adapter The request adapter to use to execute the requests.
                    ## @return a void
                    ## 
                    def initialize(path_parameters, request_adapter)
                        super(path_parameters, request_adapter, "{+baseurl}/api/subscription-plan-line-items")
                    end
                end
            end
        end
    end
end
