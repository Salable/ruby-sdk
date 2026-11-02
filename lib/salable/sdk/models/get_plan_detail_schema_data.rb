require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetPlanDetailSchemaData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The archivedAt property
                @archived_at
                ## 
                # The createdAt property
                @created_at
                ## 
                # The entitlements property
                @entitlements
                ## 
                # The id property
                @id
                ## 
                # The isActive property
                @is_active
                ## 
                # The isPerpetual property
                @is_perpetual
                ## 
                # The lineItems property
                @line_items
                ## 
                # The name property
                @name
                ## 
                # The organisation property
                @organisation
                ## 
                # The product property
                @product
                ## 
                # The productId property
                @product_id
                ## 
                # The subscriptionPlans property
                @subscription_plans
                ## 
                # The tierTag property
                @tier_tag
                ## 
                # The tierTagId property
                @tier_tag_id
                ## 
                # The trialPeriodDays property
                @trial_period_days
                ## 
                # The updatedAt property
                @updated_at
                ## 
                ## Gets the AdditionalData property value. Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                ## @return a i_dictionary
                ## 
                def additional_data
                    return @additional_data
                end
                ## 
                ## Sets the AdditionalData property value. Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                ## @param value Value to set for the AdditionalData property.
                ## @return a void
                ## 
                def additional_data=(value)
                    @additional_data = value
                end
                ## 
                ## Gets the archivedAt property value. The archivedAt property
                ## @return a string
                ## 
                def archived_at
                    return @archived_at
                end
                ## 
                ## Sets the archivedAt property value. The archivedAt property
                ## @param value Value to set for the archivedAt property.
                ## @return a void
                ## 
                def archived_at=(value)
                    @archived_at = value
                end
                ## 
                ## Instantiates a new GetPlanDetailSchemaData and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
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
                ## @return a get_plan_detail_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetPlanDetailSchemaData.new
                end
                ## 
                ## Gets the entitlements property value. The entitlements property
                ## @return a get_plan_detail_schema_data_entitlements_list
                ## 
                def entitlements
                    return @entitlements
                end
                ## 
                ## Sets the entitlements property value. The entitlements property
                ## @param value Value to set for the entitlements property.
                ## @return a void
                ## 
                def entitlements=(value)
                    @entitlements = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "archivedAt" => lambda {|n| @archived_at = n.get_string_value() },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "entitlements" => lambda {|n| @entitlements = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetPlanDetailSchemaDataEntitlementsList.create_from_discriminator_value(pn) }) },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "isActive" => lambda {|n| @is_active = n.get_boolean_value() },
                        "isPerpetual" => lambda {|n| @is_perpetual = n.get_boolean_value() },
                        "lineItems" => lambda {|n| @line_items = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetPlanDetailSchemaDataLineItemsList.create_from_discriminator_value(pn) }) },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "product" => lambda {|n| @product = n.get_object_value(lambda {|pn| Salable::SDK::Models::DataProduct.create_from_discriminator_value(pn) }) },
                        "productId" => lambda {|n| @product_id = n.get_string_value() },
                        "subscriptionPlans" => lambda {|n| @subscription_plans = n.get_object_value(lambda {|pn| Salable::SDK::Models::SubscriptionPlansList.create_from_discriminator_value(pn) }) },
                        "tierTag" => lambda {|n| @tier_tag = n.get_object_value(lambda {|pn| Salable::SDK::Models::DataTierTag.create_from_discriminator_value(pn) }) },
                        "tierTagId" => lambda {|n| @tier_tag_id = n.get_string_value() },
                        "trialPeriodDays" => lambda {|n| @trial_period_days = n.get_number_value() },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the id property value. The id property
                ## @return a string
                ## 
                def id
                    return @id
                end
                ## 
                ## Sets the id property value. The id property
                ## @param value Value to set for the id property.
                ## @return a void
                ## 
                def id=(value)
                    @id = value
                end
                ## 
                ## Gets the isActive property value. The isActive property
                ## @return a boolean
                ## 
                def is_active
                    return @is_active
                end
                ## 
                ## Sets the isActive property value. The isActive property
                ## @param value Value to set for the isActive property.
                ## @return a void
                ## 
                def is_active=(value)
                    @is_active = value
                end
                ## 
                ## Gets the isPerpetual property value. The isPerpetual property
                ## @return a boolean
                ## 
                def is_perpetual
                    return @is_perpetual
                end
                ## 
                ## Sets the isPerpetual property value. The isPerpetual property
                ## @param value Value to set for the isPerpetual property.
                ## @return a void
                ## 
                def is_perpetual=(value)
                    @is_perpetual = value
                end
                ## 
                ## Gets the lineItems property value. The lineItems property
                ## @return a get_plan_detail_schema_data_line_items_list
                ## 
                def line_items
                    return @line_items
                end
                ## 
                ## Sets the lineItems property value. The lineItems property
                ## @param value Value to set for the lineItems property.
                ## @return a void
                ## 
                def line_items=(value)
                    @line_items = value
                end
                ## 
                ## Gets the name property value. The name property
                ## @return a string
                ## 
                def name
                    return @name
                end
                ## 
                ## Sets the name property value. The name property
                ## @param value Value to set for the name property.
                ## @return a void
                ## 
                def name=(value)
                    @name = value
                end
                ## 
                ## Gets the organisation property value. The organisation property
                ## @return a string
                ## 
                def organisation
                    return @organisation
                end
                ## 
                ## Sets the organisation property value. The organisation property
                ## @param value Value to set for the organisation property.
                ## @return a void
                ## 
                def organisation=(value)
                    @organisation = value
                end
                ## 
                ## Gets the product property value. The product property
                ## @return a data_product
                ## 
                def product
                    return @product
                end
                ## 
                ## Sets the product property value. The product property
                ## @param value Value to set for the product property.
                ## @return a void
                ## 
                def product=(value)
                    @product = value
                end
                ## 
                ## Gets the productId property value. The productId property
                ## @return a string
                ## 
                def product_id
                    return @product_id
                end
                ## 
                ## Sets the productId property value. The productId property
                ## @param value Value to set for the productId property.
                ## @return a void
                ## 
                def product_id=(value)
                    @product_id = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("archivedAt", @archived_at)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_object_value("entitlements", @entitlements)
                    writer.write_string_value("id", @id)
                    writer.write_boolean_value("isActive", @is_active)
                    writer.write_boolean_value("isPerpetual", @is_perpetual)
                    writer.write_object_value("lineItems", @line_items)
                    writer.write_string_value("name", @name)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_object_value("product", @product)
                    writer.write_string_value("productId", @product_id)
                    writer.write_object_value("subscriptionPlans", @subscription_plans)
                    writer.write_object_value("tierTag", @tier_tag)
                    writer.write_string_value("tierTagId", @tier_tag_id)
                    writer.write_number_value("trialPeriodDays", @trial_period_days)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the subscriptionPlans property value. The subscriptionPlans property
                ## @return a subscription_plans_list
                ## 
                def subscription_plans
                    return @subscription_plans
                end
                ## 
                ## Sets the subscriptionPlans property value. The subscriptionPlans property
                ## @param value Value to set for the subscriptionPlans property.
                ## @return a void
                ## 
                def subscription_plans=(value)
                    @subscription_plans = value
                end
                ## 
                ## Gets the tierTag property value. The tierTag property
                ## @return a data_tier_tag
                ## 
                def tier_tag
                    return @tier_tag
                end
                ## 
                ## Sets the tierTag property value. The tierTag property
                ## @param value Value to set for the tierTag property.
                ## @return a void
                ## 
                def tier_tag=(value)
                    @tier_tag = value
                end
                ## 
                ## Gets the tierTagId property value. The tierTagId property
                ## @return a string
                ## 
                def tier_tag_id
                    return @tier_tag_id
                end
                ## 
                ## Sets the tierTagId property value. The tierTagId property
                ## @param value Value to set for the tierTagId property.
                ## @return a void
                ## 
                def tier_tag_id=(value)
                    @tier_tag_id = value
                end
                ## 
                ## Gets the trialPeriodDays property value. The trialPeriodDays property
                ## @return a integer
                ## 
                def trial_period_days
                    return @trial_period_days
                end
                ## 
                ## Sets the trialPeriodDays property value. The trialPeriodDays property
                ## @param value Value to set for the trialPeriodDays property.
                ## @return a void
                ## 
                def trial_period_days=(value)
                    @trial_period_days = value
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
