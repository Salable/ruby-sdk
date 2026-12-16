require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreateOwnerRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # A readable name to identify the owner.
                @name
                ## 
                # The unique value used to identify the owner.
                @value
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_owner_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreateOwnerRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "value" => lambda {|n| @value = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the name property value. A readable name to identify the owner.
                ## @return a string
                ## 
                def name
                    return @name
                end
                ## 
                ## Sets the name property value. A readable name to identify the owner.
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
                    writer.write_string_value("name", @name)
                    writer.write_string_value("value", @value)
                end
                ## 
                ## Gets the value property value. The unique value used to identify the owner.
                ## @return a string
                ## 
                def value
                    return @value
                end
                ## 
                ## Sets the value property value. The unique value used to identify the owner.
                ## @param value Value to set for the value property.
                ## @return a void
                ## 
                def value=(value)
                    @value = value
                end
            end
        end
    end
end
