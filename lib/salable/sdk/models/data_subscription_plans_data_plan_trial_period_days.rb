require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Composed type wrapper for classes DataSubscriptionPlansDataPlanTrialPeriodDaysMember1, number
            class DataSubscriptionPlansDataPlanTrialPeriodDays
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Composed type representation for type DataSubscriptionPlansDataPlanTrialPeriodDaysMember1
                @data_subscription_plans_data_plan_trial_period_days_member1
                ## 
                # Composed type representation for type number
                @integer
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a data_subscription_plans_data_plan_trial_period_days
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    result = DataSubscriptionPlansDataPlanTrialPeriodDays.new
                    val_integer = parse_node.get_number_value()
                    if !val_integer.nil?
                        result.integer = val_integer
                    else
                        result.data_subscription_plans_data_plan_trial_period_days_member1 = DataSubscriptionPlansDataPlanTrialPeriodDaysMember1.new
                    end
                    return result
                end
                ## 
                ## Gets the DataSubscriptionPlansDataPlan_trialPeriodDaysMember1 property value. Composed type representation for type DataSubscriptionPlansDataPlanTrialPeriodDaysMember1
                ## @return a data_subscription_plans_data_plan_trial_period_days_member1
                ## 
                def data_subscription_plans_data_plan_trial_period_days_member1
                    return @data_subscription_plans_data_plan_trial_period_days_member1
                end
                ## 
                ## Sets the DataSubscriptionPlansDataPlan_trialPeriodDaysMember1 property value. Composed type representation for type DataSubscriptionPlansDataPlanTrialPeriodDaysMember1
                ## @param value Value to set for the DataSubscriptionPlansDataPlan_trialPeriodDaysMember1 property.
                ## @return a void
                ## 
                def data_subscription_plans_data_plan_trial_period_days_member1=(value)
                    @data_subscription_plans_data_plan_trial_period_days_member1 = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    if @data_subscription_plans_data_plan_trial_period_days_member1
                        return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@data_subscription_plans_data_plan_trial_period_days_member1)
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
                        composed_values = [@data_subscription_plans_data_plan_trial_period_days_member1].compact
                        writer.write_object_value(nil, *composed_values) unless composed_values.empty?
                    end
                end
            end
        end
    end
end
