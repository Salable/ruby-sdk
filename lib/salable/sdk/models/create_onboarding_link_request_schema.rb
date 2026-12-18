require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreateOnboardingLinkRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The refreshUrl property
                @refresh_url
                ## 
                # The returnUrl property
                @return_url
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_onboarding_link_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreateOnboardingLinkRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "refreshUrl" => lambda {|n| @refresh_url = n.get_string_value() },
                        "returnUrl" => lambda {|n| @return_url = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the refreshUrl property value. The refreshUrl property
                ## @return a string
                ## 
                def refresh_url
                    return @refresh_url
                end
                ## 
                ## Sets the refreshUrl property value. The refreshUrl property
                ## @param value Value to set for the refreshUrl property.
                ## @return a void
                ## 
                def refresh_url=(value)
                    @refresh_url = value
                end
                ## 
                ## Gets the returnUrl property value. The returnUrl property
                ## @return a string
                ## 
                def return_url
                    return @return_url
                end
                ## 
                ## Sets the returnUrl property value. The returnUrl property
                ## @param value Value to set for the returnUrl property.
                ## @return a void
                ## 
                def return_url=(value)
                    @return_url = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("refreshUrl", @refresh_url)
                    writer.write_string_value("returnUrl", @return_url)
                end
            end
        end
    end
end
