require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class UpdateProductRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Whether the product is active. When `false`, the product and its plans will not be available for new subscriptions.
                @is_active
                ## 
                # The name of the product.
                @name
                ## 
                # Product settings to update.
                @settings
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_product_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UpdateProductRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "isActive" => lambda {|n| @is_active = n.get_boolean_value() },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "settings" => lambda {|n| @settings = n.get_object_value(lambda {|pn| Salable::SDK::Models::UpdateProductRequestSchemaSettings.create_from_discriminator_value(pn) }) },
                    }
                end
                ## 
                ## Gets the isActive property value. Whether the product is active. When `false`, the product and its plans will not be available for new subscriptions.
                ## @return a boolean
                ## 
                def is_active
                    return @is_active
                end
                ## 
                ## Sets the isActive property value. Whether the product is active. When `false`, the product and its plans will not be available for new subscriptions.
                ## @param value Value to set for the isActive property.
                ## @return a void
                ## 
                def is_active=(value)
                    @is_active = value
                end
                ## 
                ## Gets the name property value. The name of the product.
                ## @return a string
                ## 
                def name
                    return @name
                end
                ## 
                ## Sets the name property value. The name of the product.
                ## @param value Value to set for the name property.
                ## @return a void
                ## 
                def name=(value)
                    @name = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_boolean_value("isActive", @is_active)
                    writer.write_string_value("name", @name)
                    writer.write_object_value("settings", @settings)
                end
                ## 
                ## Gets the settings property value. Product settings to update.
                ## @return a update_product_request_schema_settings
                ## 
                def settings
                    return @settings
                end
                ## 
                ## Sets the settings property value. Product settings to update.
                ## @param value Value to set for the settings property.
                ## @return a void
                ## 
                def settings=(value)
                    @settings = value
                end
            end
        end
    end
end
