require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreateSubscriptionPortalResponseSchema
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The data property
                @data
                ## 
                # The message property
                @message
                ## 
                # The type property
                @type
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
                ## Instantiates a new CreateSubscriptionPortalResponseSchema and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_subscription_portal_response_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreateSubscriptionPortalResponseSchema.new
                end
                ## 
                ## Gets the data property value. The data property
                ## @return a create_subscription_portal_response_schema_data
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
                        "data" => lambda {|n| @data = n.get_object_value(lambda {|pn| Salable::SDK::Models::CreateSubscriptionPortalResponseSchemaData.create_from_discriminator_value(pn) }) },
                        "message" => lambda {|n| @message = n.get_string_value() },
                        "type" => lambda {|n| @type = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the message property value. The message property
                ## @return a string
                ## 
                def message
                    return @message
                end
                ## 
                ## Sets the message property value. The message property
                ## @param value Value to set for the message property.
                ## @return a void
                ## 
                def message=(value)
                    @message = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_object_value("data", @data)
                    writer.write_string_value("message", @message)
                    writer.write_string_value("type", @type)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the type property value. The type property
                ## @return a string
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
