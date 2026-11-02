require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetDestinationDetailSchemaData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The attempts property
                @attempts
                ## 
                # The createdAt property
                @created_at
                ## 
                # The eventId property
                @event_id
                ## 
                # The id property
                @id
                ## 
                # The organisation property
                @organisation
                ## 
                # The updatedAt property
                @updated_at
                ## 
                # The webhookId property
                @webhook_id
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
                ## Gets the attempts property value. The attempts property
                ## @return a attempts_list
                ## 
                def attempts
                    return @attempts
                end
                ## 
                ## Sets the attempts property value. The attempts property
                ## @param value Value to set for the attempts property.
                ## @return a void
                ## 
                def attempts=(value)
                    @attempts = value
                end
                ## 
                ## Instantiates a new GetDestinationDetailSchemaData and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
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
                ## @return a get_destination_detail_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetDestinationDetailSchemaData.new
                end
                ## 
                ## Gets the eventId property value. The eventId property
                ## @return a string
                ## 
                def event_id
                    return @event_id
                end
                ## 
                ## Sets the eventId property value. The eventId property
                ## @param value Value to set for the eventId property.
                ## @return a void
                ## 
                def event_id=(value)
                    @event_id = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "attempts" => lambda {|n| @attempts = n.get_object_value(lambda {|pn| Salable::SDK::Models::AttemptsList.create_from_discriminator_value(pn) }) },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "eventId" => lambda {|n| @event_id = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
                        "webhookId" => lambda {|n| @webhook_id = n.get_string_value() },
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
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_object_value("attempts", @attempts)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("eventId", @event_id)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_string_value("webhookId", @webhook_id)
                    writer.write_additional_data(@additional_data)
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
                ## 
                ## Gets the webhookId property value. The webhookId property
                ## @return a string
                ## 
                def webhook_id
                    return @webhook_id
                end
                ## 
                ## Sets the webhookId property value. The webhookId property
                ## @param value Value to set for the webhookId property.
                ## @return a void
                ## 
                def webhook_id=(value)
                    @webhook_id = value
                end
            end
        end
    end
end
