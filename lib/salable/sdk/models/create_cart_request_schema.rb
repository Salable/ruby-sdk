require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreateCartRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The case-insensitive three-letter ISO 4217 currency code for the cart. Input is normalized to canonical uppercase. If currency is not provided and all line items have the same default currency, the cart will use Geolocation.
                @currency
                ## 
                # The billing interval for the cart. If set to one of `day`, `week`, `month`, `year`. Must be set alongside `intervalCount`. If set to `null` the cart will be treated as a one off purchase.
                @interval
                ## 
                # The number of intervals between billing cycles. Must be set if `interval` is not `null`.
                @interval_count
                ## 
                # An owner is the tenant a subscription, cart, receipt, or usage record belongs to. Usually a team, organization, or workspace ID, or the user ID for single-user products.
                @owner
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_cart_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreateCartRequestSchema.new
                end
                ## 
                ## Gets the currency property value. The case-insensitive three-letter ISO 4217 currency code for the cart. Input is normalized to canonical uppercase. If currency is not provided and all line items have the same default currency, the cart will use Geolocation.
                ## @return a create_cart_request_schema_currency
                ## 
                def currency
                    return @currency
                end
                ## 
                ## Sets the currency property value. The case-insensitive three-letter ISO 4217 currency code for the cart. Input is normalized to canonical uppercase. If currency is not provided and all line items have the same default currency, the cart will use Geolocation.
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
                        "currency" => lambda {|n| @currency = n.get_enum_value(Salable::SDK::Models::CreateCartRequestSchemaCurrency) },
                        "interval" => lambda {|n| @interval = n.get_object_value(lambda {|pn| Salable::SDK::Models::CreateCartRequestSchemaInterval.create_from_discriminator_value(pn) }) },
                        "intervalCount" => lambda {|n| @interval_count = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                        "owner" => lambda {|n| @owner = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the interval property value. The billing interval for the cart. If set to one of `day`, `week`, `month`, `year`. Must be set alongside `intervalCount`. If set to `null` the cart will be treated as a one off purchase.
                ## @return a create_cart_request_schema_interval
                ## 
                def interval
                    return @interval
                end
                ## 
                ## Sets the interval property value. The billing interval for the cart. If set to one of `day`, `week`, `month`, `year`. Must be set alongside `intervalCount`. If set to `null` the cart will be treated as a one off purchase.
                ## @param value Value to set for the interval property.
                ## @return a void
                ## 
                def interval=(value)
                    @interval = value
                end
                ## 
                ## Gets the intervalCount property value. The number of intervals between billing cycles. Must be set if `interval` is not `null`.
                ## @return a double
                ## 
                def interval_count
                    return @interval_count
                end
                ## 
                ## Sets the intervalCount property value. The number of intervals between billing cycles. Must be set if `interval` is not `null`.
                ## @param value Value to set for the intervalCount property.
                ## @return a void
                ## 
                def interval_count=(value)
                    @interval_count = value
                end
                ## 
                ## Gets the owner property value. An owner is the tenant a subscription, cart, receipt, or usage record belongs to. Usually a team, organization, or workspace ID, or the user ID for single-user products.
                ## @return a string
                ## 
                def owner
                    return @owner
                end
                ## 
                ## Sets the owner property value. An owner is the tenant a subscription, cart, receipt, or usage record belongs to. Usually a team, organization, or workspace ID, or the user ID for single-user products.
                ## @param value Value to set for the owner property.
                ## @return a void
                ## 
                def owner=(value)
                    @owner = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_enum_value("currency", @currency)
                    writer.write_object_value("interval", @interval)
                    writer.write_object_value("intervalCount", @interval_count)
                    writer.write_string_value("owner", @owner)
                end
            end
        end
    end
end
