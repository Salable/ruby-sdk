require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class InvoiceLine
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The amount property
                @amount
                ## 
                # The amount_excluding_tax property
                @amount_excluding_tax
                ## 
                # The currency property
                @currency
                ## 
                # The description property
                @description
                ## 
                # The discountable property
                @discountable
                ## 
                # The id property
                @id
                ## 
                # The invoice property
                @invoice
                ## 
                # The invoice_item property
                @invoice_item
                ## 
                # The livemode property
                @livemode
                ## 
                # The metadata property
                @metadata
                ## 
                # The object property
                @object
                ## 
                # The parent property
                @parent
                ## 
                # The period property
                @period
                ## 
                # The plan property
                @plan
                ## 
                # The price property
                @price
                ## 
                # The pricing property
                @pricing
                ## 
                # The proration property
                @proration
                ## 
                # The proration_details property
                @proration_details
                ## 
                # The quantity property
                @quantity
                ## 
                # The subscription property
                @subscription
                ## 
                # The subscription_item property
                @subscription_item
                ## 
                # The type property
                @type
                ## 
                # The unit_amount_excluding_tax property
                @unit_amount_excluding_tax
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
                ## Gets the amount property value. The amount property
                ## @return a integer
                ## 
                def amount
                    return @amount
                end
                ## 
                ## Sets the amount property value. The amount property
                ## @param value Value to set for the amount property.
                ## @return a void
                ## 
                def amount=(value)
                    @amount = value
                end
                ## 
                ## Gets the amount_excluding_tax property value. The amount_excluding_tax property
                ## @return a integer
                ## 
                def amount_excluding_tax
                    return @amount_excluding_tax
                end
                ## 
                ## Sets the amount_excluding_tax property value. The amount_excluding_tax property
                ## @param value Value to set for the amount_excluding_tax property.
                ## @return a void
                ## 
                def amount_excluding_tax=(value)
                    @amount_excluding_tax = value
                end
                ## 
                ## Instantiates a new InvoiceLine and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a invoice_line
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return InvoiceLine.new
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
                ## Gets the discountable property value. The discountable property
                ## @return a boolean
                ## 
                def discountable
                    return @discountable
                end
                ## 
                ## Sets the discountable property value. The discountable property
                ## @param value Value to set for the discountable property.
                ## @return a void
                ## 
                def discountable=(value)
                    @discountable = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "amount" => lambda {|n| @amount = n.get_number_value() },
                        "amount_excluding_tax" => lambda {|n| @amount_excluding_tax = n.get_number_value() },
                        "currency" => lambda {|n| @currency = n.get_string_value() },
                        "description" => lambda {|n| @description = n.get_string_value() },
                        "discountable" => lambda {|n| @discountable = n.get_boolean_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "invoice" => lambda {|n| @invoice = n.get_string_value() },
                        "invoice_item" => lambda {|n| @invoice_item = n.get_string_value() },
                        "livemode" => lambda {|n| @livemode = n.get_boolean_value() },
                        "metadata" => lambda {|n| @metadata = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoiceLineMetadata.create_from_discriminator_value(pn) }) },
                        "object" => lambda {|n| @object = n.get_string_value() },
                        "parent" => lambda {|n| @parent = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoiceLineParent.create_from_discriminator_value(pn) }) },
                        "period" => lambda {|n| @period = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoicePeriod.create_from_discriminator_value(pn) }) },
                        "plan" => lambda {|n| @plan = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoicePlan.create_from_discriminator_value(pn) }) },
                        "price" => lambda {|n| @price = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoicePrice.create_from_discriminator_value(pn) }) },
                        "pricing" => lambda {|n| @pricing = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoicePricing.create_from_discriminator_value(pn) }) },
                        "proration" => lambda {|n| @proration = n.get_boolean_value() },
                        "proration_details" => lambda {|n| @proration_details = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoiceProrationDetails.create_from_discriminator_value(pn) }) },
                        "quantity" => lambda {|n| @quantity = n.get_number_value() },
                        "subscription" => lambda {|n| @subscription = n.get_string_value() },
                        "subscription_item" => lambda {|n| @subscription_item = n.get_string_value() },
                        "type" => lambda {|n| @type = n.get_string_value() },
                        "unit_amount_excluding_tax" => lambda {|n| @unit_amount_excluding_tax = n.get_string_value() },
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
                ## Gets the invoice property value. The invoice property
                ## @return a string
                ## 
                def invoice
                    return @invoice
                end
                ## 
                ## Sets the invoice property value. The invoice property
                ## @param value Value to set for the invoice property.
                ## @return a void
                ## 
                def invoice=(value)
                    @invoice = value
                end
                ## 
                ## Gets the invoice_item property value. The invoice_item property
                ## @return a string
                ## 
                def invoice_item
                    return @invoice_item
                end
                ## 
                ## Sets the invoice_item property value. The invoice_item property
                ## @param value Value to set for the invoice_item property.
                ## @return a void
                ## 
                def invoice_item=(value)
                    @invoice_item = value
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
                ## @return a invoice_line_metadata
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
                ## Gets the parent property value. The parent property
                ## @return a invoice_line_parent
                ## 
                def parent
                    return @parent
                end
                ## 
                ## Sets the parent property value. The parent property
                ## @param value Value to set for the parent property.
                ## @return a void
                ## 
                def parent=(value)
                    @parent = value
                end
                ## 
                ## Gets the period property value. The period property
                ## @return a invoice_period
                ## 
                def period
                    return @period
                end
                ## 
                ## Sets the period property value. The period property
                ## @param value Value to set for the period property.
                ## @return a void
                ## 
                def period=(value)
                    @period = value
                end
                ## 
                ## Gets the plan property value. The plan property
                ## @return a invoice_plan
                ## 
                def plan
                    return @plan
                end
                ## 
                ## Sets the plan property value. The plan property
                ## @param value Value to set for the plan property.
                ## @return a void
                ## 
                def plan=(value)
                    @plan = value
                end
                ## 
                ## Gets the price property value. The price property
                ## @return a invoice_price
                ## 
                def price
                    return @price
                end
                ## 
                ## Sets the price property value. The price property
                ## @param value Value to set for the price property.
                ## @return a void
                ## 
                def price=(value)
                    @price = value
                end
                ## 
                ## Gets the pricing property value. The pricing property
                ## @return a invoice_pricing
                ## 
                def pricing
                    return @pricing
                end
                ## 
                ## Sets the pricing property value. The pricing property
                ## @param value Value to set for the pricing property.
                ## @return a void
                ## 
                def pricing=(value)
                    @pricing = value
                end
                ## 
                ## Gets the proration property value. The proration property
                ## @return a boolean
                ## 
                def proration
                    return @proration
                end
                ## 
                ## Sets the proration property value. The proration property
                ## @param value Value to set for the proration property.
                ## @return a void
                ## 
                def proration=(value)
                    @proration = value
                end
                ## 
                ## Gets the proration_details property value. The proration_details property
                ## @return a invoice_proration_details
                ## 
                def proration_details
                    return @proration_details
                end
                ## 
                ## Sets the proration_details property value. The proration_details property
                ## @param value Value to set for the proration_details property.
                ## @return a void
                ## 
                def proration_details=(value)
                    @proration_details = value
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
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_number_value("amount", @amount)
                    writer.write_number_value("amount_excluding_tax", @amount_excluding_tax)
                    writer.write_string_value("currency", @currency)
                    writer.write_string_value("description", @description)
                    writer.write_boolean_value("discountable", @discountable)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("invoice", @invoice)
                    writer.write_string_value("invoice_item", @invoice_item)
                    writer.write_boolean_value("livemode", @livemode)
                    writer.write_object_value("metadata", @metadata)
                    writer.write_string_value("object", @object)
                    writer.write_object_value("parent", @parent)
                    writer.write_object_value("period", @period)
                    writer.write_object_value("plan", @plan)
                    writer.write_object_value("price", @price)
                    writer.write_object_value("pricing", @pricing)
                    writer.write_boolean_value("proration", @proration)
                    writer.write_object_value("proration_details", @proration_details)
                    writer.write_number_value("quantity", @quantity)
                    writer.write_string_value("subscription", @subscription)
                    writer.write_string_value("subscription_item", @subscription_item)
                    writer.write_string_value("type", @type)
                    writer.write_string_value("unit_amount_excluding_tax", @unit_amount_excluding_tax)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the subscription property value. The subscription property
                ## @return a string
                ## 
                def subscription
                    return @subscription
                end
                ## 
                ## Sets the subscription property value. The subscription property
                ## @param value Value to set for the subscription property.
                ## @return a void
                ## 
                def subscription=(value)
                    @subscription = value
                end
                ## 
                ## Gets the subscription_item property value. The subscription_item property
                ## @return a string
                ## 
                def subscription_item
                    return @subscription_item
                end
                ## 
                ## Sets the subscription_item property value. The subscription_item property
                ## @param value Value to set for the subscription_item property.
                ## @return a void
                ## 
                def subscription_item=(value)
                    @subscription_item = value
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
                ## Gets the unit_amount_excluding_tax property value. The unit_amount_excluding_tax property
                ## @return a string
                ## 
                def unit_amount_excluding_tax
                    return @unit_amount_excluding_tax
                end
                ## 
                ## Sets the unit_amount_excluding_tax property value. The unit_amount_excluding_tax property
                ## @param value Value to set for the unit_amount_excluding_tax property.
                ## @return a void
                ## 
                def unit_amount_excluding_tax=(value)
                    @unit_amount_excluding_tax = value
                end
            end
        end
    end
end
