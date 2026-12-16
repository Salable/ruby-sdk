require 'microsoft_kiota_abstractions'
require_relative './ai/ai_request_builder'
require_relative './api'
require_relative './api_keys/api_keys_request_builder'
require_relative './cart_items/cart_items_request_builder'
require_relative './carts/carts_request_builder'
require_relative './checkout/checkout_request_builder'
require_relative './currency_options/currency_options_request_builder'
require_relative './destinations/destinations_request_builder'
require_relative './entitlements/entitlements_request_builder'
require_relative './event_attempts/event_attempts_request_builder'
require_relative './events/events_request_builder'
require_relative './event_types/event_types_request_builder'
require_relative './grantees/grantees_request_builder'
require_relative './groups/groups_request_builder'
require_relative './line_items/line_items_request_builder'
require_relative './memberships/memberships_request_builder'
require_relative './meters/meters_request_builder'
require_relative './owners/owners_request_builder'
require_relative './payment_integrations/payment_integrations_request_builder'
require_relative './plans/plans_request_builder'
require_relative './prices/prices_request_builder'
require_relative './products/products_request_builder'
require_relative './receipt_items/receipt_items_request_builder'
require_relative './receipts/receipts_request_builder'
require_relative './signing_keys/signing_keys_request_builder'
require_relative './stripe/stripe_request_builder'
require_relative './subscription_plan_line_items/subscription_plan_line_items_request_builder'
require_relative './subscription_plans/subscription_plans_request_builder'
require_relative './subscriptions/subscriptions_request_builder'
require_relative './tiers/tiers_request_builder'
require_relative './tier_tags/tier_tags_request_builder'
require_relative './tokens/tokens_request_builder'
require_relative './usage/usage_request_builder'
require_relative './usage_records/usage_records_request_builder'
require_relative './webhooks/webhooks_request_builder'

module Salable
    module SDK
        module Api
            ## 
            # Builds and executes requests for operations under #api
            class ApiRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                ## 
                # The ai property
                def ai()
                    return Salable::SDK::Api::Ai::AiRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The apiKeys property
                def api_keys()
                    return Salable::SDK::Api::ApiKeys::ApiKeysRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The cartItems property
                def cart_items()
                    return Salable::SDK::Api::CartItems::CartItemsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The carts property
                def carts()
                    return Salable::SDK::Api::Carts::CartsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The checkout property
                def checkout()
                    return Salable::SDK::Api::Checkout::CheckoutRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The currencyOptions property
                def currency_options()
                    return Salable::SDK::Api::CurrencyOptions::CurrencyOptionsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The destinations property
                def destinations()
                    return Salable::SDK::Api::Destinations::DestinationsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The entitlements property
                def entitlements()
                    return Salable::SDK::Api::Entitlements::EntitlementsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The eventAttempts property
                def event_attempts()
                    return Salable::SDK::Api::EventAttempts::EventAttemptsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The events property
                def events()
                    return Salable::SDK::Api::Events::EventsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The eventTypes property
                def event_types()
                    return Salable::SDK::Api::EventTypes::EventTypesRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The grantees property
                def grantees()
                    return Salable::SDK::Api::Grantees::GranteesRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The groups property
                def groups()
                    return Salable::SDK::Api::Groups::GroupsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The lineItems property
                def line_items()
                    return Salable::SDK::Api::LineItems::LineItemsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The memberships property
                def memberships()
                    return Salable::SDK::Api::Memberships::MembershipsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The meters property
                def meters()
                    return Salable::SDK::Api::Meters::MetersRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The owners property
                def owners()
                    return Salable::SDK::Api::Owners::OwnersRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The paymentIntegrations property
                def payment_integrations()
                    return Salable::SDK::Api::PaymentIntegrations::PaymentIntegrationsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The plans property
                def plans()
                    return Salable::SDK::Api::Plans::PlansRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The prices property
                def prices()
                    return Salable::SDK::Api::Prices::PricesRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The products property
                def products()
                    return Salable::SDK::Api::Products::ProductsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The receiptItems property
                def receipt_items()
                    return Salable::SDK::Api::ReceiptItems::ReceiptItemsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The receipts property
                def receipts()
                    return Salable::SDK::Api::Receipts::ReceiptsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The signingKeys property
                def signing_keys()
                    return Salable::SDK::Api::SigningKeys::SigningKeysRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The stripe property
                def stripe()
                    return Salable::SDK::Api::Stripe::StripeRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The subscriptionPlanLineItems property
                def subscription_plan_line_items()
                    return Salable::SDK::Api::SubscriptionPlanLineItems::SubscriptionPlanLineItemsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The subscriptionPlans property
                def subscription_plans()
                    return Salable::SDK::Api::SubscriptionPlans::SubscriptionPlansRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The subscriptions property
                def subscriptions()
                    return Salable::SDK::Api::Subscriptions::SubscriptionsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The tiers property
                def tiers()
                    return Salable::SDK::Api::Tiers::TiersRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The tierTags property
                def tier_tags()
                    return Salable::SDK::Api::TierTags::TierTagsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The tokens property
                def tokens()
                    return Salable::SDK::Api::Tokens::TokensRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The usage property
                def usage()
                    return Salable::SDK::Api::Usage::UsageRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The usageRecords property
                def usage_records()
                    return Salable::SDK::Api::UsageRecords::UsageRecordsRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                # The webhooks property
                def webhooks()
                    return Salable::SDK::Api::Webhooks::WebhooksRequestBuilder.new(@path_parameters, @request_adapter)
                end
                ## 
                ## Instantiates a new ApiRequestBuilder and sets the default values.
                ## @param path_parameters Path parameters for the request
                ## @param request_adapter The request adapter to use to execute the requests.
                ## @return a void
                ## 
                def initialize(path_parameters, request_adapter)
                    super(path_parameters, request_adapter, "{+baseurl}/api")
                end
            end
        end
    end
end
