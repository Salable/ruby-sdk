require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Composed type wrapper for classes ApiSubscriptionPlansIdGetDataPlanTierTagIdMember1, string
            class ApiSubscriptionPlansIdGetDataPlanTierTagId
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Composed type representation for type ApiSubscriptionPlansIdGetDataPlanTierTagIdMember1
                @api_subscription_plans_id_get_data_plan_tier_tag_id_member1
                ## 
                # Composed type representation for type string
                @string
                ## 
                ## Gets the ApiSubscriptionPlansIdGetDataPlan_tierTagIdMember1 property value. Composed type representation for type ApiSubscriptionPlansIdGetDataPlanTierTagIdMember1
                ## @return a api_subscription_plans_id_get_data_plan_tier_tag_id_member1
                ## 
                def api_subscription_plans_id_get_data_plan_tier_tag_id_member1
                    return @api_subscription_plans_id_get_data_plan_tier_tag_id_member1
                end
                ## 
                ## Sets the ApiSubscriptionPlansIdGetDataPlan_tierTagIdMember1 property value. Composed type representation for type ApiSubscriptionPlansIdGetDataPlanTierTagIdMember1
                ## @param value Value to set for the ApiSubscriptionPlansIdGetDataPlan_tierTagIdMember1 property.
                ## @return a void
                ## 
                def api_subscription_plans_id_get_data_plan_tier_tag_id_member1=(value)
                    @api_subscription_plans_id_get_data_plan_tier_tag_id_member1 = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a api_subscription_plans_id_get_data_plan_tier_tag_id
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    result = ApiSubscriptionPlansIdGetDataPlanTierTagId.new
                    val_string = parse_node.get_string_value()
                    if !val_string.nil?
                        result.string = val_string
                    else
                        result.api_subscription_plans_id_get_data_plan_tier_tag_id_member1 = ApiSubscriptionPlansIdGetDataPlanTierTagIdMember1.new
                    end
                    return result
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    if @api_subscription_plans_id_get_data_plan_tier_tag_id_member1
                        return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@api_subscription_plans_id_get_data_plan_tier_tag_id_member1)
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
                    if !@string.nil?
                        writer.write_string_value(nil, @string)
                    else
                        composed_values = [@api_subscription_plans_id_get_data_plan_tier_tag_id_member1].compact
                        writer.write_object_value(nil, *composed_values) unless composed_values.empty?
                    end
                end
                ## 
                ## Gets the string property value. Composed type representation for type string
                ## @return a string
                ## 
                def string
                    return @string
                end
                ## 
                ## Sets the string property value. Composed type representation for type string
                ## @param value Value to set for the string property.
                ## @return a void
                ## 
                def string=(value)
                    @string = value
                end
            end
        end
    end
end
