require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class InvoicePriceDetails
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The price property
                @price
                ## 
                # The product property
                @product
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
                ## Instantiates a new InvoicePriceDetails and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a invoice_price_details
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return InvoicePriceDetails.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "price" => lambda {|n| @price = n.get_string_value() },
                        "product" => lambda {|n| @product = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the price property value. The price property
                ## @return a string
                ## 
                def price
                    return @price
                end
                ## 
                ## Sets the price property value. The price property
                ## @param value Value to set for the price property.
                ## @return a void
                ## 
                def price=(value)
                    @price = value
                end
                ## 
                ## Gets the product property value. The product property
                ## @return a string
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
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("price", @price)
                    writer.write_string_value("product", @product)
                    writer.write_additional_data(@additional_data)
                end
            end
        end
    end
end
