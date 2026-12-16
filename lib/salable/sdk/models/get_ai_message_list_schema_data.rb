require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetAiMessageListSchemaData
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The content property
                @content
                ## 
                # The conversationId property
                @conversation_id
                ## 
                # The createdAt property
                @created_at
                ## 
                # The id property
                @id
                ## 
                # The organisation property
                @organisation
                ## 
                # The role property
                @role
                ## 
                # The status property
                @status
                ## 
                ## Gets the content property value. The content property
                ## @return a string
                ## 
                def content
                    return @content
                end
                ## 
                ## Sets the content property value. The content property
                ## @param value Value to set for the content property.
                ## @return a void
                ## 
                def content=(value)
                    @content = value
                end
                ## 
                ## Gets the conversationId property value. The conversationId property
                ## @return a string
                ## 
                def conversation_id
                    return @conversation_id
                end
                ## 
                ## Sets the conversationId property value. The conversationId property
                ## @param value Value to set for the conversationId property.
                ## @return a void
                ## 
                def conversation_id=(value)
                    @conversation_id = value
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
                ## @return a get_ai_message_list_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetAiMessageListSchemaData.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "content" => lambda {|n| @content = n.get_string_value() },
                        "conversationId" => lambda {|n| @conversation_id = n.get_string_value() },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "role" => lambda {|n| @role = n.get_string_value() },
                        "status" => lambda {|n| @status = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetAiMessageListSchemaDataStatus.create_from_discriminator_value(pn) }) },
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
                ## Gets the role property value. The role property
                ## @return a string
                ## 
                def role
                    return @role
                end
                ## 
                ## Sets the role property value. The role property
                ## @param value Value to set for the role property.
                ## @return a void
                ## 
                def role=(value)
                    @role = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("content", @content)
                    writer.write_string_value("conversationId", @conversation_id)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_string_value("role", @role)
                    writer.write_object_value("status", @status)
                end
                ## 
                ## Gets the status property value. The status property
                ## @return a get_ai_message_list_schema_data_status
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
