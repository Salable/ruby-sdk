require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class UpdateSubscriptionItemsRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The list of plan changes to apply to the subscription. Maximum of 100 items per request.
                @items
                ## 
                # Controls how Stripe handles proration when items change mid-billing-period. Required for paid subscriptions; not applicable to Salable-only subscriptions. One of `always_invoice`, `create_prorations`, `none`.
                @proration
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_subscription_items_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UpdateSubscriptionItemsRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "items" => lambda {|n| @items = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::UpdateSubscriptionItemsRequestSchemaItems.create_from_discriminator_value(pn) }) },
                        "proration" => lambda {|n| @proration = n.get_enum_value(Salable::SDK::Models::UpdateSubscriptionItemsRequestSchemaProration) },
                    }
                end
                ## 
                ## Gets the items property value. The list of plan changes to apply to the subscription. Maximum of 100 items per request.
                ## @return a update_subscription_items_request_schema_items
                ## 
                def items
                    return @items
                end
                ## 
                ## Sets the items property value. The list of plan changes to apply to the subscription. Maximum of 100 items per request.
                ## @param value Value to set for the items property.
                ## @return a void
                ## 
                def items=(value)
                    @items = value
                end
                ## 
                ## Gets the proration property value. Controls how Stripe handles proration when items change mid-billing-period. Required for paid subscriptions; not applicable to Salable-only subscriptions. One of `always_invoice`, `create_prorations`, `none`.
                ## @return a update_subscription_items_request_schema_proration
                ## 
                def proration
                    return @proration
                end
                ## 
                ## Sets the proration property value. Controls how Stripe handles proration when items change mid-billing-period. Required for paid subscriptions; not applicable to Salable-only subscriptions. One of `always_invoice`, `create_prorations`, `none`.
                ## @param value Value to set for the proration property.
                ## @return a void
                ## 
                def proration=(value)
                    @proration = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_collection_of_object_values("items", @items)
                    writer.write_enum_value("proration", @proration)
                end
            end
        end
    end
end
