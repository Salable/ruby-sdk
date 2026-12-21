require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class ReceiptItemExpanded
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The createdAt property
                @created_at
                ## 
                # The id property
                @id
                ## 
                # The lineItem property
                @line_item
                ## 
                # The lineItemStripeProductId property
                @line_item_stripe_product_id
                ## 
                # The organisation property
                @organisation
                ## 
                # The quantity property
                @quantity
                ## 
                # The receiptId property
                @receipt_id
                ## 
                # The updatedAt property
                @updated_at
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
                ## Instantiates a new ReceiptItemExpanded and sets the default values.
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
                ## @return a receipt_item_expanded
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return ReceiptItemExpanded.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "lineItem" => lambda {|n| @line_item = n.get_object_value(lambda {|pn| Salable::SDK::Models::ReceiptLineItem.create_from_discriminator_value(pn) }) },
                        "lineItemStripeProductId" => lambda {|n| @line_item_stripe_product_id = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "quantity" => lambda {|n| @quantity = n.get_number_value() },
                        "receiptId" => lambda {|n| @receipt_id = n.get_string_value() },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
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
                ## Gets the lineItem property value. The lineItem property
                ## @return a receipt_line_item
                ## 
                def line_item
                    return @line_item
                end
                ## 
                ## Sets the lineItem property value. The lineItem property
                ## @param value Value to set for the lineItem property.
                ## @return a void
                ## 
                def line_item=(value)
                    @line_item = value
                end
                ## 
                ## Gets the lineItemStripeProductId property value. The lineItemStripeProductId property
                ## @return a string
                ## 
                def line_item_stripe_product_id
                    return @line_item_stripe_product_id
                end
                ## 
                ## Sets the lineItemStripeProductId property value. The lineItemStripeProductId property
                ## @param value Value to set for the lineItemStripeProductId property.
                ## @return a void
                ## 
                def line_item_stripe_product_id=(value)
                    @line_item_stripe_product_id = value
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
                ## Gets the quantity property value. The quantity property
                ## @return a integer
                ## 
                def quantity
                    return @quantity
                end
                ## 
                ## Sets the quantity property value. The quantity property
                ## @param value Value to set for the quantity property.
                ## @return a void
                ## 
                def quantity=(value)
                    @quantity = value
                end
                ## 
                ## Gets the receiptId property value. The receiptId property
                ## @return a string
                ## 
                def receipt_id
                    return @receipt_id
                end
                ## 
                ## Sets the receiptId property value. The receiptId property
                ## @param value Value to set for the receiptId property.
                ## @return a void
                ## 
                def receipt_id=(value)
                    @receipt_id = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("id", @id)
                    writer.write_object_value("lineItem", @line_item)
                    writer.write_string_value("lineItemStripeProductId", @line_item_stripe_product_id)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_number_value("quantity", @quantity)
                    writer.write_string_value("receiptId", @receipt_id)
                    writer.write_string_value("updatedAt", @updated_at)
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
            end
        end
    end
end
