require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            ## 
            # Composed type wrapper for classes string, UpdateLineItemRequestSchemaPerSeatTiersModeMember1
            class UpdateLineItemRequestSchemaPerSeatTiersMode
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # Composed type representation for type string
                @string
                ## 
                # Composed type representation for type UpdateLineItemRequestSchemaPerSeatTiersModeMember1
                @update_line_item_request_schema_per_seat_tiers_mode_member1
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_line_item_request_schema_per_seat_tiers_mode
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    result = UpdateLineItemRequestSchemaPerSeatTiersMode.new
                    val_string = parse_node.get_string_value()
                    if !val_string.nil?
                        result.string = val_string
                    else
                        result.update_line_item_request_schema_per_seat_tiers_mode_member1 = UpdateLineItemRequestSchemaPerSeatTiersModeMember1.new
                    end
                    return result
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    if @update_line_item_request_schema_per_seat_tiers_mode_member1
                        return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@update_line_item_request_schema_per_seat_tiers_mode_member1)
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
                    if !@string.nil?
                        writer.write_string_value(nil, @string)
                    else
                        composed_values = [@update_line_item_request_schema_per_seat_tiers_mode_member1].compact
                        writer.write_object_value(nil, *composed_values) unless composed_values.empty?
                    end
                end
                ## 
                ## Gets the string property value. Composed type representation for type string
                ## @return a string
                ## 
                def string
                    return @string
                end
                ## 
                ## Sets the string property value. Composed type representation for type string
                ## @param value Value to set for the string property.
                ## @return a void
                ## 
                def string=(value)
                    @string = value
                end
                ## 
                ## Gets the UpdateLineItemRequestSchemaPerSeat_tiersModeMember1 property value. Composed type representation for type UpdateLineItemRequestSchemaPerSeatTiersModeMember1
                ## @return a update_line_item_request_schema_per_seat_tiers_mode_member1
                ## 
                def update_line_item_request_schema_per_seat_tiers_mode_member1
                    return @update_line_item_request_schema_per_seat_tiers_mode_member1
                end
                ## 
                ## Sets the UpdateLineItemRequestSchemaPerSeat_tiersModeMember1 property value. Composed type representation for type UpdateLineItemRequestSchemaPerSeatTiersModeMember1
                ## @param value Value to set for the UpdateLineItemRequestSchemaPerSeat_tiersModeMember1 property.
                ## @return a void
                ## 
                def update_line_item_request_schema_per_seat_tiers_mode_member1=(value)
                    @update_line_item_request_schema_per_seat_tiers_mode_member1 = value
                end
            end
        end
    end
end
