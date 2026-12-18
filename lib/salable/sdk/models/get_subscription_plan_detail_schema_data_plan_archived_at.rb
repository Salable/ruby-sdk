require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Composed type wrapper for classes GetSubscriptionPlanDetailSchemaDataPlanArchivedAtMember1, string
            class GetSubscriptionPlanDetailSchemaDataPlanArchivedAt
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Composed type representation for type GetSubscriptionPlanDetailSchemaDataPlanArchivedAtMember1
                @get_subscription_plan_detail_schema_data_plan_archived_at_member1
                ## 
                # Composed type representation for type string
                @string
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a get_subscription_plan_detail_schema_data_plan_archived_at
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    result = GetSubscriptionPlanDetailSchemaDataPlanArchivedAt.new
                    val_string = parse_node.get_string_value()
                    if !val_string.nil?
                        result.string = val_string
                    else
                        result.get_subscription_plan_detail_schema_data_plan_archived_at_member1 = GetSubscriptionPlanDetailSchemaDataPlanArchivedAtMember1.new
                    end
                    return result
                end
                ## 
                ## Gets the GetSubscriptionPlanDetailSchemaDataPlan_archivedAtMember1 property value. Composed type representation for type GetSubscriptionPlanDetailSchemaDataPlanArchivedAtMember1
                ## @return a get_subscription_plan_detail_schema_data_plan_archived_at_member1
                ## 
                def get_subscription_plan_detail_schema_data_plan_archived_at_member1
                    return @get_subscription_plan_detail_schema_data_plan_archived_at_member1
                end
                ## 
                ## Sets the GetSubscriptionPlanDetailSchemaDataPlan_archivedAtMember1 property value. Composed type representation for type GetSubscriptionPlanDetailSchemaDataPlanArchivedAtMember1
                ## @param value Value to set for the GetSubscriptionPlanDetailSchemaDataPlan_archivedAtMember1 property.
                ## @return a void
                ## 
                def get_subscription_plan_detail_schema_data_plan_archived_at_member1=(value)
                    @get_subscription_plan_detail_schema_data_plan_archived_at_member1 = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    if @get_subscription_plan_detail_schema_data_plan_archived_at_member1
                        return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@get_subscription_plan_detail_schema_data_plan_archived_at_member1)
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
                        composed_values = [@get_subscription_plan_detail_schema_data_plan_archived_at_member1].compact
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
