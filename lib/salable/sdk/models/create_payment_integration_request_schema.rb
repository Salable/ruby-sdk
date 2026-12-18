require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreatePaymentIntegrationRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The emailAddress property
                @email_address
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_payment_integration_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreatePaymentIntegrationRequestSchema.new
                end
                ## 
                ## Gets the emailAddress property value. The emailAddress property
                ## @return a string
                ## 
                def email_address
                    return @email_address
                end
                ## 
                ## Sets the emailAddress property value. The emailAddress property
                ## @param value Value to set for the emailAddress property.
                ## @return a void
                ## 
                def email_address=(value)
                    @email_address = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "emailAddress" => lambda {|n| @email_address = n.get_string_value() },
                    }
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("emailAddress", @email_address)
                end
            end
        end
    end
end
