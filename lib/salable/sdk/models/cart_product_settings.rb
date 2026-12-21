require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CartProductSettings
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
                # The collectBillingAddress property
                @collect_billing_address
                ## 
                # The collectShippingAddress property
                @collect_shipping_address
                ## 
                # The createdAt property
                @created_at
                ## 
                # The id property
                @id
                ## 
                # The organisation property
                @organisation
                ## 
                # The pastDueEntitlements property
                @past_due_entitlements
                ## 
                # The productId property
                @product_id
                ## 
                # The successUrl property
                @success_url
                ## 
                # The trialCardBehaviour property
                @trial_card_behaviour
                ## 
                # The updatedAt property
                @updated_at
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
                ## @return a cart_product_settings_cancel_url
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
                ## Gets the createdAt property value. The createdAt property
                ## @return a string
                ## 
                def created_at
                    return @created_at
                end
                ## 
                ## Sets the createdAt property value. The createdAt property
                ## @param value Value to set for the createdAt property.
                ## @return a void
                ## 
                def created_at=(value)
                    @created_at = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a cart_product_settings
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CartProductSettings.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "allowPromoCodes" => lambda {|n| @allow_promo_codes = n.get_boolean_value() },
                        "automaticTax" => lambda {|n| @automatic_tax = n.get_boolean_value() },
                        "cancelUrl" => lambda {|n| @cancel_url = n.get_object_value(lambda {|pn| Salable::SDK::Models::CartProductSettingsCancelUrl.create_from_discriminator_value(pn) }) },
                        "collectBillingAddress" => lambda {|n| @collect_billing_address = n.get_boolean_value() },
                        "collectShippingAddress" => lambda {|n| @collect_shipping_address = n.get_boolean_value() },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "pastDueEntitlements" => lambda {|n| @past_due_entitlements = n.get_boolean_value() },
                        "productId" => lambda {|n| @product_id = n.get_string_value() },
                        "successUrl" => lambda {|n| @success_url = n.get_object_value(lambda {|pn| Salable::SDK::Models::CartProductSettingsSuccessUrl.create_from_discriminator_value(pn) }) },
                        "trialCardBehaviour" => lambda {|n| @trial_card_behaviour = n.get_object_value(lambda {|pn| Salable::SDK::Models::CartProductSettingsTrialCardBehaviour.create_from_discriminator_value(pn) }) },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the id property value. The id property
                ## @return a string
                ## 
                def id
                    return @id
                end
                ## 
                ## Sets the id property value. The id property
                ## @param value Value to set for the id property.
                ## @return a void
                ## 
                def id=(value)
                    @id = value
                end
                ## 
                ## Gets the organisation property value. The organisation property
                ## @return a string
                ## 
                def organisation
                    return @organisation
                end
                ## 
                ## Sets the organisation property value. The organisation property
                ## @param value Value to set for the organisation property.
                ## @return a void
                ## 
                def organisation=(value)
                    @organisation = value
                end
                ## 
                ## Gets the pastDueEntitlements property value. The pastDueEntitlements property
                ## @return a boolean
                ## 
                def past_due_entitlements
                    return @past_due_entitlements
                end
                ## 
                ## Sets the pastDueEntitlements property value. The pastDueEntitlements property
                ## @param value Value to set for the pastDueEntitlements property.
                ## @return a void
                ## 
                def past_due_entitlements=(value)
                    @past_due_entitlements = value
                end
                ## 
                ## Gets the productId property value. The productId property
                ## @return a string
                ## 
                def product_id
                    return @product_id
                end
                ## 
                ## Sets the productId property value. The productId property
                ## @param value Value to set for the productId property.
                ## @return a void
                ## 
                def product_id=(value)
                    @product_id = value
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
                    writer.write_object_value("cancelUrl", @cancel_url)
                    writer.write_boolean_value("collectBillingAddress", @collect_billing_address)
                    writer.write_boolean_value("collectShippingAddress", @collect_shipping_address)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_boolean_value("pastDueEntitlements", @past_due_entitlements)
                    writer.write_string_value("productId", @product_id)
                    writer.write_object_value("successUrl", @success_url)
                    writer.write_object_value("trialCardBehaviour", @trial_card_behaviour)
                    writer.write_string_value("updatedAt", @updated_at)
                end
                ## 
                ## Gets the successUrl property value. The successUrl property
                ## @return a cart_product_settings_success_url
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
                ## Gets the trialCardBehaviour property value. The trialCardBehaviour property
                ## @return a cart_product_settings_trial_card_behaviour
                ## 
                def trial_card_behaviour
                    return @trial_card_behaviour
                end
                ## 
                ## Sets the trialCardBehaviour property value. The trialCardBehaviour property
                ## @param value Value to set for the trialCardBehaviour property.
                ## @return a void
                ## 
                def trial_card_behaviour=(value)
                    @trial_card_behaviour = value
                end
                ## 
                ## Gets the updatedAt property value. The updatedAt property
                ## @return a string
                ## 
                def updated_at
                    return @updated_at
                end
                ## 
                ## Sets the updatedAt property value. The updatedAt property
                ## @param value Value to set for the updatedAt property.
                ## @return a void
                ## 
                def updated_at=(value)
                    @updated_at = value
                end
            end
        end
    end
end
