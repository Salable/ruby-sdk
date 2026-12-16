require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class ConsumeTokenRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The amount of tokens to consume.
                @amount
                ## 
                # Owner value to consume tokens for.
                @owner
                ## 
                # Token slug to consume tokens for.
                @token
                ## 
                ## Gets the amount property value. The amount of tokens to consume.
                ## @return a integer
                ## 
                def amount
                    return @amount
                end
                ## 
                ## Sets the amount property value. The amount of tokens to consume.
                ## @param value Value to set for the amount property.
                ## @return a void
                ## 
                def amount=(value)
                    @amount = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a consume_token_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return ConsumeTokenRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "amount" => lambda {|n| @amount = n.get_number_value() },
                        "owner" => lambda {|n| @owner = n.get_string_value() },
                        "token" => lambda {|n| @token = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the owner property value. Owner value to consume tokens for.
                ## @return a string
                ## 
                def owner
                    return @owner
                end
                ## 
                ## Sets the owner property value. Owner value to consume tokens for.
                ## @param value Value to set for the owner property.
                ## @return a void
                ## 
                def owner=(value)
                    @owner = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_number_value("amount", @amount)
                    writer.write_string_value("owner", @owner)
                    writer.write_string_value("token", @token)
                end
                ## 
                ## Gets the token property value. Token slug to consume tokens for.
                ## @return a string
                ## 
                def token
                    return @token
                end
                ## 
                ## Sets the token property value. Token slug to consume tokens for.
                ## @param value Value to set for the token property.
                ## @return a void
                ## 
                def token=(value)
                    @token = value
                end
            end
        end
    end
end
