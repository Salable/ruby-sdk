require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class SalableSubscriptionPlanInput
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # A grantee is any entity that receives access to features or entitlements through a Subscription. These can represent users, teams, projects, boards, workspaces, or any other entity in your application that needs feature access.
                @grantee
                ## 
                # Per-line-item quantity overrides, keyed by line item slug. Only applicable to non-metered line items with a maxQuantity more than 1.
                @metadata
                ## 
                # The ID of the plan to subscribe to.
                @plan_id
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a salable_subscription_plan_input
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return SalableSubscriptionPlanInput.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "grantee" => lambda {|n| @grantee = n.get_string_value() },
                        "metadata" => lambda {|n| @metadata = n.get_object_value(lambda {|pn| Salable::SDK::Models::Metadata.create_from_discriminator_value(pn) }) },
                        "planId" => lambda {|n| @plan_id = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the grantee property value. A grantee is any entity that receives access to features or entitlements through a Subscription. These can represent users, teams, projects, boards, workspaces, or any other entity in your application that needs feature access.
                ## @return a string
                ## 
                def grantee
                    return @grantee
                end
                ## 
                ## Sets the grantee property value. A grantee is any entity that receives access to features or entitlements through a Subscription. These can represent users, teams, projects, boards, workspaces, or any other entity in your application that needs feature access.
                ## @param value Value to set for the grantee property.
                ## @return a void
                ## 
                def grantee=(value)
                    @grantee = value
                end
                ## 
                ## Gets the metadata property value. Per-line-item quantity overrides, keyed by line item slug. Only applicable to non-metered line items with a maxQuantity more than 1.
                ## @return a metadata
                ## 
                def metadata
                    return @metadata
                end
                ## 
                ## Sets the metadata property value. Per-line-item quantity overrides, keyed by line item slug. Only applicable to non-metered line items with a maxQuantity more than 1.
                ## @param value Value to set for the metadata property.
                ## @return a void
                ## 
                def metadata=(value)
                    @metadata = value
                end
                ## 
                ## Gets the planId property value. The ID of the plan to subscribe to.
                ## @return a string
                ## 
                def plan_id
                    return @plan_id
                end
                ## 
                ## Sets the planId property value. The ID of the plan to subscribe to.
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
                    writer.write_string_value("grantee", @grantee)
                    writer.write_object_value("metadata", @metadata)
                    writer.write_string_value("planId", @plan_id)
                end
            end
        end
    end
end
