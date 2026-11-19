require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreateGroupRequestSchemaGrantees
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The granteeId property
                @grantee_id
                ## 
                # Name of the grantee. If the grantee already exists, this value will update the grantee's name.
                @name
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_group_request_schema_grantees
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreateGroupRequestSchemaGrantees.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "granteeId" => lambda {|n| @grantee_id = n.get_string_value() },
                        "name" => lambda {|n| @name = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the granteeId property value. The granteeId property
                ## @return a string
                ## 
                def grantee_id
                    return @grantee_id
                end
                ## 
                ## Sets the granteeId property value. The granteeId property
                ## @param value Value to set for the granteeId property.
                ## @return a void
                ## 
                def grantee_id=(value)
                    @grantee_id = value
                end
                ## 
                ## Gets the name property value. Name of the grantee. If the grantee already exists, this value will update the grantee's name.
                ## @return a string
                ## 
                def name
                    return @name
                end
                ## 
                ## Sets the name property value. Name of the grantee. If the grantee already exists, this value will update the grantee's name.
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
                    writer.write_string_value("granteeId", @grantee_id)
                    writer.write_string_value("name", @name)
                end
            end
        end
    end
end
