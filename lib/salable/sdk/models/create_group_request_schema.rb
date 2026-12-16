require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreateGroupRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Create new or connect existing grantees to the group. To connect an existing grantee use it's granteeId value.
                @grantees
                ## 
                # The name property
                @name
                ## 
                # An owner is the tenant a subscription, cart, receipt, or usage record belongs to. Usually a team, organization, or workspace ID, or the user ID for single-user products.
                @owner
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_group_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreateGroupRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "grantees" => lambda {|n| @grantees = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::CreateGroupRequestSchemaGrantees.create_from_discriminator_value(pn) }) },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "owner" => lambda {|n| @owner = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the grantees property value. Create new or connect existing grantees to the group. To connect an existing grantee use it's granteeId value.
                ## @return a create_group_request_schema_grantees
                ## 
                def grantees
                    return @grantees
                end
                ## 
                ## Sets the grantees property value. Create new or connect existing grantees to the group. To connect an existing grantee use it's granteeId value.
                ## @param value Value to set for the grantees property.
                ## @return a void
                ## 
                def grantees=(value)
                    @grantees = value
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
                ## Gets the owner property value. An owner is the tenant a subscription, cart, receipt, or usage record belongs to. Usually a team, organization, or workspace ID, or the user ID for single-user products.
                ## @return a string
                ## 
                def owner
                    return @owner
                end
                ## 
                ## Sets the owner property value. An owner is the tenant a subscription, cart, receipt, or usage record belongs to. Usually a team, organization, or workspace ID, or the user ID for single-user products.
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
                    writer.write_collection_of_object_values("grantees", @grantees)
                    writer.write_string_value("name", @name)
                    writer.write_string_value("owner", @owner)
                end
            end
        end
    end
end
