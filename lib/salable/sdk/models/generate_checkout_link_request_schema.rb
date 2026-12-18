require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GenerateCheckoutLinkRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The allowPromoCodes property
                @allow_promo_codes
                ## 
                # The automaticTax property
                @automatic_tax
                ## 
                # The cancelUrl property
                @cancel_url
                ## 
                # The cardPrefillPreference property
                @card_prefill_preference
                ## 
                # The collectBillingAddress property
                @collect_billing_address
                ## 
                # The collectShippingAddress property
                @collect_shipping_address
                ## 
                # A single Stripe coupon or promotion code to apply to the checkout session.
                @discounts
                ## 
                # The email property
                @email
                ## 
                # Whether a card is required at checkout. Applies only when trial days are set on a plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless but cannot be used if any one-off line items are included on any of the plans. This is only required when the plans' parent product settings have differing trial card behaviour.
                @payment_method_collection
                ## 
                # The successUrl property
                @success_url
                ## 
                # The trialPeriodDays property
                @trial_period_days
                ## 
                ## Gets the allowPromoCodes property value. The allowPromoCodes property
                ## @return a boolean
                ## 
                def allow_promo_codes
                    return @allow_promo_codes
                end
                ## 
                ## Sets the allowPromoCodes property value. The allowPromoCodes property
                ## @param value Value to set for the allowPromoCodes property.
                ## @return a void
                ## 
                def allow_promo_codes=(value)
                    @allow_promo_codes = value
                end
                ## 
                ## Gets the automaticTax property value. The automaticTax property
                ## @return a boolean
                ## 
                def automatic_tax
                    return @automatic_tax
                end
                ## 
                ## Sets the automaticTax property value. The automaticTax property
                ## @param value Value to set for the automaticTax property.
                ## @return a void
                ## 
                def automatic_tax=(value)
                    @automatic_tax = value
                end
                ## 
                ## Gets the cancelUrl property value. The cancelUrl property
                ## @return a string
                ## 
                def cancel_url
                    return @cancel_url
                end
                ## 
                ## Sets the cancelUrl property value. The cancelUrl property
                ## @param value Value to set for the cancelUrl property.
                ## @return a void
                ## 
                def cancel_url=(value)
                    @cancel_url = value
                end
                ## 
                ## Gets the cardPrefillPreference property value. The cardPrefillPreference property
                ## @return a generate_checkout_link_request_schema_card_prefill_preference
                ## 
                def card_prefill_preference
                    return @card_prefill_preference
                end
                ## 
                ## Sets the cardPrefillPreference property value. The cardPrefillPreference property
                ## @param value Value to set for the cardPrefillPreference property.
                ## @return a void
                ## 
                def card_prefill_preference=(value)
                    @card_prefill_preference = value
                end
                ## 
                ## Gets the collectBillingAddress property value. The collectBillingAddress property
                ## @return a boolean
                ## 
                def collect_billing_address
                    return @collect_billing_address
                end
                ## 
                ## Sets the collectBillingAddress property value. The collectBillingAddress property
                ## @param value Value to set for the collectBillingAddress property.
                ## @return a void
                ## 
                def collect_billing_address=(value)
                    @collect_billing_address = value
                end
                ## 
                ## Gets the collectShippingAddress property value. The collectShippingAddress property
                ## @return a boolean
                ## 
                def collect_shipping_address
                    return @collect_shipping_address
                end
                ## 
                ## Sets the collectShippingAddress property value. The collectShippingAddress property
                ## @param value Value to set for the collectShippingAddress property.
                ## @return a void
                ## 
                def collect_shipping_address=(value)
                    @collect_shipping_address = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a generate_checkout_link_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GenerateCheckoutLinkRequestSchema.new
                end
                ## 
                ## Gets the discounts property value. A single Stripe coupon or promotion code to apply to the checkout session.
                ## @return a generate_checkout_link_request_schema_discounts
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
                ## Gets the email property value. The email property
                ## @return a string
                ## 
                def email
                    return @email
                end
                ## 
                ## Sets the email property value. The email property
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
                        "cardPrefillPreference" => lambda {|n| @card_prefill_preference = n.get_enum_value(Salable::SDK::Models::GenerateCheckoutLinkRequestSchemaCardPrefillPreference) },
                        "collectBillingAddress" => lambda {|n| @collect_billing_address = n.get_boolean_value() },
                        "collectShippingAddress" => lambda {|n| @collect_shipping_address = n.get_boolean_value() },
                        "discounts" => lambda {|n| @discounts = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::GenerateCheckoutLinkRequestSchemaDiscounts.create_from_discriminator_value(pn) }) },
                        "email" => lambda {|n| @email = n.get_string_value() },
                        "paymentMethodCollection" => lambda {|n| @payment_method_collection = n.get_enum_value(Salable::SDK::Models::GenerateCheckoutLinkRequestSchemaPaymentMethodCollection) },
                        "successUrl" => lambda {|n| @success_url = n.get_string_value() },
                        "trialPeriodDays" => lambda {|n| @trial_period_days = n.get_float_value() },
                    }
                end
                ## 
                ## Gets the paymentMethodCollection property value. Whether a card is required at checkout. Applies only when trial days are set on a plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless but cannot be used if any one-off line items are included on any of the plans. This is only required when the plans' parent product settings have differing trial card behaviour.
                ## @return a generate_checkout_link_request_schema_payment_method_collection
                ## 
                def payment_method_collection
                    return @payment_method_collection
                end
                ## 
                ## Sets the paymentMethodCollection property value. Whether a card is required at checkout. Applies only when trial days are set on a plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless but cannot be used if any one-off line items are included on any of the plans. This is only required when the plans' parent product settings have differing trial card behaviour.
                ## @param value Value to set for the paymentMethodCollection property.
                ## @return a void
                ## 
                def payment_method_collection=(value)
                    @payment_method_collection = value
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
                    writer.write_collection_of_object_values("discounts", @discounts)
                    writer.write_string_value("email", @email)
                    writer.write_enum_value("paymentMethodCollection", @payment_method_collection)
                    writer.write_string_value("successUrl", @success_url)
                    writer.write_float_value("trialPeriodDays", @trial_period_days)
                end
                ## 
                ## Gets the successUrl property value. The successUrl property
                ## @return a string
                ## 
                def success_url
                    return @success_url
                end
                ## 
                ## Sets the successUrl property value. The successUrl property
                ## @param value Value to set for the successUrl property.
                ## @return a void
                ## 
                def success_url=(value)
                    @success_url = value
                end
                ## 
                ## Gets the trialPeriodDays property value. The trialPeriodDays property
                ## @return a double
                ## 
                def trial_period_days
                    return @trial_period_days
                end
                ## 
                ## Sets the trialPeriodDays property value. The trialPeriodDays property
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
