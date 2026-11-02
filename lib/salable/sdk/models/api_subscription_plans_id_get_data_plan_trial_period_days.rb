require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Composed type wrapper for classes ApiSubscriptionPlansIdGetDataPlanTrialPeriodDaysMember1, number
            class ApiSubscriptionPlansIdGetDataPlanTrialPeriodDays
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Composed type representation for type ApiSubscriptionPlansIdGetDataPlanTrialPeriodDaysMember1
                @api_subscription_plans_id_get_data_plan_trial_period_days_member1
                ## 
                # Composed type representation for type number
                @integer
                ## 
                ## Gets the ApiSubscriptionPlansIdGetDataPlan_trialPeriodDaysMember1 property value. Composed type representation for type ApiSubscriptionPlansIdGetDataPlanTrialPeriodDaysMember1
                ## @return a api_subscription_plans_id_get_data_plan_trial_period_days_member1
                ## 
                def api_subscription_plans_id_get_data_plan_trial_period_days_member1
                    return @api_subscription_plans_id_get_data_plan_trial_period_days_member1
                end
                ## 
                ## Sets the ApiSubscriptionPlansIdGetDataPlan_trialPeriodDaysMember1 property value. Composed type representation for type ApiSubscriptionPlansIdGetDataPlanTrialPeriodDaysMember1
                ## @param value Value to set for the ApiSubscriptionPlansIdGetDataPlan_trialPeriodDaysMember1 property.
                ## @return a void
                ## 
                def api_subscription_plans_id_get_data_plan_trial_period_days_member1=(value)
                    @api_subscription_plans_id_get_data_plan_trial_period_days_member1 = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a api_subscription_plans_id_get_data_plan_trial_period_days
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    result = ApiSubscriptionPlansIdGetDataPlanTrialPeriodDays.new
                    val_integer = parse_node.get_number_value()
                    if !val_integer.nil?
                        result.integer = val_integer
                    else
                        result.api_subscription_plans_id_get_data_plan_trial_period_days_member1 = ApiSubscriptionPlansIdGetDataPlanTrialPeriodDaysMember1.new
                    end
                    return result
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    if @api_subscription_plans_id_get_data_plan_trial_period_days_member1
                        return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@api_subscription_plans_id_get_data_plan_trial_period_days_member1)
                    end
                    return {}
                end
                ## 
                ## Gets the integer property value. Composed type representation for type number
                ## @return a integer
                ## 
                def integer
                    return @integer
                end
                ## 
                ## Sets the integer property value. Composed type representation for type number
                ## @param value Value to set for the integer property.
                ## @return a void
                ## 
                def integer=(value)
                    @integer = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    if !@integer.nil?
                        writer.write_number_value(nil, @integer)
                    else
                        composed_values = [@api_subscription_plans_id_get_data_plan_trial_period_days_member1].compact
                        writer.write_object_value(nil, *composed_values) unless composed_values.empty?
                    end
                end
            end
        end
    end
end
