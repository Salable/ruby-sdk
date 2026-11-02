require 'date'
require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class SavePlanRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The archivedAt property
                @archived_at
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
                # The productId property
                @product_id
                ## 
                # The tierTag property
                @tier_tag
                ## 
                # The trialPeriodDays property
                @trial_period_days
                ## 
                ## Gets the archivedAt property value. The archivedAt property
                ## @return a date_time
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
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a save_plan_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return SavePlanRequestSchema.new
                end
                ## 
                ## Gets the entitlements property value. The entitlements property
                ## @return a string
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
                        "archivedAt" => lambda {|n| @archived_at = n.get_date_time_value() },
                        "entitlements" => lambda {|n| @entitlements = n.get_collection_of_primitive_values(String) },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "isActive" => lambda {|n| @is_active = n.get_boolean_value() },
                        "isPerpetual" => lambda {|n| @is_perpetual = n.get_boolean_value() },
                        "lineItems" => lambda {|n| @line_items = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::SavePlanRequestSchemaLineItems.create_from_discriminator_value(pn) }) },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "productId" => lambda {|n| @product_id = n.get_string_value() },
                        "tierTag" => lambda {|n| @tier_tag = n.get_string_value() },
                        "trialPeriodDays" => lambda {|n| @trial_period_days = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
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
                ## @return a save_plan_request_schema_line_items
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
                    writer.write_date_time_value("archivedAt", @archived_at)
                    writer.write_collection_of_primitive_values("entitlements", @entitlements)
                    writer.write_string_value("id", @id)
                    writer.write_boolean_value("isActive", @is_active)
                    writer.write_boolean_value("isPerpetual", @is_perpetual)
                    writer.write_collection_of_object_values("lineItems", @line_items)
                    writer.write_string_value("name", @name)
                    writer.write_string_value("productId", @product_id)
                    writer.write_string_value("tierTag", @tier_tag)
                    writer.write_object_value("trialPeriodDays", @trial_period_days)
                end
                ## 
                ## Gets the tierTag property value. The tierTag property
                ## @return a string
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
                ## Gets the trialPeriodDays property value. The trialPeriodDays property
                ## @return a double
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
            end
        end
    end
end
