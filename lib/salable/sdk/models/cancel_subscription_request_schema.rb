require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CancelSubscriptionRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Whether Stripe should create a prorated refund when the subscription is canceled. Defaults to true when omitted. Not applicable for Salable Only and Perpetual Subscriptions.
                @prorate
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a cancel_subscription_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CancelSubscriptionRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "prorate" => lambda {|n| @prorate = n.get_boolean_value() },
                    }
                end
                ## 
                ## Gets the prorate property value. Whether Stripe should create a prorated refund when the subscription is canceled. Defaults to true when omitted. Not applicable for Salable Only and Perpetual Subscriptions.
                ## @return a boolean
                ## 
                def prorate
                    return @prorate
                end
                ## 
                ## Sets the prorate property value. Whether Stripe should create a prorated refund when the subscription is canceled. Defaults to true when omitted. Not applicable for Salable Only and Perpetual Subscriptions.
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
                    writer.write_boolean_value("prorate", @prorate)
                end
            end
        end
    end
end
