require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Composed type wrapper for classes number, SubscriptionPlanWithEntitlementsTrialPeriodDaysMember1
            class SubscriptionPlanWithEntitlementsTrialPeriodDays
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Composed type representation for type number
                @integer
                ## 
                # Composed type representation for type SubscriptionPlanWithEntitlementsTrialPeriodDaysMember1
                @subscription_plan_with_entitlements_trial_period_days_member1
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a subscription_plan_with_entitlements_trial_period_days
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    result = SubscriptionPlanWithEntitlementsTrialPeriodDays.new
                    val_integer = parse_node.get_number_value()
                    if !val_integer.nil?
                        result.integer = val_integer
                    else
                        result.subscription_plan_with_entitlements_trial_period_days_member1 = SubscriptionPlanWithEntitlementsTrialPeriodDaysMember1.new
                    end
                    return result
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    if @subscription_plan_with_entitlements_trial_period_days_member1
                        return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@subscription_plan_with_entitlements_trial_period_days_member1)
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
                        composed_values = [@subscription_plan_with_entitlements_trial_period_days_member1].compact
                        writer.write_object_value(nil, *composed_values) unless composed_values.empty?
                    end
                end
                ## 
                ## Gets the SubscriptionPlanWithEntitlements_trialPeriodDaysMember1 property value. Composed type representation for type SubscriptionPlanWithEntitlementsTrialPeriodDaysMember1
                ## @return a subscription_plan_with_entitlements_trial_period_days_member1
                ## 
                def subscription_plan_with_entitlements_trial_period_days_member1
                    return @subscription_plan_with_entitlements_trial_period_days_member1
                end
                ## 
                ## Sets the SubscriptionPlanWithEntitlements_trialPeriodDaysMember1 property value. Composed type representation for type SubscriptionPlanWithEntitlementsTrialPeriodDaysMember1
                ## @param value Value to set for the SubscriptionPlanWithEntitlements_trialPeriodDaysMember1 property.
                ## @return a void
                ## 
                def subscription_plan_with_entitlements_trial_period_days_member1=(value)
                    @subscription_plan_with_entitlements_trial_period_days_member1 = value
                end
            end
        end
    end
end
