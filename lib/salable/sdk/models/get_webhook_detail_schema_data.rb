require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetWebhookDetailSchemaData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The createdAt property
                @created_at
                ## 
                # The description property
                @description
                ## 
                # The destinations property
                @destinations
                ## 
                # The disabledAt property
                @disabled_at
                ## 
                # The eventTypes property
                @event_types
                ## 
                # The id property
                @id
                ## 
                # The name property
                @name
                ## 
                # The organisation property
                @organisation
                ## 
                # The updatedAt property
                @updated_at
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
                ## Instantiates a new GetWebhookDetailSchemaData and sets the default values.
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
                ## @return a get_webhook_detail_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetWebhookDetailSchemaData.new
                end
                ## 
                ## Gets the description property value. The description property
                ## @return a string
                ## 
                def description
                    return @description
                end
                ## 
                ## Sets the description property value. The description property
                ## @param value Value to set for the description property.
                ## @return a void
                ## 
                def description=(value)
                    @description = value
                end
                ## 
                ## Gets the destinations property value. The destinations property
                ## @return a get_webhook_detail_schema_data_destinations_list
                ## 
                def destinations
                    return @destinations
                end
                ## 
                ## Sets the destinations property value. The destinations property
                ## @param value Value to set for the destinations property.
                ## @return a void
                ## 
                def destinations=(value)
                    @destinations = value
                end
                ## 
                ## Gets the disabledAt property value. The disabledAt property
                ## @return a string
                ## 
                def disabled_at
                    return @disabled_at
                end
                ## 
                ## Sets the disabledAt property value. The disabledAt property
                ## @param value Value to set for the disabledAt property.
                ## @return a void
                ## 
                def disabled_at=(value)
                    @disabled_at = value
                end
                ## 
                ## Gets the eventTypes property value. The eventTypes property
                ## @return a get_webhook_detail_schema_data_event_types_list
                ## 
                def event_types
                    return @event_types
                end
                ## 
                ## Sets the eventTypes property value. The eventTypes property
                ## @param value Value to set for the eventTypes property.
                ## @return a void
                ## 
                def event_types=(value)
                    @event_types = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "description" => lambda {|n| @description = n.get_string_value() },
                        "destinations" => lambda {|n| @destinations = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetWebhookDetailSchemaDataDestinationsList.create_from_discriminator_value(pn) }) },
                        "disabledAt" => lambda {|n| @disabled_at = n.get_string_value() },
                        "eventTypes" => lambda {|n| @event_types = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetWebhookDetailSchemaDataEventTypesList.create_from_discriminator_value(pn) }) },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
                        "url" => lambda {|n| @url = n.get_string_value() },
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
                ## Gets the name property value. The name property
                ## @return a string
                ## 
                def name
                    return @name
                end
                ## 
                ## Sets the name property value. The name property
                ## @param value Value to set for the name property.
                ## @return a void
                ## 
                def name=(value)
                    @name = value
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
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("description", @description)
                    writer.write_object_value("destinations", @destinations)
                    writer.write_string_value("disabledAt", @disabled_at)
                    writer.write_object_value("eventTypes", @event_types)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("name", @name)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_string_value("url", @url)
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
