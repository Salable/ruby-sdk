require 'date'
require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class SavePlanRequestSchemaLineItemsPrices
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The archivedAt property
                @archived_at
                ## 
                # The currencyOptions property
                @currency_options
                ## 
                # The defaultCurrency property
                @default_currency
                ## 
                # The id property
                @id
                ## 
                # The interval property
                @interval
                ## 
                # The intervalCount property
                @interval_count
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
                ## Instantiates a new SavePlanRequestSchemaLineItemsPrices and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a save_plan_request_schema_line_items_prices
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return SavePlanRequestSchemaLineItemsPrices.new
                end
                ## 
                ## Gets the currencyOptions property value. The currencyOptions property
                ## @return a line_items_prices_currency_options
                ## 
                def currency_options
                    return @currency_options
                end
                ## 
                ## Sets the currencyOptions property value. The currencyOptions property
                ## @param value Value to set for the currencyOptions property.
                ## @return a void
                ## 
                def currency_options=(value)
                    @currency_options = value
                end
                ## 
                ## Gets the defaultCurrency property value. The defaultCurrency property
                ## @return a save_plan_request_schema_line_items_prices_default_currency
                ## 
                def default_currency
                    return @default_currency
                end
                ## 
                ## Sets the defaultCurrency property value. The defaultCurrency property
                ## @param value Value to set for the defaultCurrency property.
                ## @return a void
                ## 
                def default_currency=(value)
                    @default_currency = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "archivedAt" => lambda {|n| @archived_at = n.get_date_time_value() },
                        "currencyOptions" => lambda {|n| @currency_options = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::LineItemsPricesCurrencyOptions.create_from_discriminator_value(pn) }) },
                        "defaultCurrency" => lambda {|n| @default_currency = n.get_enum_value(Salable::SDK::Models::SavePlanRequestSchemaLineItemsPricesDefaultCurrency) },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "interval" => lambda {|n| @interval = n.get_enum_value(Salable::SDK::Models::SavePlanRequestSchemaLineItemsPricesInterval) },
                        "intervalCount" => lambda {|n| @interval_count = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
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
                ## Gets the interval property value. The interval property
                ## @return a save_plan_request_schema_line_items_prices_interval
                ## 
                def interval
                    return @interval
                end
                ## 
                ## Sets the interval property value. The interval property
                ## @param value Value to set for the interval property.
                ## @return a void
                ## 
                def interval=(value)
                    @interval = value
                end
                ## 
                ## Gets the intervalCount property value. The intervalCount property
                ## @return a double
                ## 
                def interval_count
                    return @interval_count
                end
                ## 
                ## Sets the intervalCount property value. The intervalCount property
                ## @param value Value to set for the intervalCount property.
                ## @return a void
                ## 
                def interval_count=(value)
                    @interval_count = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_date_time_value("archivedAt", @archived_at)
                    writer.write_collection_of_object_values("currencyOptions", @currency_options)
                    writer.write_enum_value("defaultCurrency", @default_currency)
                    writer.write_string_value("id", @id)
                    writer.write_enum_value("interval", @interval)
                    writer.write_object_value("intervalCount", @interval_count)
                    writer.write_additional_data(@additional_data)
                end
            end
        end
    end
end
