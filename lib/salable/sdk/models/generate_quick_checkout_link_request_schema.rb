require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GenerateQuickCheckoutLinkRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Whether to allow customers to enter promotional codes during checkout. Defaults to product setting if not specified.
                @allow_promo_codes
                ## 
                # Whether to enable automatic tax calculation based on customer location. Defaults to product setting if not specified.
                @automatic_tax
                ## 
                # The URL to redirect the customer to if they cancel the checkout. If not provided, falls back to the product default setting, then the Salable-hosted cancel page.
                @cancel_url
                ## 
                # Controls how saved payment methods are handled. Options: "always" (always save), "choice" (customer chooses), "none" (never save). Defaults to product setting if not specified.
                @card_prefill_preference
                ## 
                # Whether to collect the customer billing address during checkout. Defaults to product setting if not specified.
                @collect_billing_address
                ## 
                # Whether to collect the customer shipping address during checkout. Defaults to product setting if not specified.
                @collect_shipping_address
                ## 
                # The case-insensitive three-letter ISO 4217 currency code (e.g., USD, GBP, EUR). Input is normalized to canonical uppercase. If not provided the checkout will use geolocation. For geolocation to work all line item prices on the plan must have the same default currency.
                @currency
                ## 
                # A single Stripe coupon or promotion code to apply to the checkout session.
                @discounts
                ## 
                # The email address of the customer. If the owner already exists in the system and does not have a Stripe email it will be used to either create or update the Stripe customer record.
                @email
                ## 
                # The unique identifier for the grantee who will receive access. Can be an individual grantee ID or a group ID (starting with grp_). If not provided, a new group will be created for the owner.
                @grantee
                ## 
                # The billing interval for recurring charges (e.g., month, year). Required for subscription mode. Set to null for one-time payments.
                @interval
                ## 
                # The number of intervals between billings. For example, intervalCount of 3 with interval of month represents billing every 3 months.
                @interval_count
                ## 
                # Optionally set config for each line item by using the line item slug as the key in the object.
                @metadata
                ## 
                # The unique identifier for the owner who will purchase the subscription
                @owner
                ## 
                # Whether a card is required at checkout. Applies only when trial days are set on the plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless but cannot be used if any one-off line items are included on the plan. Defaults to the plan's product settings trial card behaviour.
                @payment_method_collection
                ## 
                # The unique identifier of the plan to checkout
                @plan_id
                ## 
                # The URL to redirect the customer to after successful payment. If not provided, falls back to the product default setting, then the Salable-hosted success page.
                @success_url
                ## 
                # The number of days for the trial period on subscription. If not provided, falls back to the plan default trial period.
                @trial_period_days
                ## 
                ## Gets the allowPromoCodes property value. Whether to allow customers to enter promotional codes during checkout. Defaults to product setting if not specified.
                ## @return a boolean
                ## 
                def allow_promo_codes
                    return @allow_promo_codes
                end
                ## 
                ## Sets the allowPromoCodes property value. Whether to allow customers to enter promotional codes during checkout. Defaults to product setting if not specified.
                ## @param value Value to set for the allowPromoCodes property.
                ## @return a void
                ## 
                def allow_promo_codes=(value)
                    @allow_promo_codes = value
                end
                ## 
                ## Gets the automaticTax property value. Whether to enable automatic tax calculation based on customer location. Defaults to product setting if not specified.
                ## @return a boolean
                ## 
                def automatic_tax
                    return @automatic_tax
                end
                ## 
                ## Sets the automaticTax property value. Whether to enable automatic tax calculation based on customer location. Defaults to product setting if not specified.
                ## @param value Value to set for the automaticTax property.
                ## @return a void
                ## 
                def automatic_tax=(value)
                    @automatic_tax = value
                end
                ## 
                ## Gets the cancelUrl property value. The URL to redirect the customer to if they cancel the checkout. If not provided, falls back to the product default setting, then the Salable-hosted cancel page.
                ## @return a string
                ## 
                def cancel_url
                    return @cancel_url
                end
                ## 
                ## Sets the cancelUrl property value. The URL to redirect the customer to if they cancel the checkout. If not provided, falls back to the product default setting, then the Salable-hosted cancel page.
                ## @param value Value to set for the cancelUrl property.
                ## @return a void
                ## 
                def cancel_url=(value)
                    @cancel_url = value
                end
                ## 
                ## Gets the cardPrefillPreference property value. Controls how saved payment methods are handled. Options: "always" (always save), "choice" (customer chooses), "none" (never save). Defaults to product setting if not specified.
                ## @return a generate_quick_checkout_link_request_schema_card_prefill_preference
                ## 
                def card_prefill_preference
                    return @card_prefill_preference
                end
                ## 
                ## Sets the cardPrefillPreference property value. Controls how saved payment methods are handled. Options: "always" (always save), "choice" (customer chooses), "none" (never save). Defaults to product setting if not specified.
                ## @param value Value to set for the cardPrefillPreference property.
                ## @return a void
                ## 
                def card_prefill_preference=(value)
                    @card_prefill_preference = value
                end
                ## 
                ## Gets the collectBillingAddress property value. Whether to collect the customer billing address during checkout. Defaults to product setting if not specified.
                ## @return a boolean
                ## 
                def collect_billing_address
                    return @collect_billing_address
                end
                ## 
                ## Sets the collectBillingAddress property value. Whether to collect the customer billing address during checkout. Defaults to product setting if not specified.
                ## @param value Value to set for the collectBillingAddress property.
                ## @return a void
                ## 
                def collect_billing_address=(value)
                    @collect_billing_address = value
                end
                ## 
                ## Gets the collectShippingAddress property value. Whether to collect the customer shipping address during checkout. Defaults to product setting if not specified.
                ## @return a boolean
                ## 
                def collect_shipping_address
                    return @collect_shipping_address
                end
                ## 
                ## Sets the collectShippingAddress property value. Whether to collect the customer shipping address during checkout. Defaults to product setting if not specified.
                ## @param value Value to set for the collectShippingAddress property.
                ## @return a void
                ## 
                def collect_shipping_address=(value)
                    @collect_shipping_address = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a generate_quick_checkout_link_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GenerateQuickCheckoutLinkRequestSchema.new
                end
                ## 
                ## Gets the currency property value. The case-insensitive three-letter ISO 4217 currency code (e.g., USD, GBP, EUR). Input is normalized to canonical uppercase. If not provided the checkout will use geolocation. For geolocation to work all line item prices on the plan must have the same default currency.
                ## @return a generate_quick_checkout_link_request_schema_currency
                ## 
                def currency
                    return @currency
                end
                ## 
                ## Sets the currency property value. The case-insensitive three-letter ISO 4217 currency code (e.g., USD, GBP, EUR). Input is normalized to canonical uppercase. If not provided the checkout will use geolocation. For geolocation to work all line item prices on the plan must have the same default currency.
                ## @param value Value to set for the currency property.
                ## @return a void
                ## 
                def currency=(value)
                    @currency = value
                end
                ## 
                ## Gets the discounts property value. A single Stripe coupon or promotion code to apply to the checkout session.
                ## @return a discounts
                ## 
                def discounts
                    return @discounts
                end
                ## 
                ## Sets the discounts property value. A single Stripe coupon or promotion code to apply to the checkout session.
                ## @param value Value to set for the discounts property.
                ## @return a void
                ## 
                def discounts=(value)
                    @discounts = value
                end
                ## 
                ## Gets the email property value. The email address of the customer. If the owner already exists in the system and does not have a Stripe email it will be used to either create or update the Stripe customer record.
                ## @return a string
                ## 
                def email
                    return @email
                end
                ## 
                ## Sets the email property value. The email address of the customer. If the owner already exists in the system and does not have a Stripe email it will be used to either create or update the Stripe customer record.
                ## @param value Value to set for the email property.
                ## @return a void
                ## 
                def email=(value)
                    @email = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "allowPromoCodes" => lambda {|n| @allow_promo_codes = n.get_boolean_value() },
                        "automaticTax" => lambda {|n| @automatic_tax = n.get_boolean_value() },
                        "cancelUrl" => lambda {|n| @cancel_url = n.get_string_value() },
                        "cardPrefillPreference" => lambda {|n| @card_prefill_preference = n.get_enum_value(Salable::SDK::Models::GenerateQuickCheckoutLinkRequestSchemaCardPrefillPreference) },
                        "collectBillingAddress" => lambda {|n| @collect_billing_address = n.get_boolean_value() },
                        "collectShippingAddress" => lambda {|n| @collect_shipping_address = n.get_boolean_value() },
                        "currency" => lambda {|n| @currency = n.get_enum_value(Salable::SDK::Models::GenerateQuickCheckoutLinkRequestSchemaCurrency) },
                        "discounts" => lambda {|n| @discounts = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::Discounts.create_from_discriminator_value(pn) }) },
                        "email" => lambda {|n| @email = n.get_string_value() },
                        "grantee" => lambda {|n| @grantee = n.get_string_value() },
                        "interval" => lambda {|n| @interval = n.get_object_value(lambda {|pn| Salable::SDK::Models::GenerateQuickCheckoutLinkRequestSchemaInterval.create_from_discriminator_value(pn) }) },
                        "intervalCount" => lambda {|n| @interval_count = n.get_float_value() },
                        "metadata" => lambda {|n| @metadata = n.get_object_value(lambda {|pn| Salable::SDK::Models::GenerateQuickCheckoutLinkRequestSchemaMe2.create_from_discriminator_value(pn) }) },
                        "owner" => lambda {|n| @owner = n.get_string_value() },
                        "paymentMethodCollection" => lambda {|n| @payment_method_collection = n.get_enum_value(Salable::SDK::Models::GenerateQuickCheckoutLinkRequestSchemaPaymentMethodCollection) },
                        "planId" => lambda {|n| @plan_id = n.get_string_value() },
                        "successUrl" => lambda {|n| @success_url = n.get_string_value() },
                        "trialPeriodDays" => lambda {|n| @trial_period_days = n.get_float_value() },
                    }
                end
                ## 
                ## Gets the grantee property value. The unique identifier for the grantee who will receive access. Can be an individual grantee ID or a group ID (starting with grp_). If not provided, a new group will be created for the owner.
                ## @return a string
                ## 
                def grantee
                    return @grantee
                end
                ## 
                ## Sets the grantee property value. The unique identifier for the grantee who will receive access. Can be an individual grantee ID or a group ID (starting with grp_). If not provided, a new group will be created for the owner.
                ## @param value Value to set for the grantee property.
                ## @return a void
                ## 
                def grantee=(value)
                    @grantee = value
                end
                ## 
                ## Gets the interval property value. The billing interval for recurring charges (e.g., month, year). Required for subscription mode. Set to null for one-time payments.
                ## @return a generate_quick_checkout_link_request_schema_interval
                ## 
                def interval
                    return @interval
                end
                ## 
                ## Sets the interval property value. The billing interval for recurring charges (e.g., month, year). Required for subscription mode. Set to null for one-time payments.
                ## @param value Value to set for the interval property.
                ## @return a void
                ## 
                def interval=(value)
                    @interval = value
                end
                ## 
                ## Gets the intervalCount property value. The number of intervals between billings. For example, intervalCount of 3 with interval of month represents billing every 3 months.
                ## @return a double
                ## 
                def interval_count
                    return @interval_count
                end
                ## 
                ## Sets the intervalCount property value. The number of intervals between billings. For example, intervalCount of 3 with interval of month represents billing every 3 months.
                ## @param value Value to set for the intervalCount property.
                ## @return a void
                ## 
                def interval_count=(value)
                    @interval_count = value
                end
                ## 
                ## Gets the metadata property value. Optionally set config for each line item by using the line item slug as the key in the object.
                ## @return a generate_quick_checkout_link_request_schema_me2
                ## 
                def metadata
                    return @metadata
                end
                ## 
                ## Sets the metadata property value. Optionally set config for each line item by using the line item slug as the key in the object.
                ## @param value Value to set for the metadata property.
                ## @return a void
                ## 
                def metadata=(value)
                    @metadata = value
                end
                ## 
                ## Gets the owner property value. The unique identifier for the owner who will purchase the subscription
                ## @return a string
                ## 
                def owner
                    return @owner
                end
                ## 
                ## Sets the owner property value. The unique identifier for the owner who will purchase the subscription
                ## @param value Value to set for the owner property.
                ## @return a void
                ## 
                def owner=(value)
                    @owner = value
                end
                ## 
                ## Gets the paymentMethodCollection property value. Whether a card is required at checkout. Applies only when trial days are set on the plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless but cannot be used if any one-off line items are included on the plan. Defaults to the plan's product settings trial card behaviour.
                ## @return a generate_quick_checkout_link_request_schema_payment_method_collection
                ## 
                def payment_method_collection
                    return @payment_method_collection
                end
                ## 
                ## Sets the paymentMethodCollection property value. Whether a card is required at checkout. Applies only when trial days are set on the plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless but cannot be used if any one-off line items are included on the plan. Defaults to the plan's product settings trial card behaviour.
                ## @param value Value to set for the paymentMethodCollection property.
                ## @return a void
                ## 
                def payment_method_collection=(value)
                    @payment_method_collection = value
                end
                ## 
                ## Gets the planId property value. The unique identifier of the plan to checkout
                ## @return a string
                ## 
                def plan_id
                    return @plan_id
                end
                ## 
                ## Sets the planId property value. The unique identifier of the plan to checkout
                ## @param value Value to set for the planId property.
                ## @return a void
                ## 
                def plan_id=(value)
                    @plan_id = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_boolean_value("allowPromoCodes", @allow_promo_codes)
                    writer.write_boolean_value("automaticTax", @automatic_tax)
                    writer.write_string_value("cancelUrl", @cancel_url)
                    writer.write_enum_value("cardPrefillPreference", @card_prefill_preference)
                    writer.write_boolean_value("collectBillingAddress", @collect_billing_address)
                    writer.write_boolean_value("collectShippingAddress", @collect_shipping_address)
                    writer.write_enum_value("currency", @currency)
                    writer.write_collection_of_object_values("discounts", @discounts)
                    writer.write_string_value("email", @email)
                    writer.write_string_value("grantee", @grantee)
                    writer.write_object_value("interval", @interval)
                    writer.write_float_value("intervalCount", @interval_count)
                    writer.write_object_value("metadata", @metadata)
                    writer.write_string_value("owner", @owner)
                    writer.write_enum_value("paymentMethodCollection", @payment_method_collection)
                    writer.write_string_value("planId", @plan_id)
                    writer.write_string_value("successUrl", @success_url)
                    writer.write_float_value("trialPeriodDays", @trial_period_days)
                end
                ## 
                ## Gets the successUrl property value. The URL to redirect the customer to after successful payment. If not provided, falls back to the product default setting, then the Salable-hosted success page.
                ## @return a string
                ## 
                def success_url
                    return @success_url
                end
                ## 
                ## Sets the successUrl property value. The URL to redirect the customer to after successful payment. If not provided, falls back to the product default setting, then the Salable-hosted success page.
                ## @param value Value to set for the successUrl property.
                ## @return a void
                ## 
                def success_url=(value)
                    @success_url = value
                end
                ## 
                ## Gets the trialPeriodDays property value. The number of days for the trial period on subscription. If not provided, falls back to the plan default trial period.
                ## @return a double
                ## 
                def trial_period_days
                    return @trial_period_days
                end
                ## 
                ## Sets the trialPeriodDays property value. The number of days for the trial period on subscription. If not provided, falls back to the plan default trial period.
                ## @param value Value to set for the trialPeriodDays property.
                ## @return a void
                ## 
                def trial_period_days=(value)
                    @trial_period_days = value
                end
            end
        end
    end
end
