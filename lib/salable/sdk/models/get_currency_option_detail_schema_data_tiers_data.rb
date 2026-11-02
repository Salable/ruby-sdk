require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetCurrencyOptionDetailSchemaDataTiersData
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The createdAt property
                @created_at
                ## 
                # The currencyOptionId property
                @currency_option_id
                ## 
                # The flatAmount property
                @flat_amount
                ## 
                # The id property
                @id
                ## 
                # The organisation property
                @organisation
                ## 
                # The unitAmount property
                @unit_amount
                ## 
                # The upTo property
                @up_to
                ## 
                # The updatedAt property
                @updated_at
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
                ## @return a get_currency_option_detail_schema_data_tiers_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetCurrencyOptionDetailSchemaDataTiersData.new
                end
                ## 
                ## Gets the currencyOptionId property value. The currencyOptionId property
                ## @return a string
                ## 
                def currency_option_id
                    return @currency_option_id
                end
                ## 
                ## Sets the currencyOptionId property value. The currencyOptionId property
                ## @param value Value to set for the currencyOptionId property.
                ## @return a void
                ## 
                def currency_option_id=(value)
                    @currency_option_id = value
                end
                ## 
                ## Gets the flatAmount property value. The flatAmount property
                ## @return a double
                ## 
                def flat_amount
                    return @flat_amount
                end
                ## 
                ## Sets the flatAmount property value. The flatAmount property
                ## @param value Value to set for the flatAmount property.
                ## @return a void
                ## 
                def flat_amount=(value)
                    @flat_amount = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "currencyOptionId" => lambda {|n| @currency_option_id = n.get_string_value() },
                        "flatAmount" => lambda {|n| @flat_amount = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "unitAmount" => lambda {|n| @unit_amount = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                        "upTo" => lambda {|n| @up_to = n.get_string_value() },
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
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("currencyOptionId", @currency_option_id)
                    writer.write_object_value("flatAmount", @flat_amount)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_object_value("unitAmount", @unit_amount)
                    writer.write_string_value("upTo", @up_to)
                    writer.write_string_value("updatedAt", @updated_at)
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
                ## Gets the upTo property value. The upTo property
                ## @return a string
                ## 
                def up_to
                    return @up_to
                end
                ## 
                ## Sets the upTo property value. The upTo property
                ## @param value Value to set for the upTo property.
                ## @return a void
                ## 
                def up_to=(value)
                    @up_to = value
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
