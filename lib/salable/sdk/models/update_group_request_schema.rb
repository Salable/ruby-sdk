require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class UpdateGroupRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The grantees property
                @grantees
                ## 
                # Deprecated: this property is no longer required and will be removed in the next API version.
                @id
                ## 
                # The name property
                @name
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_group_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UpdateGroupRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "grantees" => lambda {|n| @grantees = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::UpdateGroupRequestSchemaGrantees.create_from_discriminator_value(pn) }) },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "name" => lambda {|n| @name = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the grantees property value. The grantees property
                ## @return a update_group_request_schema_grantees
                ## 
                def grantees
                    return @grantees
                end
                ## 
                ## Sets the grantees property value. The grantees property
                ## @param value Value to set for the grantees property.
                ## @return a void
                ## 
                def grantees=(value)
                    @grantees = value
                end
                ## 
                ## Gets the id property value. Deprecated: this property is no longer required and will be removed in the next API version.
                ## @return a string
                ## 
                def id
                    return @id
                end
                ## 
                ## Sets the id property value. Deprecated: this property is no longer required and will be removed in the next API version.
                ## @param value Value to set for the id property.
                ## @return a void
                ## 
                def id=(value)
                    @id = value
                end
                ## 
                ## Gets the name property value. The name property
                ## @return a string
                ## 
                def name
                    return @name
                end
                ## 
                ## Sets the name property value. The name property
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
                    writer.write_collection_of_object_values("grantees", @grantees)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("name", @name)
                end
            end
        end
    end
end
