require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetTokenBalanceListSchemaData
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The balance property
                @balance
                ## 
                # The records property
                @records
                ## 
                # The token property
                @token
                ## 
                ## Gets the balance property value. The balance property
                ## @return a double
                ## 
                def balance
                    return @balance
                end
                ## 
                ## Sets the balance property value. The balance property
                ## @param value Value to set for the balance property.
                ## @return a void
                ## 
                def balance=(value)
                    @balance = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a get_token_balance_list_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetTokenBalanceListSchemaData.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "balance" => lambda {|n| @balance = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                        "records" => lambda {|n| @records = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::Records.create_from_discriminator_value(pn) }) },
                        "token" => lambda {|n| @token = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the records property value. The records property
                ## @return a records
                ## 
                def records
                    return @records
                end
                ## 
                ## Sets the records property value. The records property
                ## @param value Value to set for the records property.
                ## @return a void
                ## 
                def records=(value)
                    @records = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_object_value("balance", @balance)
                    writer.write_collection_of_object_values("records", @records)
                    writer.write_string_value("token", @token)
                end
                ## 
                ## Gets the token property value. The token property
                ## @return a string
                ## 
                def token
                    return @token
                end
                ## 
                ## Sets the token property value. The token property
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
