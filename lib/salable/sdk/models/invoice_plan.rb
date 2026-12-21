require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class InvoicePlan
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # The active property
                @active
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The amount property
                @amount
                ## 
                # The amount_decimal property
                @amount_decimal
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
                # The interval property
                @interval
                ## 
                # The interval_count property
                @interval_count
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
                # The usage_type property
                @usage_type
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
                ## Gets the amount_decimal property value. The amount_decimal property
                ## @return a string
                ## 
                def amount_decimal
                    return @amount_decimal
                end
                ## 
                ## Sets the amount_decimal property value. The amount_decimal property
                ## @param value Value to set for the amount_decimal property.
                ## @return a void
                ## 
                def amount_decimal=(value)
                    @amount_decimal = value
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
                ## Instantiates a new InvoicePlan and sets the default values.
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
                ## @return a invoice_plan
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return InvoicePlan.new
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
                        "amount" => lambda {|n| @amount = n.get_number_value() },
                        "amount_decimal" => lambda {|n| @amount_decimal = n.get_string_value() },
                        "billing_scheme" => lambda {|n| @billing_scheme = n.get_string_value() },
                        "created" => lambda {|n| @created = n.get_number_value() },
                        "currency" => lambda {|n| @currency = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "interval" => lambda {|n| @interval = n.get_string_value() },
                        "interval_count" => lambda {|n| @interval_count = n.get_number_value() },
                        "livemode" => lambda {|n| @livemode = n.get_boolean_value() },
                        "metadata" => lambda {|n| @metadata = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoicePlanMetadata.create_from_discriminator_value(pn) }) },
                        "nickname" => lambda {|n| @nickname = n.get_string_value() },
                        "object" => lambda {|n| @object = n.get_string_value() },
                        "product" => lambda {|n| @product = n.get_string_value() },
                        "usage_type" => lambda {|n| @usage_type = n.get_string_value() },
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
                ## Gets the interval property value. The interval property
                ## @return a string
                ## 
                def interval
                    return @interval
                end
                ## 
                ## Sets the interval property value. The interval property
                ## @param value Value to set for the interval property.
                ## @return a void
                ## 
                def interval=(value)
                    @interval = value
                end
                ## 
                ## Gets the interval_count property value. The interval_count property
                ## @return a integer
                ## 
                def interval_count
                    return @interval_count
                end
                ## 
                ## Sets the interval_count property value. The interval_count property
                ## @param value Value to set for the interval_count property.
                ## @return a void
                ## 
                def interval_count=(value)
                    @interval_count = value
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
                ## @return a invoice_plan_metadata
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
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_boolean_value("active", @active)
                    writer.write_number_value("amount", @amount)
                    writer.write_string_value("amount_decimal", @amount_decimal)
                    writer.write_string_value("billing_scheme", @billing_scheme)
                    writer.write_number_value("created", @created)
                    writer.write_string_value("currency", @currency)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("interval", @interval)
                    writer.write_number_value("interval_count", @interval_count)
                    writer.write_boolean_value("livemode", @livemode)
                    writer.write_object_value("metadata", @metadata)
                    writer.write_string_value("nickname", @nickname)
                    writer.write_string_value("object", @object)
                    writer.write_string_value("product", @product)
                    writer.write_string_value("usage_type", @usage_type)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the usage_type property value. The usage_type property
                ## @return a string
                ## 
                def usage_type
                    return @usage_type
                end
                ## 
                ## Sets the usage_type property value. The usage_type property
                ## @param value Value to set for the usage_type property.
                ## @return a void
                ## 
                def usage_type=(value)
                    @usage_type = value
                end
            end
        end
    end
end
