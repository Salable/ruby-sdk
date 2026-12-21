require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class InvoicePrice
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # The active property
                @active
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The billing_scheme property
                @billing_scheme
                ## 
                # The created property
                @created
                ## 
                # The currency property
                @currency
                ## 
                # The id property
                @id
                ## 
                # The livemode property
                @livemode
                ## 
                # The metadata property
                @metadata
                ## 
                # The nickname property
                @nickname
                ## 
                # The object property
                @object
                ## 
                # The product property
                @product
                ## 
                # The recurring property
                @recurring
                ## 
                # The tax_behavior property
                @tax_behavior
                ## 
                # The type property
                @type
                ## 
                # The unit_amount property
                @unit_amount
                ## 
                # The unit_amount_decimal property
                @unit_amount_decimal
                ## 
                ## Gets the active property value. The active property
                ## @return a boolean
                ## 
                def active
                    return @active
                end
                ## 
                ## Sets the active property value. The active property
                ## @param value Value to set for the active property.
                ## @return a void
                ## 
                def active=(value)
                    @active = value
                end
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
                ## Gets the billing_scheme property value. The billing_scheme property
                ## @return a string
                ## 
                def billing_scheme
                    return @billing_scheme
                end
                ## 
                ## Sets the billing_scheme property value. The billing_scheme property
                ## @param value Value to set for the billing_scheme property.
                ## @return a void
                ## 
                def billing_scheme=(value)
                    @billing_scheme = value
                end
                ## 
                ## Instantiates a new InvoicePrice and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Gets the created property value. The created property
                ## @return a integer
                ## 
                def created
                    return @created
                end
                ## 
                ## Sets the created property value. The created property
                ## @param value Value to set for the created property.
                ## @return a void
                ## 
                def created=(value)
                    @created = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a invoice_price
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return InvoicePrice.new
                end
                ## 
                ## Gets the currency property value. The currency property
                ## @return a string
                ## 
                def currency
                    return @currency
                end
                ## 
                ## Sets the currency property value. The currency property
                ## @param value Value to set for the currency property.
                ## @return a void
                ## 
                def currency=(value)
                    @currency = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "active" => lambda {|n| @active = n.get_boolean_value() },
                        "billing_scheme" => lambda {|n| @billing_scheme = n.get_string_value() },
                        "created" => lambda {|n| @created = n.get_number_value() },
                        "currency" => lambda {|n| @currency = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "livemode" => lambda {|n| @livemode = n.get_boolean_value() },
                        "metadata" => lambda {|n| @metadata = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoicePriceMetadata.create_from_discriminator_value(pn) }) },
                        "nickname" => lambda {|n| @nickname = n.get_string_value() },
                        "object" => lambda {|n| @object = n.get_string_value() },
                        "product" => lambda {|n| @product = n.get_string_value() },
                        "recurring" => lambda {|n| @recurring = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoiceRecurring.create_from_discriminator_value(pn) }) },
                        "tax_behavior" => lambda {|n| @tax_behavior = n.get_string_value() },
                        "type" => lambda {|n| @type = n.get_string_value() },
                        "unit_amount" => lambda {|n| @unit_amount = n.get_number_value() },
                        "unit_amount_decimal" => lambda {|n| @unit_amount_decimal = n.get_string_value() },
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
                ## Gets the livemode property value. The livemode property
                ## @return a boolean
                ## 
                def livemode
                    return @livemode
                end
                ## 
                ## Sets the livemode property value. The livemode property
                ## @param value Value to set for the livemode property.
                ## @return a void
                ## 
                def livemode=(value)
                    @livemode = value
                end
                ## 
                ## Gets the metadata property value. The metadata property
                ## @return a invoice_price_metadata
                ## 
                def metadata
                    return @metadata
                end
                ## 
                ## Sets the metadata property value. The metadata property
                ## @param value Value to set for the metadata property.
                ## @return a void
                ## 
                def metadata=(value)
                    @metadata = value
                end
                ## 
                ## Gets the nickname property value. The nickname property
                ## @return a string
                ## 
                def nickname
                    return @nickname
                end
                ## 
                ## Sets the nickname property value. The nickname property
                ## @param value Value to set for the nickname property.
                ## @return a void
                ## 
                def nickname=(value)
                    @nickname = value
                end
                ## 
                ## Gets the object property value. The object property
                ## @return a string
                ## 
                def object
                    return @object
                end
                ## 
                ## Sets the object property value. The object property
                ## @param value Value to set for the object property.
                ## @return a void
                ## 
                def object=(value)
                    @object = value
                end
                ## 
                ## Gets the product property value. The product property
                ## @return a string
                ## 
                def product
                    return @product
                end
                ## 
                ## Sets the product property value. The product property
                ## @param value Value to set for the product property.
                ## @return a void
                ## 
                def product=(value)
                    @product = value
                end
                ## 
                ## Gets the recurring property value. The recurring property
                ## @return a invoice_recurring
                ## 
                def recurring
                    return @recurring
                end
                ## 
                ## Sets the recurring property value. The recurring property
                ## @param value Value to set for the recurring property.
                ## @return a void
                ## 
                def recurring=(value)
                    @recurring = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_boolean_value("active", @active)
                    writer.write_string_value("billing_scheme", @billing_scheme)
                    writer.write_number_value("created", @created)
                    writer.write_string_value("currency", @currency)
                    writer.write_string_value("id", @id)
                    writer.write_boolean_value("livemode", @livemode)
                    writer.write_object_value("metadata", @metadata)
                    writer.write_string_value("nickname", @nickname)
                    writer.write_string_value("object", @object)
                    writer.write_string_value("product", @product)
                    writer.write_object_value("recurring", @recurring)
                    writer.write_string_value("tax_behavior", @tax_behavior)
                    writer.write_string_value("type", @type)
                    writer.write_number_value("unit_amount", @unit_amount)
                    writer.write_string_value("unit_amount_decimal", @unit_amount_decimal)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the tax_behavior property value. The tax_behavior property
                ## @return a string
                ## 
                def tax_behavior
                    return @tax_behavior
                end
                ## 
                ## Sets the tax_behavior property value. The tax_behavior property
                ## @param value Value to set for the tax_behavior property.
                ## @return a void
                ## 
                def tax_behavior=(value)
                    @tax_behavior = value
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
                ## 
                ## Gets the unit_amount property value. The unit_amount property
                ## @return a integer
                ## 
                def unit_amount
                    return @unit_amount
                end
                ## 
                ## Sets the unit_amount property value. The unit_amount property
                ## @param value Value to set for the unit_amount property.
                ## @return a void
                ## 
                def unit_amount=(value)
                    @unit_amount = value
                end
                ## 
                ## Gets the unit_amount_decimal property value. The unit_amount_decimal property
                ## @return a string
                ## 
                def unit_amount_decimal
                    return @unit_amount_decimal
                end
                ## 
                ## Sets the unit_amount_decimal property value. The unit_amount_decimal property
                ## @param value Value to set for the unit_amount_decimal property.
                ## @return a void
                ## 
                def unit_amount_decimal=(value)
                    @unit_amount_decimal = value
                end
            end
        end
    end
end
