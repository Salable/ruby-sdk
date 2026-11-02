require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class UpdateWebhookRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The description property
                @description
                ## 
                # When true, new events are dropped until the webhook is enabled; dropped events are not replayed.
                @disabled
                ## 
                # The events property
                @events
                ## 
                # The name property
                @name
                ## 
                # The url property
                @url
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_webhook_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UpdateWebhookRequestSchema.new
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
                ## Gets the disabled property value. When true, new events are dropped until the webhook is enabled; dropped events are not replayed.
                ## @return a boolean
                ## 
                def disabled
                    return @disabled
                end
                ## 
                ## Sets the disabled property value. When true, new events are dropped until the webhook is enabled; dropped events are not replayed.
                ## @param value Value to set for the disabled property.
                ## @return a void
                ## 
                def disabled=(value)
                    @disabled = value
                end
                ## 
                ## Gets the events property value. The events property
                ## @return a update_webhook_request_schema_events
                ## 
                def events
                    return @events
                end
                ## 
                ## Sets the events property value. The events property
                ## @param value Value to set for the events property.
                ## @return a void
                ## 
                def events=(value)
                    @events = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "description" => lambda {|n| @description = n.get_string_value() },
                        "disabled" => lambda {|n| @disabled = n.get_boolean_value() },
                        "events" => lambda {|n| @events = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::UpdateWebhookRequestSchemaEvents.create_from_discriminator_value(pn) }) },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "url" => lambda {|n| @url = n.get_string_value() },
                    }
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
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("description", @description)
                    writer.write_boolean_value("disabled", @disabled)
                    writer.write_collection_of_object_values("events", @events)
                    writer.write_string_value("name", @name)
                    writer.write_string_value("url", @url)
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
