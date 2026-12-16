require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GenerateOnboardingLinkResponseSchemaData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The completionUrl property
                @completion_url
                ## 
                # The refreshUrl property
                @refresh_url
                ## 
                # The returnUrl property
                @return_url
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
                ## Gets the completionUrl property value. The completionUrl property
                ## @return a string
                ## 
                def completion_url
                    return @completion_url
                end
                ## 
                ## Sets the completionUrl property value. The completionUrl property
                ## @param value Value to set for the completionUrl property.
                ## @return a void
                ## 
                def completion_url=(value)
                    @completion_url = value
                end
                ## 
                ## Instantiates a new GenerateOnboardingLinkResponseSchemaData and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a generate_onboarding_link_response_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GenerateOnboardingLinkResponseSchemaData.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "completionUrl" => lambda {|n| @completion_url = n.get_string_value() },
                        "refreshUrl" => lambda {|n| @refresh_url = n.get_string_value() },
                        "returnUrl" => lambda {|n| @return_url = n.get_string_value() },
                        "url" => lambda {|n| @url = n.get_string_value() },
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
                    writer.write_string_value("completionUrl", @completion_url)
                    writer.write_string_value("refreshUrl", @refresh_url)
                    writer.write_string_value("returnUrl", @return_url)
                    writer.write_string_value("url", @url)
                    writer.write_additional_data(@additional_data)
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
