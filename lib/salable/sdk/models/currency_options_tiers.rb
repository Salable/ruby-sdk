require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CurrencyOptionsTiers
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The flatAmount property
                @flat_amount
                ## 
                # The id property
                @id
                ## 
                # The unitAmount property
                @unit_amount
                ## 
                # The upTo property
                @up_to
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a currency_options_tiers
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CurrencyOptionsTiers.new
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
                        "flatAmount" => lambda {|n| @flat_amount = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "unitAmount" => lambda {|n| @unit_amount = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                        "upTo" => lambda {|n| @up_to = n.get_string_value() },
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
                    writer.write_object_value("flatAmount", @flat_amount)
                    writer.write_string_value("id", @id)
                    writer.write_object_value("unitAmount", @unit_amount)
                    writer.write_string_value("upTo", @up_to)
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
            end
        end
    end
end
