require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class UpdateOwnerRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The email property
                @email
                ## 
                # The owner property
                @owner
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_owner_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UpdateOwnerRequestSchema.new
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
                        "email" => lambda {|n| @email = n.get_string_value() },
                        "owner" => lambda {|n| @owner = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the owner property value. The owner property
                ## @return a string
                ## 
                def owner
                    return @owner
                end
                ## 
                ## Sets the owner property value. The owner property
                ## @param value Value to set for the owner property.
                ## @return a void
                ## 
                def owner=(value)
                    @owner = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("email", @email)
                    writer.write_string_value("owner", @owner)
                end
            end
        end
    end
end
