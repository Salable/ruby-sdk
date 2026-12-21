require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class InvoiceLineList
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The data property
                @data
                ## 
                # The has_more property
                @has_more
                ## 
                # The object property
                @object
                ## 
                # The total_count property
                @total_count
                ## 
                # The url property
                @url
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
                ## Instantiates a new InvoiceLineList and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a invoice_line_list
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return InvoiceLineList.new
                end
                ## 
                ## Gets the data property value. The data property
                ## @return a invoice_line
                ## 
                def data
                    return @data
                end
                ## 
                ## Sets the data property value. The data property
                ## @param value Value to set for the data property.
                ## @return a void
                ## 
                def data=(value)
                    @data = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "data" => lambda {|n| @data = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::InvoiceLine.create_from_discriminator_value(pn) }) },
                        "has_more" => lambda {|n| @has_more = n.get_boolean_value() },
                        "object" => lambda {|n| @object = n.get_string_value() },
                        "total_count" => lambda {|n| @total_count = n.get_number_value() },
                        "url" => lambda {|n| @url = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the has_more property value. The has_more property
                ## @return a boolean
                ## 
                def has_more
                    return @has_more
                end
                ## 
                ## Sets the has_more property value. The has_more property
                ## @param value Value to set for the has_more property.
                ## @return a void
                ## 
                def has_more=(value)
                    @has_more = value
                end
                ## 
                ## Gets the object property value. The object property
                ## @return a string
                ## 
                def object
                    return @object
                end
                ## 
                ## Sets the object property value. The object property
                ## @param value Value to set for the object property.
                ## @return a void
                ## 
                def object=(value)
                    @object = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_collection_of_object_values("data", @data)
                    writer.write_boolean_value("has_more", @has_more)
                    writer.write_string_value("object", @object)
                    writer.write_number_value("total_count", @total_count)
                    writer.write_string_value("url", @url)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the total_count property value. The total_count property
                ## @return a integer
                ## 
                def total_count
                    return @total_count
                end
                ## 
                ## Sets the total_count property value. The total_count property
                ## @param value Value to set for the total_count property.
                ## @return a void
                ## 
                def total_count=(value)
                    @total_count = value
                end
                ## 
                ## Gets the url property value. The url property
                ## @return a string
                ## 
                def url
                    return @url
                end
                ## 
                ## Sets the url property value. The url property
                ## @param value Value to set for the url property.
                ## @return a void
                ## 
                def url=(value)
                    @url = value
                end
            end
        end
    end
end
