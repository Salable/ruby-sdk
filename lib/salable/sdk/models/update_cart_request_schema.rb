require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class UpdateCartRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The cartItems property
                @cart_items
                ## 
                # The case-insensitive three-letter ISO 4217 currency code for the cart. Input is normalized to canonical uppercase. Omit this property to leave the currency unchanged, or set it to `null` to clear the cart currency.
                @currency
                ## 
                # An owner is the tenant a subscription, cart, receipt, or usage record belongs to. Usually a team, organization, or workspace ID, or the user ID for single-user products.
                @owner
                ## 
                ## Gets the cartItems property value. The cartItems property
                ## @return a cart_items
                ## 
                def cart_items
                    return @cart_items
                end
                ## 
                ## Sets the cartItems property value. The cartItems property
                ## @param value Value to set for the cartItems property.
                ## @return a void
                ## 
                def cart_items=(value)
                    @cart_items = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a update_cart_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UpdateCartRequestSchema.new
                end
                ## 
                ## Gets the currency property value. The case-insensitive three-letter ISO 4217 currency code for the cart. Input is normalized to canonical uppercase. Omit this property to leave the currency unchanged, or set it to `null` to clear the cart currency.
                ## @return a update_cart_request_schema_currency
                ## 
                def currency
                    return @currency
                end
                ## 
                ## Sets the currency property value. The case-insensitive three-letter ISO 4217 currency code for the cart. Input is normalized to canonical uppercase. Omit this property to leave the currency unchanged, or set it to `null` to clear the cart currency.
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
                        "cartItems" => lambda {|n| @cart_items = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::CartItems.create_from_discriminator_value(pn) }) },
                        "currency" => lambda {|n| @currency = n.get_object_value(lambda {|pn| Salable::SDK::Models::UpdateCartRequestSchemaCurrency.create_from_discriminator_value(pn) }) },
                        "owner" => lambda {|n| @owner = n.get_string_value() },
                    }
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
                    writer.write_collection_of_object_values("cartItems", @cart_items)
                    writer.write_object_value("currency", @currency)
                    writer.write_string_value("owner", @owner)
                end
            end
        end
    end
end
