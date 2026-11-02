require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetGroupsListSchema
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The data property
                @data
                ## 
                # The hasMore property
                @has_more
                ## 
                # The nextCursor property
                @next_cursor
                ## 
                # The previousCursor property
                @previous_cursor
                ## 
                # The type property
                @type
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
                ## Instantiates a new GetGroupsListSchema and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a get_groups_list_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetGroupsListSchema.new
                end
                ## 
                ## Gets the data property value. The data property
                ## @return a get_groups_list_schema_data
                ## 
                def data
                    return @data
                end
                ## 
                ## Sets the data property value. The data property
                ## @param value Value to set for the data property.
                ## @return a void
                ## 
                def data=(value)
                    @data = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "data" => lambda {|n| @data = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::GetGroupsListSchemaData.create_from_discriminator_value(pn) }) },
                        "hasMore" => lambda {|n| @has_more = n.get_boolean_value() },
                        "nextCursor" => lambda {|n| @next_cursor = n.get_string_value() },
                        "previousCursor" => lambda {|n| @previous_cursor = n.get_string_value() },
                        "type" => lambda {|n| @type = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the hasMore property value. The hasMore property
                ## @return a boolean
                ## 
                def has_more
                    return @has_more
                end
                ## 
                ## Sets the hasMore property value. The hasMore property
                ## @param value Value to set for the hasMore property.
                ## @return a void
                ## 
                def has_more=(value)
                    @has_more = value
                end
                ## 
                ## Gets the nextCursor property value. The nextCursor property
                ## @return a string
                ## 
                def next_cursor
                    return @next_cursor
                end
                ## 
                ## Sets the nextCursor property value. The nextCursor property
                ## @param value Value to set for the nextCursor property.
                ## @return a void
                ## 
                def next_cursor=(value)
                    @next_cursor = value
                end
                ## 
                ## Gets the previousCursor property value. The previousCursor property
                ## @return a string
                ## 
                def previous_cursor
                    return @previous_cursor
                end
                ## 
                ## Sets the previousCursor property value. The previousCursor property
                ## @param value Value to set for the previousCursor property.
                ## @return a void
                ## 
                def previous_cursor=(value)
                    @previous_cursor = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_collection_of_object_values("data", @data)
                    writer.write_boolean_value("hasMore", @has_more)
                    writer.write_string_value("nextCursor", @next_cursor)
                    writer.write_string_value("previousCursor", @previous_cursor)
                    writer.write_string_value("type", @type)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the type property value. The type property
                ## @return a string
                ## 
                def type
                    return @type
                end
                ## 
                ## Sets the type property value. The type property
                ## @param value Value to set for the type property.
                ## @return a void
                ## 
                def type=(value)
                    @type = value
                end
            end
        end
    end
end
