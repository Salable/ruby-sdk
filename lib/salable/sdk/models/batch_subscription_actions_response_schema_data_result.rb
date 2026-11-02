require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class BatchSubscriptionActionsResponseSchemaDataResult
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The id property
                @id
                ## 
                # The reason property
                @reason
                ## 
                # The status property
                @status
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a batch_subscription_actions_response_schema_data_result
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return BatchSubscriptionActionsResponseSchemaDataResult.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "reason" => lambda {|n| @reason = n.get_string_value() },
                        "status" => lambda {|n| @status = n.get_object_value(lambda {|pn| Salable::SDK::Models::BatchSubscriptionActionsResponseSchemaDataResultStatus.create_from_discriminator_value(pn) }) },
                    }
                end
                ## 
                ## Gets the id property value. The id property
                ## @return a string
                ## 
                def id
                    return @id
                end
                ## 
                ## Sets the id property value. The id property
                ## @param value Value to set for the id property.
                ## @return a void
                ## 
                def id=(value)
                    @id = value
                end
                ## 
                ## Gets the reason property value. The reason property
                ## @return a string
                ## 
                def reason
                    return @reason
                end
                ## 
                ## Sets the reason property value. The reason property
                ## @param value Value to set for the reason property.
                ## @return a void
                ## 
                def reason=(value)
                    @reason = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("id", @id)
                    writer.write_string_value("reason", @reason)
                    writer.write_object_value("status", @status)
                end
                ## 
                ## Gets the status property value. The status property
                ## @return a batch_subscription_actions_response_schema_data_result_status
                ## 
                def status
                    return @status
                end
                ## 
                ## Sets the status property value. The status property
                ## @param value Value to set for the status property.
                ## @return a void
                ## 
                def status=(value)
                    @status = value
                end
            end
        end
    end
end
