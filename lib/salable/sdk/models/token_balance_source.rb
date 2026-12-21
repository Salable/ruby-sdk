require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class TokenBalanceSource
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The id property
                @id
                ## 
                # The itemId property
                @item_id
                ## 
                # The type property
                @type
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a token_balance_source
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return TokenBalanceSource.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "itemId" => lambda {|n| @item_id = n.get_string_value() },
                        "type" => lambda {|n| @type = n.get_object_value(lambda {|pn| Salable::SDK::Models::TokenBalanceSourceType.create_from_discriminator_value(pn) }) },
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
                ## Gets the itemId property value. The itemId property
                ## @return a string
                ## 
                def item_id
                    return @item_id
                end
                ## 
                ## Sets the itemId property value. The itemId property
                ## @param value Value to set for the itemId property.
                ## @return a void
                ## 
                def item_id=(value)
                    @item_id = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("id", @id)
                    writer.write_string_value("itemId", @item_id)
                    writer.write_object_value("type", @type)
                end
                ## 
                ## Gets the type property value. The type property
                ## @return a token_balance_source_type
                ## 
                def type
                    return @type
                end
                ## 
                ## Sets the type property value. The type property
                ## @param value Value to set for the type property.
                ## @return a void
                ## 
                def type=(value)
                    @type = value
                end
            end
        end
    end
end
