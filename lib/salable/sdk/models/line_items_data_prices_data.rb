require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class LineItemsDataPricesData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The archivedAt property
                @archived_at
                ## 
                # The createdAt property
                @created_at
                ## 
                # The currencyOptions property
                @currency_options
                ## 
                # The id property
                @id
                ## 
                # The intervalCount property
                @interval_count
                ## 
                # The lineItemId property
                @line_item_id
                ## 
                # The organisation property
                @organisation
                ## 
                # The stripePriceId property
                @stripe_price_id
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
                ## Gets the archivedAt property value. The archivedAt property
                ## @return a string
                ## 
                def archived_at
                    return @archived_at
                end
                ## 
                ## Sets the archivedAt property value. The archivedAt property
                ## @param value Value to set for the archivedAt property.
                ## @return a void
                ## 
                def archived_at=(value)
                    @archived_at = value
                end
                ## 
                ## Instantiates a new LineItemsDataPricesData and sets the default values.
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
                ## @return a line_items_data_prices_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return LineItemsDataPricesData.new
                end
                ## 
                ## Gets the currencyOptions property value. The currencyOptions property
                ## @return a get_cart_detail_schema_data_cart_items_data_plan_line_item
                ## 
                def currency_options
                    return @currency_options
                end
                ## 
                ## Sets the currencyOptions property value. The currencyOptions property
                ## @param value Value to set for the currencyOptions property.
                ## @return a void
                ## 
                def currency_options=(value)
                    @currency_options = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "archivedAt" => lambda {|n| @archived_at = n.get_string_value() },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "currencyOptions" => lambda {|n| @currency_options = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetCartDetailSchemaDataCartItemsDataPlanLineItem.create_from_discriminator_value(pn) }) },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "intervalCount" => lambda {|n| @interval_count = n.get_number_value() },
                        "lineItemId" => lambda {|n| @line_item_id = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "stripePriceId" => lambda {|n| @stripe_price_id = n.get_string_value() },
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
                ## Gets the intervalCount property value. The intervalCount property
                ## @return a integer
                ## 
                def interval_count
                    return @interval_count
                end
                ## 
                ## Sets the intervalCount property value. The intervalCount property
                ## @param value Value to set for the intervalCount property.
                ## @return a void
                ## 
                def interval_count=(value)
                    @interval_count = value
                end
                ## 
                ## Gets the lineItemId property value. The lineItemId property
                ## @return a string
                ## 
                def line_item_id
                    return @line_item_id
                end
                ## 
                ## Sets the lineItemId property value. The lineItemId property
                ## @param value Value to set for the lineItemId property.
                ## @return a void
                ## 
                def line_item_id=(value)
                    @line_item_id = value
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
                    writer.write_string_value("archivedAt", @archived_at)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_object_value("currencyOptions", @currency_options)
                    writer.write_string_value("id", @id)
                    writer.write_number_value("intervalCount", @interval_count)
                    writer.write_string_value("lineItemId", @line_item_id)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_string_value("stripePriceId", @stripe_price_id)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the stripePriceId property value. The stripePriceId property
                ## @return a string
                ## 
                def stripe_price_id
                    return @stripe_price_id
                end
                ## 
                ## Sets the stripePriceId property value. The stripePriceId property
                ## @param value Value to set for the stripePriceId property.
                ## @return a void
                ## 
                def stripe_price_id=(value)
                    @stripe_price_id = value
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
