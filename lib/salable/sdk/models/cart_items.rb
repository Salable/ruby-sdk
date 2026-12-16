require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CartItems
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The granteeId property
                @grantee_id
                ## 
                # The id property
                @id
                ## 
                # The metadata property
                @metadata
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a cart_items
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CartItems.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "granteeId" => lambda {|n| @grantee_id = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "metadata" => lambda {|n| @metadata = n.get_object_value(lambda {|pn| Salable::SDK::Models::UpdateCartRequestSchemaCartItemsMetadata.create_from_discriminator_value(pn) }) },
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
                ## Gets the id property value. The id property
                ## @return a string
                ## 
                def id
                    return @id
                end
                ## 
                ## Sets the id property value. The id property
                ## @param value Value to set for the id property.
                ## @return a void
                ## 
                def id=(value)
                    @id = value
                end
                ## 
                ## Gets the metadata property value. The metadata property
                ## @return a update_cart_request_schema_cart_items_metadata
                ## 
                def metadata
                    return @metadata
                end
                ## 
                ## Sets the metadata property value. The metadata property
                ## @param value Value to set for the metadata property.
                ## @return a void
                ## 
                def metadata=(value)
                    @metadata = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("granteeId", @grantee_id)
                    writer.write_string_value("id", @id)
                    writer.write_object_value("metadata", @metadata)
                end
            end
        end
    end
end
