require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class UpdateSubscriptionPlanLineItemSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Controls how Stripe handles proration when the quantity changes mid-billing-period. One of `always_invoice`, `create_prorations`, `none`.
                @proration
                ## 
                # The new quantity for this subscription plan line item. Must be within the line item's minimum and maximum allowed quantities, and cannot be less than the number of current grantees on the attached group.
                @quantity
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_subscription_plan_line_item_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UpdateSubscriptionPlanLineItemSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "proration" => lambda {|n| @proration = n.get_enum_value(Salable::SDK::Models::UpdateSubscriptionPlanLineItemSchemaProration) },
                        "quantity" => lambda {|n| @quantity = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                    }
                end
                ## 
                ## Gets the proration property value. Controls how Stripe handles proration when the quantity changes mid-billing-period. One of `always_invoice`, `create_prorations`, `none`.
                ## @return a update_subscription_plan_line_item_schema_proration
                ## 
                def proration
                    return @proration
                end
                ## 
                ## Sets the proration property value. Controls how Stripe handles proration when the quantity changes mid-billing-period. One of `always_invoice`, `create_prorations`, `none`.
                ## @param value Value to set for the proration property.
                ## @return a void
                ## 
                def proration=(value)
                    @proration = value
                end
                ## 
                ## Gets the quantity property value. The new quantity for this subscription plan line item. Must be within the line item's minimum and maximum allowed quantities, and cannot be less than the number of current grantees on the attached group.
                ## @return a double
                ## 
                def quantity
                    return @quantity
                end
                ## 
                ## Sets the quantity property value. The new quantity for this subscription plan line item. Must be within the line item's minimum and maximum allowed quantities, and cannot be less than the number of current grantees on the attached group.
                ## @param value Value to set for the quantity property.
                ## @return a void
                ## 
                def quantity=(value)
                    @quantity = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_enum_value("proration", @proration)
                    writer.write_object_value("quantity", @quantity)
                end
            end
        end
    end
end
