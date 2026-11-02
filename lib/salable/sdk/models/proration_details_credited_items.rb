require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class ProrationDetailsCreditedItems
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The invoice property
                @invoice
                ## 
                # The invoice_line_items property
                @invoice_line_items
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
                ## Instantiates a new ProrationDetailsCreditedItems and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a proration_details_credited_items
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return ProrationDetailsCreditedItems.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "invoice" => lambda {|n| @invoice = n.get_string_value() },
                        "invoice_line_items" => lambda {|n| @invoice_line_items = n.get_collection_of_primitive_values(String) },
                    }
                end
                ## 
                ## Gets the invoice property value. The invoice property
                ## @return a string
                ## 
                def invoice
                    return @invoice
                end
                ## 
                ## Sets the invoice property value. The invoice property
                ## @param value Value to set for the invoice property.
                ## @return a void
                ## 
                def invoice=(value)
                    @invoice = value
                end
                ## 
                ## Gets the invoice_line_items property value. The invoice_line_items property
                ## @return a string
                ## 
                def invoice_line_items
                    return @invoice_line_items
                end
                ## 
                ## Sets the invoice_line_items property value. The invoice_line_items property
                ## @param value Value to set for the invoice_line_items property.
                ## @return a void
                ## 
                def invoice_line_items=(value)
                    @invoice_line_items = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("invoice", @invoice)
                    writer.write_collection_of_primitive_values("invoice_line_items", @invoice_line_items)
                    writer.write_additional_data(@additional_data)
                end
            end
        end
    end
end
