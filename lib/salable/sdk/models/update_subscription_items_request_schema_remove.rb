require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class UpdateSubscriptionItemsRequestSchemaRemove
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Remove the specified plan from the subscription.
                @action
                ## 
                # The ID of the plan to act on.
                @plan_id
                ## 
                ## Gets the action property value. Remove the specified plan from the subscription.
                ## @return a string
                ## 
                def action
                    return @action
                end
                ## 
                ## Sets the action property value. Remove the specified plan from the subscription.
                ## @param value Value to set for the action property.
                ## @return a void
                ## 
                def action=(value)
                    @action = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_subscription_items_request_schema_remove
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UpdateSubscriptionItemsRequestSchemaRemove.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "action" => lambda {|n| @action = n.get_string_value() },
                        "planId" => lambda {|n| @plan_id = n.get_string_value() },
                    }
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
                    writer.write_string_value("planId", @plan_id)
                end
            end
        end
    end
end
