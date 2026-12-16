require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class BatchSubscriptionActionsRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The action to perform on all provided subscriptions. One of `cancel`, `enable-auto-renew`, `disable-auto-renew`, `delete`. The `delete` action is only available in test mode.
                @action
                ## 
                # For cancel actions, whether Stripe should create prorated refunds for the subscriptions. Not applicable for Salable Only and Perpetual Subscriptions.
                @prorate
                ## 
                # The IDs of the subscriptions to apply the action to. Maximum of 500 IDs per request.
                @subscription_ids
                ## 
                ## Gets the action property value. The action to perform on all provided subscriptions. One of `cancel`, `enable-auto-renew`, `disable-auto-renew`, `delete`. The `delete` action is only available in test mode.
                ## @return a batch_subscription_actions_request_schema_action
                ## 
                def action
                    return @action
                end
                ## 
                ## Sets the action property value. The action to perform on all provided subscriptions. One of `cancel`, `enable-auto-renew`, `disable-auto-renew`, `delete`. The `delete` action is only available in test mode.
                ## @param value Value to set for the action property.
                ## @return a void
                ## 
                def action=(value)
                    @action = value
                end
                ## 
                ## Instantiates a new BatchSubscriptionActionsRequestSchema and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @prorate = true
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a batch_subscription_actions_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return BatchSubscriptionActionsRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "action" => lambda {|n| @action = n.get_enum_value(Salable::SDK::Models::BatchSubscriptionActionsRequestSchemaAction) },
                        "prorate" => lambda {|n| @prorate = n.get_boolean_value() },
                        "subscriptionIds" => lambda {|n| @subscription_ids = n.get_collection_of_primitive_values(String) },
                    }
                end
                ## 
                ## Gets the prorate property value. For cancel actions, whether Stripe should create prorated refunds for the subscriptions. Not applicable for Salable Only and Perpetual Subscriptions.
                ## @return a boolean
                ## 
                def prorate
                    return @prorate
                end
                ## 
                ## Sets the prorate property value. For cancel actions, whether Stripe should create prorated refunds for the subscriptions. Not applicable for Salable Only and Perpetual Subscriptions.
                ## @param value Value to set for the prorate property.
                ## @return a void
                ## 
                def prorate=(value)
                    @prorate = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_enum_value("action", @action)
                    writer.write_boolean_value("prorate", @prorate)
                    writer.write_collection_of_primitive_values("subscriptionIds", @subscription_ids)
                end
                ## 
                ## Gets the subscriptionIds property value. The IDs of the subscriptions to apply the action to. Maximum of 500 IDs per request.
                ## @return a string
                ## 
                def subscription_ids
                    return @subscription_ids
                end
                ## 
                ## Sets the subscriptionIds property value. The IDs of the subscriptions to apply the action to. Maximum of 500 IDs per request.
                ## @param value Value to set for the subscriptionIds property.
                ## @return a void
                ## 
                def subscription_ids=(value)
                    @subscription_ids = value
                end
            end
        end
    end
end
