require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CustomerAddress
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The country property
                @country
                ## 
                # The postal_code property
                @postal_code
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
                ## Instantiates a new CustomerAddress and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Gets the country property value. The country property
                ## @return a string
                ## 
                def country
                    return @country
                end
                ## 
                ## Sets the country property value. The country property
                ## @param value Value to set for the country property.
                ## @return a void
                ## 
                def country=(value)
                    @country = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a customer_address
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CustomerAddress.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "country" => lambda {|n| @country = n.get_string_value() },
                        "postal_code" => lambda {|n| @postal_code = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the postal_code property value. The postal_code property
                ## @return a string
                ## 
                def postal_code
                    return @postal_code
                end
                ## 
                ## Sets the postal_code property value. The postal_code property
                ## @param value Value to set for the postal_code property.
                ## @return a void
                ## 
                def postal_code=(value)
                    @postal_code = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("country", @country)
                    writer.write_string_value("postal_code", @postal_code)
                    writer.write_additional_data(@additional_data)
                end
            end
        end
    end
end
