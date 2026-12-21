require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class EntitlementPlan
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The createdAt property
                @created_at
                ## 
                # The entitlementId property
                @entitlement_id
                ## 
                # The planId property
                @plan_id
                ## 
                # The updatedAt property
                @updated_at
                ## 
                ## Gets the createdAt property value. The createdAt property
                ## @return a string
                ## 
                def created_at
                    return @created_at
                end
                ## 
                ## Sets the createdAt property value. The createdAt property
                ## @param value Value to set for the createdAt property.
                ## @return a void
                ## 
                def created_at=(value)
                    @created_at = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a entitlement_plan
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return EntitlementPlan.new
                end
                ## 
                ## Gets the entitlementId property value. The entitlementId property
                ## @return a string
                ## 
                def entitlement_id
                    return @entitlement_id
                end
                ## 
                ## Sets the entitlementId property value. The entitlementId property
                ## @param value Value to set for the entitlementId property.
                ## @return a void
                ## 
                def entitlement_id=(value)
                    @entitlement_id = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "entitlementId" => lambda {|n| @entitlement_id = n.get_string_value() },
                        "planId" => lambda {|n| @plan_id = n.get_string_value() },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the planId property value. The planId property
                ## @return a string
                ## 
                def plan_id
                    return @plan_id
                end
                ## 
                ## Sets the planId property value. The planId property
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
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("entitlementId", @entitlement_id)
                    writer.write_string_value("planId", @plan_id)
                    writer.write_string_value("updatedAt", @updated_at)
                end
                ## 
                ## Gets the updatedAt property value. The updatedAt property
                ## @return a string
                ## 
                def updated_at
                    return @updated_at
                end
                ## 
                ## Sets the updatedAt property value. The updatedAt property
                ## @param value Value to set for the updatedAt property.
                ## @return a void
                ## 
                def updated_at=(value)
                    @updated_at = value
                end
            end
        end
    end
end
