require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class LineItemsPricesCurrencyOptions
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The currency property
                @currency
                ## 
                # The id property
                @id
                ## 
                # The tiers property
                @tiers
                ## 
                # The unitAmount property
                @unit_amount
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a line_items_prices_currency_options
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return LineItemsPricesCurrencyOptions.new
                end
                ## 
                ## Gets the currency property value. The currency property
                ## @return a line_items_prices_currency_options_currency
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
                        "currency" => lambda {|n| @currency = n.get_enum_value(Salable::SDK::Models::LineItemsPricesCurrencyOptionsCurrency) },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "tiers" => lambda {|n| @tiers = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::CurrencyOptionsTiers.create_from_discriminator_value(pn) }) },
                        "unitAmount" => lambda {|n| @unit_amount = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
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
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_enum_value("currency", @currency)
                    writer.write_string_value("id", @id)
                    writer.write_collection_of_object_values("tiers", @tiers)
                    writer.write_object_value("unitAmount", @unit_amount)
                end
                ## 
                ## Gets the tiers property value. The tiers property
                ## @return a currency_options_tiers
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
            end
        end
    end
end
