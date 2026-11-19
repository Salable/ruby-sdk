require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Product settings to update.
            class UpdateProductRequestSchemaSettings
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Whether to allow customers to enter promotional codes during checkout.
                @allow_promo_codes
                ## 
                # Whether to enable automatic tax calculation based on customer location.
                @automatic_tax
                ## 
                # URL to redirect customers to if they abandon checkout.
                @cancel_url
                ## 
                # Controls whether to prefill the customer's saved card details at checkout. One of `none`, `always`, `choice`.
                @card_prefill_preference
                ## 
                # Whether to collect the customer's billing address during checkout.
                @collect_billing_address
                ## 
                # Whether to collect the customer's shipping address during checkout.
                @collect_shipping_address
                ## 
                # Whether customers with past due subscriptions retain their entitlements.
                @past_due_entitlements
                ## 
                # URL to redirect customers to after a successful checkout.
                @success_url
                ## 
                # The default for whether a card is required at checkout for plans under this product. Applies only when trial days are set on the plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless.
                @trial_card_behaviour
                ## 
                ## Gets the allowPromoCodes property value. Whether to allow customers to enter promotional codes during checkout.
                ## @return a boolean
                ## 
                def allow_promo_codes
                    return @allow_promo_codes
                end
                ## 
                ## Sets the allowPromoCodes property value. Whether to allow customers to enter promotional codes during checkout.
                ## @param value Value to set for the allowPromoCodes property.
                ## @return a void
                ## 
                def allow_promo_codes=(value)
                    @allow_promo_codes = value
                end
                ## 
                ## Gets the automaticTax property value. Whether to enable automatic tax calculation based on customer location.
                ## @return a boolean
                ## 
                def automatic_tax
                    return @automatic_tax
                end
                ## 
                ## Sets the automaticTax property value. Whether to enable automatic tax calculation based on customer location.
                ## @param value Value to set for the automaticTax property.
                ## @return a void
                ## 
                def automatic_tax=(value)
                    @automatic_tax = value
                end
                ## 
                ## Gets the cancelUrl property value. URL to redirect customers to if they abandon checkout.
                ## @return a string
                ## 
                def cancel_url
                    return @cancel_url
                end
                ## 
                ## Sets the cancelUrl property value. URL to redirect customers to if they abandon checkout.
                ## @param value Value to set for the cancelUrl property.
                ## @return a void
                ## 
                def cancel_url=(value)
                    @cancel_url = value
                end
                ## 
                ## Gets the cardPrefillPreference property value. Controls whether to prefill the customer's saved card details at checkout. One of `none`, `always`, `choice`.
                ## @return a update_product_request_schema_settings_card_prefill_preference
                ## 
                def card_prefill_preference
                    return @card_prefill_preference
                end
                ## 
                ## Sets the cardPrefillPreference property value. Controls whether to prefill the customer's saved card details at checkout. One of `none`, `always`, `choice`.
                ## @param value Value to set for the cardPrefillPreference property.
                ## @return a void
                ## 
                def card_prefill_preference=(value)
                    @card_prefill_preference = value
                end
                ## 
                ## Gets the collectBillingAddress property value. Whether to collect the customer's billing address during checkout.
                ## @return a boolean
                ## 
                def collect_billing_address
                    return @collect_billing_address
                end
                ## 
                ## Sets the collectBillingAddress property value. Whether to collect the customer's billing address during checkout.
                ## @param value Value to set for the collectBillingAddress property.
                ## @return a void
                ## 
                def collect_billing_address=(value)
                    @collect_billing_address = value
                end
                ## 
                ## Gets the collectShippingAddress property value. Whether to collect the customer's shipping address during checkout.
                ## @return a boolean
                ## 
                def collect_shipping_address
                    return @collect_shipping_address
                end
                ## 
                ## Sets the collectShippingAddress property value. Whether to collect the customer's shipping address during checkout.
                ## @param value Value to set for the collectShippingAddress property.
                ## @return a void
                ## 
                def collect_shipping_address=(value)
                    @collect_shipping_address = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_product_request_schema_settings
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UpdateProductRequestSchemaSettings.new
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
                        "cardPrefillPreference" => lambda {|n| @card_prefill_preference = n.get_enum_value(Salable::SDK::Models::UpdateProductRequestSchemaSettingsCardPrefillPreference) },
                        "collectBillingAddress" => lambda {|n| @collect_billing_address = n.get_boolean_value() },
                        "collectShippingAddress" => lambda {|n| @collect_shipping_address = n.get_boolean_value() },
                        "pastDueEntitlements" => lambda {|n| @past_due_entitlements = n.get_boolean_value() },
                        "successUrl" => lambda {|n| @success_url = n.get_string_value() },
                        "trialCardBehaviour" => lambda {|n| @trial_card_behaviour = n.get_enum_value(Salable::SDK::Models::UpdateProductRequestSchemaSettingsTrialCardBehaviour) },
                    }
                end
                ## 
                ## Gets the pastDueEntitlements property value. Whether customers with past due subscriptions retain their entitlements.
                ## @return a boolean
                ## 
                def past_due_entitlements
                    return @past_due_entitlements
                end
                ## 
                ## Sets the pastDueEntitlements property value. Whether customers with past due subscriptions retain their entitlements.
                ## @param value Value to set for the pastDueEntitlements property.
                ## @return a void
                ## 
                def past_due_entitlements=(value)
                    @past_due_entitlements = value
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
                    writer.write_boolean_value("pastDueEntitlements", @past_due_entitlements)
                    writer.write_string_value("successUrl", @success_url)
                    writer.write_enum_value("trialCardBehaviour", @trial_card_behaviour)
                end
                ## 
                ## Gets the successUrl property value. URL to redirect customers to after a successful checkout.
                ## @return a string
                ## 
                def success_url
                    return @success_url
                end
                ## 
                ## Sets the successUrl property value. URL to redirect customers to after a successful checkout.
                ## @param value Value to set for the successUrl property.
                ## @return a void
                ## 
                def success_url=(value)
                    @success_url = value
                end
                ## 
                ## Gets the trialCardBehaviour property value. The default for whether a card is required at checkout for plans under this product. Applies only when trial days are set on the plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless.
                ## @return a update_product_request_schema_settings_trial_card_behaviour
                ## 
                def trial_card_behaviour
                    return @trial_card_behaviour
                end
                ## 
                ## Sets the trialCardBehaviour property value. The default for whether a card is required at checkout for plans under this product. Applies only when trial days are set on the plan or in the checkout. `always` sets the card to be required, `if_required` sets the checkout to be cardless.
                ## @param value Value to set for the trialCardBehaviour property.
                ## @return a void
                ## 
                def trial_card_behaviour=(value)
                    @trial_card_behaviour = value
                end
            end
        end
    end
end
