require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class ManageGranteesRequestSchemaReplace
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The granteeId property
                @grantee_id
                ## 
                # The name property
                @name
                ## 
                # The newGranteeId property
                @new_grantee_id
                ## 
                # The type property
                @type
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a manage_grantees_request_schema_replace
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return ManageGranteesRequestSchemaReplace.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "granteeId" => lambda {|n| @grantee_id = n.get_string_value() },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "newGranteeId" => lambda {|n| @new_grantee_id = n.get_string_value() },
                        "type" => lambda {|n| @type = n.get_string_value() },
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
                ## Gets the newGranteeId property value. The newGranteeId property
                ## @return a string
                ## 
                def new_grantee_id
                    return @new_grantee_id
                end
                ## 
                ## Sets the newGranteeId property value. The newGranteeId property
                ## @param value Value to set for the newGranteeId property.
                ## @return a void
                ## 
                def new_grantee_id=(value)
                    @new_grantee_id = value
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
                    writer.write_string_value("newGranteeId", @new_grantee_id)
                    writer.write_string_value("type", @type)
                end
                ## 
                ## Gets the type property value. The type property
                ## @return a string
                ## 
                def type
                    return @type
                end
                ## 
                ## Sets the type property value. The type property
                ## @param value Value to set for the type property.
                ## @return a void
                ## 
                def type=(value)
                    @type = value
                end
            end
        end
    end
end
