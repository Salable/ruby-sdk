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
                # A readable name to identify the owner.
                @name
                ## 
                # Deprecated: use `value` instead.
                @owner
                ## 
                # The unique value used to identify the owner.
                @value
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
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "owner" => lambda {|n| @owner = n.get_string_value() },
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
                ## Gets the owner property value. Deprecated: use `value` instead.
                ## @return a string
                ## 
                def owner
                    return @owner
                end
                ## 
                ## Sets the owner property value. Deprecated: use `value` instead.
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
                    writer.write_string_value("name", @name)
                    writer.write_string_value("owner", @owner)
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
