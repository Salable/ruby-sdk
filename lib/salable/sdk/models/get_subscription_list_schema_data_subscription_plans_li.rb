require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetSubscriptionListSchemaDataSubscriptionPlansLi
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
                # The path property
                @path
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
                ## Instantiates a new GetSubscriptionListSchemaDataSubscriptionPlansLi and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a get_subscription_list_schema_data_subscription_plans_li
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetSubscriptionListSchemaDataSubscriptionPlansLi.new
                end
                ## 
                ## Gets the data property value. The data property
                ## @return a get_subscription_list_schema_data_subscription_plans_da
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
                        "data" => lambda {|n| @data = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::GetSubscriptionListSchemaDataSubscriptionPlansDa.create_from_discriminator_value(pn) }) },
                        "hasMore" => lambda {|n| @has_more = n.get_boolean_value() },
                        "path" => lambda {|n| @path = n.get_string_value() },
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
                ## Gets the path property value. The path property
                ## @return a string
                ## 
                def path
                    return @path
                end
                ## 
                ## Sets the path property value. The path property
                ## @param value Value to set for the path property.
                ## @return a void
                ## 
                def path=(value)
                    @path = value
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
                    writer.write_string_value("path", @path)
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
