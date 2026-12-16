require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class DataUsage
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The createdAt property
                @created_at
                ## 
                # The id property
                @id
                ## 
                # The inactiveAt property
                @inactive_at
                ## 
                # The meterSlug property
                @meter_slug
                ## 
                # The organisation property
                @organisation
                ## 
                # The ownerId property
                @owner_id
                ## 
                # The records property
                @records
                ## 
                # The stripeSubscriptionItemId property
                @stripe_subscription_item_id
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
                ## Instantiates a new DataUsage and sets the default values.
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
                ## @return a data_usage
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return DataUsage.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "inactiveAt" => lambda {|n| @inactive_at = n.get_object_value(lambda {|pn| Salable::SDK::Models::DataUsageInactiveAt.create_from_discriminator_value(pn) }) },
                        "meterSlug" => lambda {|n| @meter_slug = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "ownerId" => lambda {|n| @owner_id = n.get_string_value() },
                        "records" => lambda {|n| @records = n.get_object_value(lambda {|pn| Salable::SDK::Models::ApiSubscriptionPlansIdGetDataSubscriptionPlanLin.create_from_discriminator_value(pn) }) },
                        "stripeSubscriptionItemId" => lambda {|n| @stripe_subscription_item_id = n.get_object_value(lambda {|pn| Salable::SDK::Models::DataUsageStripeSubscriptionItemId.create_from_discriminator_value(pn) }) },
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
                ## Gets the inactiveAt property value. The inactiveAt property
                ## @return a data_usage_inactive_at
                ## 
                def inactive_at
                    return @inactive_at
                end
                ## 
                ## Sets the inactiveAt property value. The inactiveAt property
                ## @param value Value to set for the inactiveAt property.
                ## @return a void
                ## 
                def inactive_at=(value)
                    @inactive_at = value
                end
                ## 
                ## Gets the meterSlug property value. The meterSlug property
                ## @return a string
                ## 
                def meter_slug
                    return @meter_slug
                end
                ## 
                ## Sets the meterSlug property value. The meterSlug property
                ## @param value Value to set for the meterSlug property.
                ## @return a void
                ## 
                def meter_slug=(value)
                    @meter_slug = value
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
                ## Gets the ownerId property value. The ownerId property
                ## @return a string
                ## 
                def owner_id
                    return @owner_id
                end
                ## 
                ## Sets the ownerId property value. The ownerId property
                ## @param value Value to set for the ownerId property.
                ## @return a void
                ## 
                def owner_id=(value)
                    @owner_id = value
                end
                ## 
                ## Gets the records property value. The records property
                ## @return a api_subscription_plans_id_get_data_subscription_plan_lin
                ## 
                def records
                    return @records
                end
                ## 
                ## Sets the records property value. The records property
                ## @param value Value to set for the records property.
                ## @return a void
                ## 
                def records=(value)
                    @records = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("id", @id)
                    writer.write_object_value("inactiveAt", @inactive_at)
                    writer.write_string_value("meterSlug", @meter_slug)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_string_value("ownerId", @owner_id)
                    writer.write_object_value("records", @records)
                    writer.write_object_value("stripeSubscriptionItemId", @stripe_subscription_item_id)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the stripeSubscriptionItemId property value. The stripeSubscriptionItemId property
                ## @return a data_usage_stripe_subscription_item_id
                ## 
                def stripe_subscription_item_id
                    return @stripe_subscription_item_id
                end
                ## 
                ## Sets the stripeSubscriptionItemId property value. The stripeSubscriptionItemId property
                ## @param value Value to set for the stripeSubscriptionItemId property.
                ## @return a void
                ## 
                def stripe_subscription_item_id=(value)
                    @stripe_subscription_item_id = value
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
