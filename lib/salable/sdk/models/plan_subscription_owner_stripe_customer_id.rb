require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Composed type wrapper for classes PlanSubscriptionOwnerStripeCustomerIdMember1, string
            class PlanSubscriptionOwnerStripeCustomerId
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Composed type representation for type PlanSubscriptionOwnerStripeCustomerIdMember1
                @plan_subscription_owner_stripe_customer_id_member1
                ## 
                # Composed type representation for type string
                @string
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a plan_subscription_owner_stripe_customer_id
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    result = PlanSubscriptionOwnerStripeCustomerId.new
                    val_string = parse_node.get_string_value()
                    if !val_string.nil?
                        result.string = val_string
                    else
                        result.plan_subscription_owner_stripe_customer_id_member1 = PlanSubscriptionOwnerStripeCustomerIdMember1.new
                    end
                    return result
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    if @plan_subscription_owner_stripe_customer_id_member1
                        return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@plan_subscription_owner_stripe_customer_id_member1)
                    end
                    return {}
                end
                ## 
                ## Gets the PlanSubscriptionOwner_stripeCustomerIdMember1 property value. Composed type representation for type PlanSubscriptionOwnerStripeCustomerIdMember1
                ## @return a plan_subscription_owner_stripe_customer_id_member1
                ## 
                def plan_subscription_owner_stripe_customer_id_member1
                    return @plan_subscription_owner_stripe_customer_id_member1
                end
                ## 
                ## Sets the PlanSubscriptionOwner_stripeCustomerIdMember1 property value. Composed type representation for type PlanSubscriptionOwnerStripeCustomerIdMember1
                ## @param value Value to set for the PlanSubscriptionOwner_stripeCustomerIdMember1 property.
                ## @return a void
                ## 
                def plan_subscription_owner_stripe_customer_id_member1=(value)
                    @plan_subscription_owner_stripe_customer_id_member1 = value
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
                        composed_values = [@plan_subscription_owner_stripe_customer_id_member1].compact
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
