require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class ErrorResponseBody < MicrosoftKiotaAbstractions::ApiError
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The detail property
                @detail
                ## 
                # The shape will be dependant on the error type
                @errors
                ## 
                # The title property
                @title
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
                ## Instantiates a new ErrorResponseBody and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    super
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a error_response_body
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return ErrorResponseBody.new
                end
                ## 
                ## Gets the detail property value. The detail property
                ## @return a string
                ## 
                def detail
                    return @detail
                end
                ## 
                ## Sets the detail property value. The detail property
                ## @param value Value to set for the detail property.
                ## @return a void
                ## 
                def detail=(value)
                    @detail = value
                end
                ## 
                ## Gets the errors property value. The shape will be dependant on the error type
                ## @return a error_detail
                ## 
                def errors
                    return @errors
                end
                ## 
                ## Sets the errors property value. The shape will be dependant on the error type
                ## @param value Value to set for the errors property.
                ## @return a void
                ## 
                def errors=(value)
                    @errors = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return super.merge({
                        "detail" => lambda {|n| @detail = n.get_string_value() },
                        "errors" => lambda {|n| @errors = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::ErrorDetail.create_from_discriminator_value(pn) }) },
                        "title" => lambda {|n| @title = n.get_string_value() },
                    })
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    super
                    writer.write_string_value("detail", @detail)
                    writer.write_collection_of_object_values("errors", @errors)
                    writer.write_string_value("title", @title)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the title property value. The title property
                ## @return a string
                ## 
                def title
                    return @title
                end
                ## 
                ## Sets the title property value. The title property
                ## @param value Value to set for the title property.
                ## @return a void
                ## 
                def title=(value)
                    @title = value
                end
            end
        end
    end
end
