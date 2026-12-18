require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreateCartItemResponseSchemaData
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The cartId property
                @cart_id
                ## 
                # The createdAt property
                @created_at
                ## 
                # The granteeId property
                @grantee_id
                ## 
                # The groupId property
                @group_id
                ## 
                # The id property
                @id
                ## 
                # The organisation property
                @organisation
                ## 
                # The planId property
                @plan_id
                ## 
                # The updatedAt property
                @updated_at
                ## 
                ## Gets the cartId property value. The cartId property
                ## @return a string
                ## 
                def cart_id
                    return @cart_id
                end
                ## 
                ## Sets the cartId property value. The cartId property
                ## @param value Value to set for the cartId property.
                ## @return a void
                ## 
                def cart_id=(value)
                    @cart_id = value
                end
                ## 
                ## Gets the createdAt property value. The createdAt property
                ## @return a string
                ## 
                def created_at
                    return @created_at
                end
                ## 
                ## Sets the createdAt property value. The createdAt property
                ## @param value Value to set for the createdAt property.
                ## @return a void
                ## 
                def created_at=(value)
                    @created_at = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_cart_item_response_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreateCartItemResponseSchemaData.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "cartId" => lambda {|n| @cart_id = n.get_string_value() },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "granteeId" => lambda {|n| @grantee_id = n.get_string_value() },
                        "groupId" => lambda {|n| @group_id = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "planId" => lambda {|n| @plan_id = n.get_string_value() },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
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
                ## Gets the groupId property value. The groupId property
                ## @return a string
                ## 
                def group_id
                    return @group_id
                end
                ## 
                ## Sets the groupId property value. The groupId property
                ## @param value Value to set for the groupId property.
                ## @return a void
                ## 
                def group_id=(value)
                    @group_id = value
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
                ## Gets the organisation property value. The organisation property
                ## @return a string
                ## 
                def organisation
                    return @organisation
                end
                ## 
                ## Sets the organisation property value. The organisation property
                ## @param value Value to set for the organisation property.
                ## @return a void
                ## 
                def organisation=(value)
                    @organisation = value
                end
                ## 
                ## Gets the planId property value. The planId property
                ## @return a string
                ## 
                def plan_id
                    return @plan_id
                end
                ## 
                ## Sets the planId property value. The planId property
                ## @param value Value to set for the planId property.
                ## @return a void
                ## 
                def plan_id=(value)
                    @plan_id = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("cartId", @cart_id)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("granteeId", @grantee_id)
                    writer.write_string_value("groupId", @group_id)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_string_value("planId", @plan_id)
                    writer.write_string_value("updatedAt", @updated_at)
                end
                ## 
                ## Gets the updatedAt property value. The updatedAt property
                ## @return a string
                ## 
                def updated_at
                    return @updated_at
                end
                ## 
                ## Sets the updatedAt property value. The updatedAt property
                ## @param value Value to set for the updatedAt property.
                ## @return a void
                ## 
                def updated_at=(value)
                    @updated_at = value
                end
            end
        end
    end
end
