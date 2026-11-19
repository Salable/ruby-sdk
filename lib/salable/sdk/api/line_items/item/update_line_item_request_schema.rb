require 'microsoft_kiota_abstractions'
require_relative '../../../models/update_line_item_request_schema_flat_rate'
require_relative '../../../models/update_line_item_request_schema_metered'
require_relative '../../../models/update_line_item_request_schema_per_seat'
require_relative '../../../models/update_line_item_request_schema_token'
require_relative '../../api'
require_relative '../line_items'
require_relative './item'

module Salable
    module SDK
        module Api
            module LineItems
                module Item
                    ## 
                    # Composed type wrapper for classes UpdateLineItemRequestSchemaFlatRate, UpdateLineItemRequestSchemaMetered, UpdateLineItemRequestSchemaPerSeat, UpdateLineItemRequestSchemaToken
                    class UpdateLineItemRequestSchema
                        include MicrosoftKiotaAbstractions::Parsable
                        ## 
                        # Composed type representation for type UpdateLineItemRequestSchemaFlatRate
                        @update_line_item_request_schema_flat_rate
                        ## 
                        # Composed type representation for type UpdateLineItemRequestSchemaMetered
                        @update_line_item_request_schema_metered
                        ## 
                        # Composed type representation for type UpdateLineItemRequestSchemaPerSeat
                        @update_line_item_request_schema_per_seat
                        ## 
                        # Composed type representation for type UpdateLineItemRequestSchemaToken
                        @update_line_item_request_schema_token
                        ## 
                        ## Creates a new instance of the appropriate class based on discriminator value
                        ## @param parse_node The parse node to use to read the discriminator value and create the object
                        ## @return a update_line_item_request_schema
                        ## 
                        def self.create_from_discriminator_value(parse_node)
                            raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                            result = UpdateLineItemRequestSchema.new
                            result.update_line_item_request_schema_flat_rate = UpdateLineItemRequestSchemaFlatRate.new
                            result.update_line_item_request_schema_metered = UpdateLineItemRequestSchemaMetered.new
                            result.update_line_item_request_schema_per_seat = UpdateLineItemRequestSchemaPerSeat.new
                            result.update_line_item_request_schema_token = UpdateLineItemRequestSchemaToken.new
                            return result
                        end
                        ## 
                        ## The deserialization information for the current model
                        ## @return a i_dictionary
                        ## 
                        def get_field_deserializers()
                            if @update_line_item_request_schema_flat_rate || @update_line_item_request_schema_metered || @update_line_item_request_schema_per_seat || @update_line_item_request_schema_token
                                return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@update_line_item_request_schema_flat_rate, @update_line_item_request_schema_metered, @update_line_item_request_schema_per_seat, @update_line_item_request_schema_token)
                            end
                            return {}
                        end
                        ## 
                        ## Serializes information the current object
                        ## @param writer Serialization writer to use to serialize this model
                        ## @return a void
                        ## 
                        def serialize(writer)
                            raise StandardError, 'writer cannot be null' if writer.nil?
                            composed_values = [@update_line_item_request_schema_flat_rate, @update_line_item_request_schema_metered, @update_line_item_request_schema_per_seat, @update_line_item_request_schema_token].compact
                            writer.write_object_value(nil, *composed_values) unless composed_values.empty?
                        end
                        ## 
                        ## Gets the UpdateLineItemRequestSchemaFlatRate property value. Composed type representation for type UpdateLineItemRequestSchemaFlatRate
                        ## @return a update_line_item_request_schema_flat_rate
                        ## 
                        def update_line_item_request_schema_flat_rate
                            return @update_line_item_request_schema_flat_rate
                        end
                        ## 
                        ## Sets the UpdateLineItemRequestSchemaFlatRate property value. Composed type representation for type UpdateLineItemRequestSchemaFlatRate
                        ## @param value Value to set for the UpdateLineItemRequestSchemaFlatRate property.
                        ## @return a void
                        ## 
                        def update_line_item_request_schema_flat_rate=(value)
                            @update_line_item_request_schema_flat_rate = value
                        end
                        ## 
                        ## Gets the UpdateLineItemRequestSchemaMetered property value. Composed type representation for type UpdateLineItemRequestSchemaMetered
                        ## @return a update_line_item_request_schema_metered
                        ## 
                        def update_line_item_request_schema_metered
                            return @update_line_item_request_schema_metered
                        end
                        ## 
                        ## Sets the UpdateLineItemRequestSchemaMetered property value. Composed type representation for type UpdateLineItemRequestSchemaMetered
                        ## @param value Value to set for the UpdateLineItemRequestSchemaMetered property.
                        ## @return a void
                        ## 
                        def update_line_item_request_schema_metered=(value)
                            @update_line_item_request_schema_metered = value
                        end
                        ## 
                        ## Gets the UpdateLineItemRequestSchemaPerSeat property value. Composed type representation for type UpdateLineItemRequestSchemaPerSeat
                        ## @return a update_line_item_request_schema_per_seat
                        ## 
                        def update_line_item_request_schema_per_seat
                            return @update_line_item_request_schema_per_seat
                        end
                        ## 
                        ## Sets the UpdateLineItemRequestSchemaPerSeat property value. Composed type representation for type UpdateLineItemRequestSchemaPerSeat
                        ## @param value Value to set for the UpdateLineItemRequestSchemaPerSeat property.
                        ## @return a void
                        ## 
                        def update_line_item_request_schema_per_seat=(value)
                            @update_line_item_request_schema_per_seat = value
                        end
                        ## 
                        ## Gets the UpdateLineItemRequestSchemaToken property value. Composed type representation for type UpdateLineItemRequestSchemaToken
                        ## @return a update_line_item_request_schema_token
                        ## 
                        def update_line_item_request_schema_token
                            return @update_line_item_request_schema_token
                        end
                        ## 
                        ## Sets the UpdateLineItemRequestSchemaToken property value. Composed type representation for type UpdateLineItemRequestSchemaToken
                        ## @param value Value to set for the UpdateLineItemRequestSchemaToken property.
                        ## @return a void
                        ## 
                        def update_line_item_request_schema_token=(value)
                            @update_line_item_request_schema_token = value
                        end
                    end
                end
            end
        end
    end
end
