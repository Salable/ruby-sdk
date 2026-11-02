require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class UpdateSubscriptionItemsRequestSchemaAdd
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Add a new plan to the subscription.
                @action
                ## 
                # Your internal identifier for the entity that will receive access to the added plan. When omitted, an empty group is created.
                @grantee
                ## 
                # Per-line-item quantity overrides, keyed by line item slug. (Deprecated: line item IDs are also accepted for existing integrations; new integrations should use slugs.)
                @metadata
                ## 
                # The ID of the plan to act on.
                @plan_id
                ## 
                ## Gets the action property value. Add a new plan to the subscription.
                ## @return a string
                ## 
                def action
                    return @action
                end
                ## 
                ## Sets the action property value. Add a new plan to the subscription.
                ## @param value Value to set for the action property.
                ## @return a void
                ## 
                def action=(value)
                    @action = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_subscription_items_request_schema_add
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UpdateSubscriptionItemsRequestSchemaAdd.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "action" => lambda {|n| @action = n.get_string_value() },
                        "grantee" => lambda {|n| @grantee = n.get_string_value() },
                        "metadata" => lambda {|n| @metadata = n.get_object_value(lambda {|pn| Salable::SDK::Models::UpdateSubscriptionItemsRequestSchemaMeta2.create_from_discriminator_value(pn) }) },
                        "planId" => lambda {|n| @plan_id = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the grantee property value. Your internal identifier for the entity that will receive access to the added plan. When omitted, an empty group is created.
                ## @return a string
                ## 
                def grantee
                    return @grantee
                end
                ## 
                ## Sets the grantee property value. Your internal identifier for the entity that will receive access to the added plan. When omitted, an empty group is created.
                ## @param value Value to set for the grantee property.
                ## @return a void
                ## 
                def grantee=(value)
                    @grantee = value
                end
                ## 
                ## Gets the metadata property value. Per-line-item quantity overrides, keyed by line item slug. (Deprecated: line item IDs are also accepted for existing integrations; new integrations should use slugs.)
                ## @return a update_subscription_items_request_schema_meta2
                ## 
                def metadata
                    return @metadata
                end
                ## 
                ## Sets the metadata property value. Per-line-item quantity overrides, keyed by line item slug. (Deprecated: line item IDs are also accepted for existing integrations; new integrations should use slugs.)
                ## @param value Value to set for the metadata property.
                ## @return a void
                ## 
                def metadata=(value)
                    @metadata = value
                end
                ## 
                ## Gets the planId property value. The ID of the plan to act on.
                ## @return a string
                ## 
                def plan_id
                    return @plan_id
                end
                ## 
                ## Sets the planId property value. The ID of the plan to act on.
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
                    writer.write_string_value("action", @action)
                    writer.write_string_value("grantee", @grantee)
                    writer.write_object_value("metadata", @metadata)
                    writer.write_string_value("planId", @plan_id)
                end
            end
        end
    end
end
