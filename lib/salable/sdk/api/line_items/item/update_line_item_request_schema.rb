require 'microsoft_kiota_abstractions'
require_relative '../../../models/line_item_update_flat_rate'
require_relative '../../../models/line_item_update_metered'
require_relative '../../../models/line_item_update_per_seat'
require_relative '../../../models/line_item_update_token'
require_relative '../../api'
require_relative '../line_items'
require_relative './item'

module Salable
    module SDK
        module Api
            module LineItems
                module Item
                    ## 
                    # Composed type wrapper for classes LineItemUpdateFlatRate, LineItemUpdateMetered, LineItemUpdatePerSeat, LineItemUpdateToken
                    class UpdateLineItemRequestSchema
                        include MicrosoftKiotaAbstractions::Parsable
                        ## 
                        # Composed type representation for type LineItemUpdateFlatRate
                        @line_item_update_flat_rate
                        ## 
                        # Composed type representation for type LineItemUpdateMetered
                        @line_item_update_metered
                        ## 
                        # Composed type representation for type LineItemUpdatePerSeat
                        @line_item_update_per_seat
                        ## 
                        # Composed type representation for type LineItemUpdateToken
                        @line_item_update_token
                        ## 
                        ## Creates a new instance of the appropriate class based on discriminator value
                        ## @param parse_node The parse node to use to read the discriminator value and create the object
                        ## @return a update_line_item_request_schema
                        ## 
                        def self.create_from_discriminator_value(parse_node)
                            raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                            result = UpdateLineItemRequestSchema.new
                            result.line_item_update_flat_rate = LineItemUpdateFlatRate.new
                            result.line_item_update_metered = LineItemUpdateMetered.new
                            result.line_item_update_per_seat = LineItemUpdatePerSeat.new
                            result.line_item_update_token = LineItemUpdateToken.new
                            return result
                        end
                        ## 
                        ## The deserialization information for the current model
                        ## @return a i_dictionary
                        ## 
                        def get_field_deserializers()
                            if @line_item_update_flat_rate || @line_item_update_metered || @line_item_update_per_seat || @line_item_update_token
                                return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@line_item_update_flat_rate, @line_item_update_metered, @line_item_update_per_seat, @line_item_update_token)
                            end
                            return {}
                        end
                        ## 
                        ## Gets the LineItemUpdateFlatRate property value. Composed type representation for type LineItemUpdateFlatRate
                        ## @return a line_item_update_flat_rate
                        ## 
                        def line_item_update_flat_rate
                            return @line_item_update_flat_rate
                        end
                        ## 
                        ## Sets the LineItemUpdateFlatRate property value. Composed type representation for type LineItemUpdateFlatRate
                        ## @param value Value to set for the LineItemUpdateFlatRate property.
                        ## @return a void
                        ## 
                        def line_item_update_flat_rate=(value)
                            @line_item_update_flat_rate = value
                        end
                        ## 
                        ## Gets the LineItemUpdateMetered property value. Composed type representation for type LineItemUpdateMetered
                        ## @return a line_item_update_metered
                        ## 
                        def line_item_update_metered
                            return @line_item_update_metered
                        end
                        ## 
                        ## Sets the LineItemUpdateMetered property value. Composed type representation for type LineItemUpdateMetered
                        ## @param value Value to set for the LineItemUpdateMetered property.
                        ## @return a void
                        ## 
                        def line_item_update_metered=(value)
                            @line_item_update_metered = value
                        end
                        ## 
                        ## Gets the LineItemUpdatePerSeat property value. Composed type representation for type LineItemUpdatePerSeat
                        ## @return a line_item_update_per_seat
                        ## 
                        def line_item_update_per_seat
                            return @line_item_update_per_seat
                        end
                        ## 
                        ## Sets the LineItemUpdatePerSeat property value. Composed type representation for type LineItemUpdatePerSeat
                        ## @param value Value to set for the LineItemUpdatePerSeat property.
                        ## @return a void
                        ## 
                        def line_item_update_per_seat=(value)
                            @line_item_update_per_seat = value
                        end
                        ## 
                        ## Gets the LineItemUpdateToken property value. Composed type representation for type LineItemUpdateToken
                        ## @return a line_item_update_token
                        ## 
                        def line_item_update_token
                            return @line_item_update_token
                        end
                        ## 
                        ## Sets the LineItemUpdateToken property value. Composed type representation for type LineItemUpdateToken
                        ## @param value Value to set for the LineItemUpdateToken property.
                        ## @return a void
                        ## 
                        def line_item_update_token=(value)
                            @line_item_update_token = value
                        end
                        ## 
                        ## Serializes information the current object
                        ## @param writer Serialization writer to use to serialize this model
                        ## @return a void
                        ## 
                        def serialize(writer)
                            raise StandardError, 'writer cannot be null' if writer.nil?
                            composed_values = [@line_item_update_flat_rate, @line_item_update_metered, @line_item_update_per_seat, @line_item_update_token].compact
                            writer.write_object_value(nil, *composed_values) unless composed_values.empty?
                        end
                    end
                end
            end
        end
    end
end
