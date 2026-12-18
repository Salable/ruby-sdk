require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GenerateCheckoutLinkRequestSchemaDiscounts
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The Stripe coupon ID to apply to the checkout session.
                @coupon
                ## 
                # The Stripe promotion code ID to apply to the checkout session.
                @promotion_code
                ## 
                ## Gets the coupon property value. The Stripe coupon ID to apply to the checkout session.
                ## @return a string
                ## 
                def coupon
                    return @coupon
                end
                ## 
                ## Sets the coupon property value. The Stripe coupon ID to apply to the checkout session.
                ## @param value Value to set for the coupon property.
                ## @return a void
                ## 
                def coupon=(value)
                    @coupon = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a generate_checkout_link_request_schema_discounts
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GenerateCheckoutLinkRequestSchemaDiscounts.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "coupon" => lambda {|n| @coupon = n.get_string_value() },
                        "promotionCode" => lambda {|n| @promotion_code = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the promotionCode property value. The Stripe promotion code ID to apply to the checkout session.
                ## @return a string
                ## 
                def promotion_code
                    return @promotion_code
                end
                ## 
                ## Sets the promotionCode property value. The Stripe promotion code ID to apply to the checkout session.
                ## @param value Value to set for the promotionCode property.
                ## @return a void
                ## 
                def promotion_code=(value)
                    @promotion_code = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("coupon", @coupon)
                    writer.write_string_value("promotionCode", @promotion_code)
                end
            end
        end
    end
end
