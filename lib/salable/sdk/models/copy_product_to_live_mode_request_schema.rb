require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CopyProductToLiveModeRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The ID of the test mode product to copy to live mode.
                @id
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a copy_product_to_live_mode_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CopyProductToLiveModeRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "id" => lambda {|n| @id = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the id property value. The ID of the test mode product to copy to live mode.
                ## @return a string
                ## 
                def id
                    return @id
                end
                ## 
                ## Sets the id property value. The ID of the test mode product to copy to live mode.
                ## @param value Value to set for the id property.
                ## @return a void
                ## 
                def id=(value)
                    @id = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("id", @id)
                end
            end
        end
    end
end
