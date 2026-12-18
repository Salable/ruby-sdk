require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class UpdateSubscriptionPlanSeatsRequestSchema
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # Controls how Stripe handles proration when the seat quantity changes mid-billing-period. One of `always_invoice`, `create_prorations`, `none`.
                @proration
                ## 
                # The new seat quantity. Must be within the line item's minimum and maximum allowed quantities, and cannot be less than the number of current grantees on the group.
                @quantity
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
                ## Instantiates a new UpdateSubscriptionPlanSeatsRequestSchema and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_subscription_plan_seats_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UpdateSubscriptionPlanSeatsRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "proration" => lambda {|n| @proration = n.get_enum_value(Salable::SDK::Models::UpdateSubscriptionPlanSeatsRequestSchemaProration) },
                        "quantity" => lambda {|n| @quantity = n.get_float_value() },
                    }
                end
                ## 
                ## Gets the proration property value. Controls how Stripe handles proration when the seat quantity changes mid-billing-period. One of `always_invoice`, `create_prorations`, `none`.
                ## @return a update_subscription_plan_seats_request_schema_proration
                ## 
                def proration
                    return @proration
                end
                ## 
                ## Sets the proration property value. Controls how Stripe handles proration when the seat quantity changes mid-billing-period. One of `always_invoice`, `create_prorations`, `none`.
                ## @param value Value to set for the proration property.
                ## @return a void
                ## 
                def proration=(value)
                    @proration = value
                end
                ## 
                ## Gets the quantity property value. The new seat quantity. Must be within the line item's minimum and maximum allowed quantities, and cannot be less than the number of current grantees on the group.
                ## @return a double
                ## 
                def quantity
                    return @quantity
                end
                ## 
                ## Sets the quantity property value. The new seat quantity. Must be within the line item's minimum and maximum allowed quantities, and cannot be less than the number of current grantees on the group.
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
                    writer.write_float_value("quantity", @quantity)
                    writer.write_additional_data(@additional_data)
                end
            end
        end
    end
end
