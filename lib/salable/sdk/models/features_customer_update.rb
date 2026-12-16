require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Enables a customer to update their personal information.
            class FeaturesCustomerUpdate
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The customer fields that can be updated. Accepted values: `name`, `email`, `address`, `phone`, `shipping`.
                @allowed_updates
                ## 
                # Whether to enable this feature in the portal.
                @enabled
                ## 
                ## Gets the allowedUpdates property value. The customer fields that can be updated. Accepted values: `name`, `email`, `address`, `phone`, `shipping`.
                ## @return a features_customer_update_allowed_updates
                ## 
                def allowed_updates
                    return @allowed_updates
                end
                ## 
                ## Sets the allowedUpdates property value. The customer fields that can be updated. Accepted values: `name`, `email`, `address`, `phone`, `shipping`.
                ## @param value Value to set for the allowedUpdates property.
                ## @return a void
                ## 
                def allowed_updates=(value)
                    @allowed_updates = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a features_customer_update
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return FeaturesCustomerUpdate.new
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
                        "allowedUpdates" => lambda {|n| @allowed_updates = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::FeaturesCustomerUpdateAllowedUpdates.create_from_discriminator_value(pn) }) },
                        "enabled" => lambda {|n| @enabled = n.get_boolean_value() },
                    }
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_collection_of_object_values("allowedUpdates", @allowed_updates)
                    writer.write_boolean_value("enabled", @enabled)
                end
            end
        end
    end
end
