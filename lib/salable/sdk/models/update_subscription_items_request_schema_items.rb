require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Composed type wrapper for classes SubscriptionItemAdd, SubscriptionItemRemove, SubscriptionItemReplace
            class UpdateSubscriptionItemsRequestSchemaItems
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Composed type representation for type SubscriptionItemAdd
                @subscription_item_add
                ## 
                # Composed type representation for type SubscriptionItemRemove
                @subscription_item_remove
                ## 
                # Composed type representation for type SubscriptionItemReplace
                @subscription_item_replace
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_subscription_items_request_schema_items
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    result = UpdateSubscriptionItemsRequestSchemaItems.new
                    result.subscription_item_add = SubscriptionItemAdd.new
                    result.subscription_item_remove = SubscriptionItemRemove.new
                    result.subscription_item_replace = SubscriptionItemReplace.new
                    return result
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    if @subscription_item_add || @subscription_item_remove || @subscription_item_replace
                        return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@subscription_item_add, @subscription_item_remove, @subscription_item_replace)
                    end
                    return {}
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    composed_values = [@subscription_item_add, @subscription_item_remove, @subscription_item_replace].compact
                    writer.write_object_value(nil, *composed_values) unless composed_values.empty?
                end
                ## 
                ## Gets the SubscriptionItemAdd property value. Composed type representation for type SubscriptionItemAdd
                ## @return a subscription_item_add
                ## 
                def subscription_item_add
                    return @subscription_item_add
                end
                ## 
                ## Sets the SubscriptionItemAdd property value. Composed type representation for type SubscriptionItemAdd
                ## @param value Value to set for the SubscriptionItemAdd property.
                ## @return a void
                ## 
                def subscription_item_add=(value)
                    @subscription_item_add = value
                end
                ## 
                ## Gets the SubscriptionItemRemove property value. Composed type representation for type SubscriptionItemRemove
                ## @return a subscription_item_remove
                ## 
                def subscription_item_remove
                    return @subscription_item_remove
                end
                ## 
                ## Sets the SubscriptionItemRemove property value. Composed type representation for type SubscriptionItemRemove
                ## @param value Value to set for the SubscriptionItemRemove property.
                ## @return a void
                ## 
                def subscription_item_remove=(value)
                    @subscription_item_remove = value
                end
                ## 
                ## Gets the SubscriptionItemReplace property value. Composed type representation for type SubscriptionItemReplace
                ## @return a subscription_item_replace
                ## 
                def subscription_item_replace
                    return @subscription_item_replace
                end
                ## 
                ## Sets the SubscriptionItemReplace property value. Composed type representation for type SubscriptionItemReplace
                ## @param value Value to set for the SubscriptionItemReplace property.
                ## @return a void
                ## 
                def subscription_item_replace=(value)
                    @subscription_item_replace = value
                end
            end
        end
    end
end
