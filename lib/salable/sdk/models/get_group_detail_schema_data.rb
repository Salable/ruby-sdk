require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetGroupDetailSchemaData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The createdAt property
                @created_at
                ## 
                # The id property
                @id
                ## 
                # The memberships property
                @memberships
                ## 
                # The name property
                @name
                ## 
                # The organisation property
                @organisation
                ## 
                # The owner property
                @owner
                ## 
                # The ownerId property
                @owner_id
                ## 
                # The subscriptionPlans property
                @subscription_plans
                ## 
                # The updatedAt property
                @updated_at
                ## 
                ## Gets the AdditionalData property value. Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                ## @return a i_dictionary
                ## 
                def additional_data
                    return @additional_data
                end
                ## 
                ## Sets the AdditionalData property value. Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                ## @param value Value to set for the AdditionalData property.
                ## @return a void
                ## 
                def additional_data=(value)
                    @additional_data = value
                end
                ## 
                ## Instantiates a new GetGroupDetailSchemaData and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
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
                ## @return a get_group_detail_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetGroupDetailSchemaData.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "memberships" => lambda {|n| @memberships = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetGroupDetailSchemaDataMembershipsList.create_from_discriminator_value(pn) }) },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "owner" => lambda {|n| @owner = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetGroupDetailSchemaDataOwner.create_from_discriminator_value(pn) }) },
                        "ownerId" => lambda {|n| @owner_id = n.get_string_value() },
                        "subscriptionPlans" => lambda {|n| @subscription_plans = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetGroupDetailSchemaDataSubscriptionPlansList.create_from_discriminator_value(pn) }) },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
                    }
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
                ## Gets the memberships property value. The memberships property
                ## @return a get_group_detail_schema_data_memberships_list
                ## 
                def memberships
                    return @memberships
                end
                ## 
                ## Sets the memberships property value. The memberships property
                ## @param value Value to set for the memberships property.
                ## @return a void
                ## 
                def memberships=(value)
                    @memberships = value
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
                ## Gets the owner property value. The owner property
                ## @return a get_group_detail_schema_data_owner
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
                ## Gets the ownerId property value. The ownerId property
                ## @return a string
                ## 
                def owner_id
                    return @owner_id
                end
                ## 
                ## Sets the ownerId property value. The ownerId property
                ## @param value Value to set for the ownerId property.
                ## @return a void
                ## 
                def owner_id=(value)
                    @owner_id = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("id", @id)
                    writer.write_object_value("memberships", @memberships)
                    writer.write_string_value("name", @name)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_object_value("owner", @owner)
                    writer.write_string_value("ownerId", @owner_id)
                    writer.write_object_value("subscriptionPlans", @subscription_plans)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the subscriptionPlans property value. The subscriptionPlans property
                ## @return a get_group_detail_schema_data_subscription_plans_list
                ## 
                def subscription_plans
                    return @subscription_plans
                end
                ## 
                ## Sets the subscriptionPlans property value. The subscriptionPlans property
                ## @param value Value to set for the subscriptionPlans property.
                ## @return a void
                ## 
                def subscription_plans=(value)
                    @subscription_plans = value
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
