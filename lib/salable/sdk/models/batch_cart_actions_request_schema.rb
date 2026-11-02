require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class BatchCartActionsRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The action property
                @action
                ## 
                # The cartIds property
                @cart_ids
                ## 
                ## Gets the action property value. The action property
                ## @return a batch_cart_actions_request_schema_action
                ## 
                def action
                    return @action
                end
                ## 
                ## Sets the action property value. The action property
                ## @param value Value to set for the action property.
                ## @return a void
                ## 
                def action=(value)
                    @action = value
                end
                ## 
                ## Gets the cartIds property value. The cartIds property
                ## @return a string
                ## 
                def cart_ids
                    return @cart_ids
                end
                ## 
                ## Sets the cartIds property value. The cartIds property
                ## @param value Value to set for the cartIds property.
                ## @return a void
                ## 
                def cart_ids=(value)
                    @cart_ids = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a batch_cart_actions_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return BatchCartActionsRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "action" => lambda {|n| @action = n.get_enum_value(Salable::SDK::Models::BatchCartActionsRequestSchemaAction) },
                        "cartIds" => lambda {|n| @cart_ids = n.get_collection_of_primitive_values(String) },
                    }
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_enum_value("action", @action)
                    writer.write_collection_of_primitive_values("cartIds", @cart_ids)
                end
            end
        end
    end
end
