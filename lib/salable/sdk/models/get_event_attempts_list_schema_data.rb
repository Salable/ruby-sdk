require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetEventAttemptsListSchemaData
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The attempt property
                @attempt
                ## 
                # The createdAt property
                @created_at
                ## 
                # The destinationId property
                @destination_id
                ## 
                # The id property
                @id
                ## 
                # The message property
                @message
                ## 
                # The organisation property
                @organisation
                ## 
                # The responseCode property
                @response_code
                ## 
                # The responseReceived property
                @response_received
                ## 
                # The scheduledAt property
                @scheduled_at
                ## 
                # The sentCount property
                @sent_count
                ## 
                # The updatedAt property
                @updated_at
                ## 
                ## Gets the attempt property value. The attempt property
                ## @return a integer
                ## 
                def attempt
                    return @attempt
                end
                ## 
                ## Sets the attempt property value. The attempt property
                ## @param value Value to set for the attempt property.
                ## @return a void
                ## 
                def attempt=(value)
                    @attempt = value
                end
                ## 
                ## Gets the createdAt property value. The createdAt property
                ## @return a string
                ## 
                def created_at
                    return @created_at
                end
                ## 
                ## Sets the createdAt property value. The createdAt property
                ## @param value Value to set for the createdAt property.
                ## @return a void
                ## 
                def created_at=(value)
                    @created_at = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a get_event_attempts_list_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetEventAttemptsListSchemaData.new
                end
                ## 
                ## Gets the destinationId property value. The destinationId property
                ## @return a string
                ## 
                def destination_id
                    return @destination_id
                end
                ## 
                ## Sets the destinationId property value. The destinationId property
                ## @param value Value to set for the destinationId property.
                ## @return a void
                ## 
                def destination_id=(value)
                    @destination_id = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "attempt" => lambda {|n| @attempt = n.get_number_value() },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "destinationId" => lambda {|n| @destination_id = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "message" => lambda {|n| @message = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "responseCode" => lambda {|n| @response_code = n.get_number_value() },
                        "responseReceived" => lambda {|n| @response_received = n.get_boolean_value() },
                        "scheduledAt" => lambda {|n| @scheduled_at = n.get_string_value() },
                        "sentCount" => lambda {|n| @sent_count = n.get_number_value() },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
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
                ## Gets the organisation property value. The organisation property
                ## @return a string
                ## 
                def organisation
                    return @organisation
                end
                ## 
                ## Sets the organisation property value. The organisation property
                ## @param value Value to set for the organisation property.
                ## @return a void
                ## 
                def organisation=(value)
                    @organisation = value
                end
                ## 
                ## Gets the responseCode property value. The responseCode property
                ## @return a integer
                ## 
                def response_code
                    return @response_code
                end
                ## 
                ## Sets the responseCode property value. The responseCode property
                ## @param value Value to set for the responseCode property.
                ## @return a void
                ## 
                def response_code=(value)
                    @response_code = value
                end
                ## 
                ## Gets the responseReceived property value. The responseReceived property
                ## @return a boolean
                ## 
                def response_received
                    return @response_received
                end
                ## 
                ## Sets the responseReceived property value. The responseReceived property
                ## @param value Value to set for the responseReceived property.
                ## @return a void
                ## 
                def response_received=(value)
                    @response_received = value
                end
                ## 
                ## Gets the scheduledAt property value. The scheduledAt property
                ## @return a string
                ## 
                def scheduled_at
                    return @scheduled_at
                end
                ## 
                ## Sets the scheduledAt property value. The scheduledAt property
                ## @param value Value to set for the scheduledAt property.
                ## @return a void
                ## 
                def scheduled_at=(value)
                    @scheduled_at = value
                end
                ## 
                ## Gets the sentCount property value. The sentCount property
                ## @return a integer
                ## 
                def sent_count
                    return @sent_count
                end
                ## 
                ## Sets the sentCount property value. The sentCount property
                ## @param value Value to set for the sentCount property.
                ## @return a void
                ## 
                def sent_count=(value)
                    @sent_count = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_number_value("attempt", @attempt)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("destinationId", @destination_id)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("message", @message)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_number_value("responseCode", @response_code)
                    writer.write_boolean_value("responseReceived", @response_received)
                    writer.write_string_value("scheduledAt", @scheduled_at)
                    writer.write_number_value("sentCount", @sent_count)
                    writer.write_string_value("updatedAt", @updated_at)
                end
                ## 
                ## Gets the updatedAt property value. The updatedAt property
                ## @return a string
                ## 
                def updated_at
                    return @updated_at
                end
                ## 
                ## Sets the updatedAt property value. The updatedAt property
                ## @param value Value to set for the updatedAt property.
                ## @return a void
                ## 
                def updated_at=(value)
                    @updated_at = value
                end
            end
        end
    end
end
