require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class LineItemPricesDataCurrencyOptionsData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The createdAt property
                @created_at
                ## 
                # The currency property
                @currency
                ## 
                # The id property
                @id
                ## 
                # The isDefault property
                @is_default
                ## 
                # The organisation property
                @organisation
                ## 
                # The priceId property
                @price_id
                ## 
                # The tiers property
                @tiers
                ## 
                # The unitAmount property
                @unit_amount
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
                ## Instantiates a new LineItemPricesDataCurrencyOptionsData and sets the default values.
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
                ## @return a line_item_prices_data_currency_options_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return LineItemPricesDataCurrencyOptionsData.new
                end
                ## 
                ## Gets the currency property value. The currency property
                ## @return a string
                ## 
                def currency
                    return @currency
                end
                ## 
                ## Sets the currency property value. The currency property
                ## @param value Value to set for the currency property.
                ## @return a void
                ## 
                def currency=(value)
                    @currency = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "currency" => lambda {|n| @currency = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "isDefault" => lambda {|n| @is_default = n.get_boolean_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "priceId" => lambda {|n| @price_id = n.get_string_value() },
                        "tiers" => lambda {|n| @tiers = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetSubscriptionPlanLineItemSchemaDataLineItemPri.create_from_discriminator_value(pn) }) },
                        "unitAmount" => lambda {|n| @unit_amount = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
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
                ## Gets the isDefault property value. The isDefault property
                ## @return a boolean
                ## 
                def is_default
                    return @is_default
                end
                ## 
                ## Sets the isDefault property value. The isDefault property
                ## @param value Value to set for the isDefault property.
                ## @return a void
                ## 
                def is_default=(value)
                    @is_default = value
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
                ## Gets the priceId property value. The priceId property
                ## @return a string
                ## 
                def price_id
                    return @price_id
                end
                ## 
                ## Sets the priceId property value. The priceId property
                ## @param value Value to set for the priceId property.
                ## @return a void
                ## 
                def price_id=(value)
                    @price_id = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("currency", @currency)
                    writer.write_string_value("id", @id)
                    writer.write_boolean_value("isDefault", @is_default)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_string_value("priceId", @price_id)
                    writer.write_object_value("tiers", @tiers)
                    writer.write_object_value("unitAmount", @unit_amount)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the tiers property value. The tiers property
                ## @return a get_subscription_plan_line_item_schema_data_line_item_pri
                ## 
                def tiers
                    return @tiers
                end
                ## 
                ## Sets the tiers property value. The tiers property
                ## @param value Value to set for the tiers property.
                ## @return a void
                ## 
                def tiers=(value)
                    @tiers = value
                end
                ## 
                ## Gets the unitAmount property value. The unitAmount property
                ## @return a double
                ## 
                def unit_amount
                    return @unit_amount
                end
                ## 
                ## Sets the unitAmount property value. The unitAmount property
                ## @param value Value to set for the unitAmount property.
                ## @return a void
                ## 
                def unit_amount=(value)
                    @unit_amount = value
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
