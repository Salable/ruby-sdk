require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Composed type wrapper for classes UpdateSubscriptionItemsRequestSchemaAdd, UpdateSubscriptionItemsRequestSchemaRemove, UpdateSubscriptionItemsRequestSchemaReplace
            class UpdateSubscriptionItemsRequestSchemaItems
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Composed type representation for type UpdateSubscriptionItemsRequestSchemaAdd
                @update_subscription_items_request_schema_add
                ## 
                # Composed type representation for type UpdateSubscriptionItemsRequestSchemaRemove
                @update_subscription_items_request_schema_remove
                ## 
                # Composed type representation for type UpdateSubscriptionItemsRequestSchemaReplace
                @update_subscription_items_request_schema_replace
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_subscription_items_request_schema_items
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    result = UpdateSubscriptionItemsRequestSchemaItems.new
                    result.update_subscription_items_request_schema_add = UpdateSubscriptionItemsRequestSchemaAdd.new
                    result.update_subscription_items_request_schema_remove = UpdateSubscriptionItemsRequestSchemaRemove.new
                    result.update_subscription_items_request_schema_replace = UpdateSubscriptionItemsRequestSchemaReplace.new
                    return result
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    if @update_subscription_items_request_schema_add || @update_subscription_items_request_schema_remove || @update_subscription_items_request_schema_replace
                        return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@update_subscription_items_request_schema_add, @update_subscription_items_request_schema_remove, @update_subscription_items_request_schema_replace)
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
                    composed_values = [@update_subscription_items_request_schema_add, @update_subscription_items_request_schema_remove, @update_subscription_items_request_schema_replace].compact
                    writer.write_object_value(nil, *composed_values) unless composed_values.empty?
                end
                ## 
                ## Gets the UpdateSubscriptionItemsRequestSchemaAdd property value. Composed type representation for type UpdateSubscriptionItemsRequestSchemaAdd
                ## @return a update_subscription_items_request_schema_add
                ## 
                def update_subscription_items_request_schema_add
                    return @update_subscription_items_request_schema_add
                end
                ## 
                ## Sets the UpdateSubscriptionItemsRequestSchemaAdd property value. Composed type representation for type UpdateSubscriptionItemsRequestSchemaAdd
                ## @param value Value to set for the UpdateSubscriptionItemsRequestSchemaAdd property.
                ## @return a void
                ## 
                def update_subscription_items_request_schema_add=(value)
                    @update_subscription_items_request_schema_add = value
                end
                ## 
                ## Gets the UpdateSubscriptionItemsRequestSchemaRemove property value. Composed type representation for type UpdateSubscriptionItemsRequestSchemaRemove
                ## @return a update_subscription_items_request_schema_remove
                ## 
                def update_subscription_items_request_schema_remove
                    return @update_subscription_items_request_schema_remove
                end
                ## 
                ## Sets the UpdateSubscriptionItemsRequestSchemaRemove property value. Composed type representation for type UpdateSubscriptionItemsRequestSchemaRemove
                ## @param value Value to set for the UpdateSubscriptionItemsRequestSchemaRemove property.
                ## @return a void
                ## 
                def update_subscription_items_request_schema_remove=(value)
                    @update_subscription_items_request_schema_remove = value
                end
                ## 
                ## Gets the UpdateSubscriptionItemsRequestSchemaReplace property value. Composed type representation for type UpdateSubscriptionItemsRequestSchemaReplace
                ## @return a update_subscription_items_request_schema_replace
                ## 
                def update_subscription_items_request_schema_replace
                    return @update_subscription_items_request_schema_replace
                end
                ## 
                ## Sets the UpdateSubscriptionItemsRequestSchemaReplace property value. Composed type representation for type UpdateSubscriptionItemsRequestSchemaReplace
                ## @param value Value to set for the UpdateSubscriptionItemsRequestSchemaReplace property.
                ## @return a void
                ## 
                def update_subscription_items_request_schema_replace=(value)
                    @update_subscription_items_request_schema_replace = value
                end
            end
        end
    end
end
