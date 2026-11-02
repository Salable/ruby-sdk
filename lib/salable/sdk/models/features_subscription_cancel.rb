require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Enables a customer to cancel their subscription.
            class FeaturesSubscriptionCancel
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Whether to enable this feature in the portal.
                @enabled
                ## 
                # `now` cancels the subscription immediately. `end` schedules cancellation at the end of the current billing period.
                @when_escaped
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a features_subscription_cancel
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return FeaturesSubscriptionCancel.new
                end
                ## 
                ## Gets the enabled property value. Whether to enable this feature in the portal.
                ## @return a boolean
                ## 
                def enabled
                    return @enabled
                end
                ## 
                ## Sets the enabled property value. Whether to enable this feature in the portal.
                ## @param value Value to set for the enabled property.
                ## @return a void
                ## 
                def enabled=(value)
                    @enabled = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "enabled" => lambda {|n| @enabled = n.get_boolean_value() },
                        "when" => lambda {|n| @when_escaped = n.get_enum_value(Salable::SDK::Models::FeaturesSubscriptionCancelWhen) },
                    }
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_boolean_value("enabled", @enabled)
                    writer.write_enum_value("when", @when_escaped)
                end
                ## 
                ## Gets the when property value. `now` cancels the subscription immediately. `end` schedules cancellation at the end of the current billing period.
                ## @return a features_subscription_cancel_when
                ## 
                def when_escaped
                    return @when_escaped
                end
                ## 
                ## Sets the when property value. `now` cancels the subscription immediately. `end` schedules cancellation at the end of the current billing period.
                ## @param value Value to set for the when property.
                ## @return a void
                ## 
                def when_escaped=(value)
                    @when_escaped = value
                end
            end
        end
    end
end
