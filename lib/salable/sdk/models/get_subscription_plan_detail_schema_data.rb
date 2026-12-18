require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetSubscriptionPlanDetailSchemaData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The createdAt property
                @created_at
                ## 
                # The expiryDate property
                @expiry_date
                ## 
                # The group property
                @group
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
                # The owner property
                @owner
                ## 
                # The ownerId property
                @owner_id
                ## 
                # The plan property
                @plan
                ## 
                # The planId property
                @plan_id
                ## 
                # The seats property
                @seats
                ## 
                # The subscription property
                @subscription
                ## 
                # The subscriptionId property
                @subscription_id
                ## 
                # The subscriptionPlanLineItems property
                @subscription_plan_line_items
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
                ## Instantiates a new GetSubscriptionPlanDetailSchemaData and sets the default values.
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
                ## @return a get_subscription_plan_detail_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetSubscriptionPlanDetailSchemaData.new
                end
                ## 
                ## Gets the expiryDate property value. The expiryDate property
                ## @return a string
                ## 
                def expiry_date
                    return @expiry_date
                end
                ## 
                ## Sets the expiryDate property value. The expiryDate property
                ## @param value Value to set for the expiryDate property.
                ## @return a void
                ## 
                def expiry_date=(value)
                    @expiry_date = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "expiryDate" => lambda {|n| @expiry_date = n.get_string_value() },
                        "group" => lambda {|n| @group = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetSubscriptionPlanDetailSchemaDataGroup.create_from_discriminator_value(pn) }) },
                        "groupId" => lambda {|n| @group_id = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "owner" => lambda {|n| @owner = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetSubscriptionPlanDetailSchemaDataOwner.create_from_discriminator_value(pn) }) },
                        "ownerId" => lambda {|n| @owner_id = n.get_string_value() },
                        "plan" => lambda {|n| @plan = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetSubscriptionPlanDetailSchemaDataPlan.create_from_discriminator_value(pn) }) },
                        "planId" => lambda {|n| @plan_id = n.get_string_value() },
                        "seats" => lambda {|n| @seats = n.get_number_value() },
                        "subscription" => lambda {|n| @subscription = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetSubscriptionPlanDetailSchemaDataSubscription.create_from_discriminator_value(pn) }) },
                        "subscriptionId" => lambda {|n| @subscription_id = n.get_string_value() },
                        "subscriptionPlanLineItems" => lambda {|n| @subscription_plan_line_items = n.get_object_value(lambda {|pn| Salable::SDK::Models::SubscriptionPlanLineItems.create_from_discriminator_value(pn) }) },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the group property value. The group property
                ## @return a get_subscription_plan_detail_schema_data_group
                ## 
                def group
                    return @group
                end
                ## 
                ## Sets the group property value. The group property
                ## @param value Value to set for the group property.
                ## @return a void
                ## 
                def group=(value)
                    @group = value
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
                ## Gets the owner property value. The owner property
                ## @return a get_subscription_plan_detail_schema_data_owner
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
                ## Gets the plan property value. The plan property
                ## @return a get_subscription_plan_detail_schema_data_plan
                ## 
                def plan
                    return @plan
                end
                ## 
                ## Sets the plan property value. The plan property
                ## @param value Value to set for the plan property.
                ## @return a void
                ## 
                def plan=(value)
                    @plan = value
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
                ## Gets the seats property value. The seats property
                ## @return a integer
                ## 
                def seats
                    return @seats
                end
                ## 
                ## Sets the seats property value. The seats property
                ## @param value Value to set for the seats property.
                ## @return a void
                ## 
                def seats=(value)
                    @seats = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("expiryDate", @expiry_date)
                    writer.write_object_value("group", @group)
                    writer.write_string_value("groupId", @group_id)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_object_value("owner", @owner)
                    writer.write_string_value("ownerId", @owner_id)
                    writer.write_object_value("plan", @plan)
                    writer.write_string_value("planId", @plan_id)
                    writer.write_number_value("seats", @seats)
                    writer.write_object_value("subscription", @subscription)
                    writer.write_string_value("subscriptionId", @subscription_id)
                    writer.write_object_value("subscriptionPlanLineItems", @subscription_plan_line_items)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the subscription property value. The subscription property
                ## @return a get_subscription_plan_detail_schema_data_subscription
                ## 
                def subscription
                    return @subscription
                end
                ## 
                ## Sets the subscription property value. The subscription property
                ## @param value Value to set for the subscription property.
                ## @return a void
                ## 
                def subscription=(value)
                    @subscription = value
                end
                ## 
                ## Gets the subscriptionId property value. The subscriptionId property
                ## @return a string
                ## 
                def subscription_id
                    return @subscription_id
                end
                ## 
                ## Sets the subscriptionId property value. The subscriptionId property
                ## @param value Value to set for the subscriptionId property.
                ## @return a void
                ## 
                def subscription_id=(value)
                    @subscription_id = value
                end
                ## 
                ## Gets the subscriptionPlanLineItems property value. The subscriptionPlanLineItems property
                ## @return a subscription_plan_line_items
                ## 
                def subscription_plan_line_items
                    return @subscription_plan_line_items
                end
                ## 
                ## Sets the subscriptionPlanLineItems property value. The subscriptionPlanLineItems property
                ## @param value Value to set for the subscriptionPlanLineItems property.
                ## @return a void
                ## 
                def subscription_plan_line_items=(value)
                    @subscription_plan_line_items = value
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
