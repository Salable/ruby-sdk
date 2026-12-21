require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class InvoiceRecurring
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The interval property
                @interval
                ## 
                # The interval_count property
                @interval_count
                ## 
                # The usage_type property
                @usage_type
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
                ## Instantiates a new InvoiceRecurring and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a invoice_recurring
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return InvoiceRecurring.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "interval" => lambda {|n| @interval = n.get_string_value() },
                        "interval_count" => lambda {|n| @interval_count = n.get_number_value() },
                        "usage_type" => lambda {|n| @usage_type = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the interval property value. The interval property
                ## @return a string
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
                ## Gets the interval_count property value. The interval_count property
                ## @return a integer
                ## 
                def interval_count
                    return @interval_count
                end
                ## 
                ## Sets the interval_count property value. The interval_count property
                ## @param value Value to set for the interval_count property.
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
                    writer.write_string_value("interval", @interval)
                    writer.write_number_value("interval_count", @interval_count)
                    writer.write_string_value("usage_type", @usage_type)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the usage_type property value. The usage_type property
                ## @return a string
                ## 
                def usage_type
                    return @usage_type
                end
                ## 
                ## Sets the usage_type property value. The usage_type property
                ## @param value Value to set for the usage_type property.
                ## @return a void
                ## 
                def usage_type=(value)
                    @usage_type = value
                end
            end
        end
    end
end
