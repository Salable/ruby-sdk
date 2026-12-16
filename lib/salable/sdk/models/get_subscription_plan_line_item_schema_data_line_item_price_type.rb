require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Composed type wrapper for classes string
            class GetSubscriptionPlanLineItemSchemaDataLineItemPriceType
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Composed type representation for type string
                @string
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a get_subscription_plan_line_item_schema_data_line_item_price_type
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    result = GetSubscriptionPlanLineItemSchemaDataLineItemPriceType.new
                    val_string = parse_node.get_string_value()
                    unless val_string.nil?
                        result.string = val_string
                    end
                    return result
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {}
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    return if @string.nil?
                    writer.write_string_value(nil, @string)
                end
                ## 
                ## Gets the string property value. Composed type representation for type string
                ## @return a string
                ## 
                def string
                    return @string
                end
                ## 
                ## Sets the string property value. Composed type representation for type string
                ## @param value Value to set for the string property.
                ## @return a void
                ## 
                def string=(value)
                    @string = value
                end
            end
        end
    end
end
