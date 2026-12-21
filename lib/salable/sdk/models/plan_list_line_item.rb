require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class PlanListLineItem
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The allowChangingQuantity property
                @allow_changing_quantity
                ## 
                # The archivedAt property
                @archived_at
                ## 
                # The createdAt property
                @created_at
                ## 
                # Whether this line item has been purchased and has associated subscriptions/receipts.
                @has_been_purchased
                ## 
                # The id property
                @id
                ## 
                # The isActive property
                @is_active
                ## 
                # The isUnlimited property
                @is_unlimited
                ## 
                # The maxQuantity property
                @max_quantity
                ## 
                # The meter property
                @meter
                ## 
                # The meterId property
                @meter_id
                ## 
                # The minQuantity property
                @min_quantity
                ## 
                # The name property
                @name
                ## 
                # The nickname property
                @nickname
                ## 
                # The organisation property
                @organisation
                ## 
                # The planId property
                @plan_id
                ## 
                # The priceType property
                @price_type
                ## 
                # The prices property
                @prices
                ## 
                # The slug property
                @slug
                ## 
                # The stripeProductId property
                @stripe_product_id
                ## 
                # The token property
                @token
                ## 
                # The tokenExpiryDays property
                @token_expiry_days
                ## 
                # The tokenId property
                @token_id
                ## 
                # The tokenQuantity property
                @token_quantity
                ## 
                # The unitLabel property
                @unit_label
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
                ## Gets the allowChangingQuantity property value. The allowChangingQuantity property
                ## @return a boolean
                ## 
                def allow_changing_quantity
                    return @allow_changing_quantity
                end
                ## 
                ## Sets the allowChangingQuantity property value. The allowChangingQuantity property
                ## @param value Value to set for the allowChangingQuantity property.
                ## @return a void
                ## 
                def allow_changing_quantity=(value)
                    @allow_changing_quantity = value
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
                ## Instantiates a new PlanListLineItem and sets the default values.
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
                ## @return a plan_list_line_item
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return PlanListLineItem.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "allowChangingQuantity" => lambda {|n| @allow_changing_quantity = n.get_boolean_value() },
                        "archivedAt" => lambda {|n| @archived_at = n.get_string_value() },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "hasBeenPurchased" => lambda {|n| @has_been_purchased = n.get_boolean_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "isActive" => lambda {|n| @is_active = n.get_boolean_value() },
                        "isUnlimited" => lambda {|n| @is_unlimited = n.get_boolean_value() },
                        "maxQuantity" => lambda {|n| @max_quantity = n.get_number_value() },
                        "meter" => lambda {|n| @meter = n.get_object_value(lambda {|pn| Salable::SDK::Models::Meter.create_from_discriminator_value(pn) }) },
                        "meterId" => lambda {|n| @meter_id = n.get_string_value() },
                        "minQuantity" => lambda {|n| @min_quantity = n.get_number_value() },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "nickname" => lambda {|n| @nickname = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "planId" => lambda {|n| @plan_id = n.get_string_value() },
                        "priceType" => lambda {|n| @price_type = n.get_object_value(lambda {|pn| Salable::SDK::Models::PlanListLineItemPriceType.create_from_discriminator_value(pn) }) },
                        "prices" => lambda {|n| @prices = n.get_object_value(lambda {|pn| Salable::SDK::Models::PlanListPriceChildList.create_from_discriminator_value(pn) }) },
                        "slug" => lambda {|n| @slug = n.get_string_value() },
                        "stripeProductId" => lambda {|n| @stripe_product_id = n.get_string_value() },
                        "token" => lambda {|n| @token = n.get_object_value(lambda {|pn| Salable::SDK::Models::Token.create_from_discriminator_value(pn) }) },
                        "tokenExpiryDays" => lambda {|n| @token_expiry_days = n.get_number_value() },
                        "tokenId" => lambda {|n| @token_id = n.get_string_value() },
                        "tokenQuantity" => lambda {|n| @token_quantity = n.get_number_value() },
                        "unitLabel" => lambda {|n| @unit_label = n.get_string_value() },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the hasBeenPurchased property value. Whether this line item has been purchased and has associated subscriptions/receipts.
                ## @return a boolean
                ## 
                def has_been_purchased
                    return @has_been_purchased
                end
                ## 
                ## Sets the hasBeenPurchased property value. Whether this line item has been purchased and has associated subscriptions/receipts.
                ## @param value Value to set for the hasBeenPurchased property.
                ## @return a void
                ## 
                def has_been_purchased=(value)
                    @has_been_purchased = value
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
                ## Gets the isActive property value. The isActive property
                ## @return a boolean
                ## 
                def is_active
                    return @is_active
                end
                ## 
                ## Sets the isActive property value. The isActive property
                ## @param value Value to set for the isActive property.
                ## @return a void
                ## 
                def is_active=(value)
                    @is_active = value
                end
                ## 
                ## Gets the isUnlimited property value. The isUnlimited property
                ## @return a boolean
                ## 
                def is_unlimited
                    return @is_unlimited
                end
                ## 
                ## Sets the isUnlimited property value. The isUnlimited property
                ## @param value Value to set for the isUnlimited property.
                ## @return a void
                ## 
                def is_unlimited=(value)
                    @is_unlimited = value
                end
                ## 
                ## Gets the maxQuantity property value. The maxQuantity property
                ## @return a integer
                ## 
                def max_quantity
                    return @max_quantity
                end
                ## 
                ## Sets the maxQuantity property value. The maxQuantity property
                ## @param value Value to set for the maxQuantity property.
                ## @return a void
                ## 
                def max_quantity=(value)
                    @max_quantity = value
                end
                ## 
                ## Gets the meter property value. The meter property
                ## @return a meter
                ## 
                def meter
                    return @meter
                end
                ## 
                ## Sets the meter property value. The meter property
                ## @param value Value to set for the meter property.
                ## @return a void
                ## 
                def meter=(value)
                    @meter = value
                end
                ## 
                ## Gets the meterId property value. The meterId property
                ## @return a string
                ## 
                def meter_id
                    return @meter_id
                end
                ## 
                ## Sets the meterId property value. The meterId property
                ## @param value Value to set for the meterId property.
                ## @return a void
                ## 
                def meter_id=(value)
                    @meter_id = value
                end
                ## 
                ## Gets the minQuantity property value. The minQuantity property
                ## @return a integer
                ## 
                def min_quantity
                    return @min_quantity
                end
                ## 
                ## Sets the minQuantity property value. The minQuantity property
                ## @param value Value to set for the minQuantity property.
                ## @return a void
                ## 
                def min_quantity=(value)
                    @min_quantity = value
                end
                ## 
                ## Gets the name property value. The name property
                ## @return a string
                ## 
                def name
                    return @name
                end
                ## 
                ## Sets the name property value. The name property
                ## @param value Value to set for the name property.
                ## @return a void
                ## 
                def name=(value)
                    @name = value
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
                ## Gets the planId property value. The planId property
                ## @return a string
                ## 
                def plan_id
                    return @plan_id
                end
                ## 
                ## Sets the planId property value. The planId property
                ## @param value Value to set for the planId property.
                ## @return a void
                ## 
                def plan_id=(value)
                    @plan_id = value
                end
                ## 
                ## Gets the priceType property value. The priceType property
                ## @return a plan_list_line_item_price_type
                ## 
                def price_type
                    return @price_type
                end
                ## 
                ## Sets the priceType property value. The priceType property
                ## @param value Value to set for the priceType property.
                ## @return a void
                ## 
                def price_type=(value)
                    @price_type = value
                end
                ## 
                ## Gets the prices property value. The prices property
                ## @return a plan_list_price_child_list
                ## 
                def prices
                    return @prices
                end
                ## 
                ## Sets the prices property value. The prices property
                ## @param value Value to set for the prices property.
                ## @return a void
                ## 
                def prices=(value)
                    @prices = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_boolean_value("allowChangingQuantity", @allow_changing_quantity)
                    writer.write_string_value("archivedAt", @archived_at)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_boolean_value("hasBeenPurchased", @has_been_purchased)
                    writer.write_string_value("id", @id)
                    writer.write_boolean_value("isActive", @is_active)
                    writer.write_boolean_value("isUnlimited", @is_unlimited)
                    writer.write_number_value("maxQuantity", @max_quantity)
                    writer.write_object_value("meter", @meter)
                    writer.write_string_value("meterId", @meter_id)
                    writer.write_number_value("minQuantity", @min_quantity)
                    writer.write_string_value("name", @name)
                    writer.write_string_value("nickname", @nickname)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_string_value("planId", @plan_id)
                    writer.write_object_value("priceType", @price_type)
                    writer.write_object_value("prices", @prices)
                    writer.write_string_value("slug", @slug)
                    writer.write_string_value("stripeProductId", @stripe_product_id)
                    writer.write_object_value("token", @token)
                    writer.write_number_value("tokenExpiryDays", @token_expiry_days)
                    writer.write_string_value("tokenId", @token_id)
                    writer.write_number_value("tokenQuantity", @token_quantity)
                    writer.write_string_value("unitLabel", @unit_label)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the slug property value. The slug property
                ## @return a string
                ## 
                def slug
                    return @slug
                end
                ## 
                ## Sets the slug property value. The slug property
                ## @param value Value to set for the slug property.
                ## @return a void
                ## 
                def slug=(value)
                    @slug = value
                end
                ## 
                ## Gets the stripeProductId property value. The stripeProductId property
                ## @return a string
                ## 
                def stripe_product_id
                    return @stripe_product_id
                end
                ## 
                ## Sets the stripeProductId property value. The stripeProductId property
                ## @param value Value to set for the stripeProductId property.
                ## @return a void
                ## 
                def stripe_product_id=(value)
                    @stripe_product_id = value
                end
                ## 
                ## Gets the token property value. The token property
                ## @return a token
                ## 
                def token
                    return @token
                end
                ## 
                ## Sets the token property value. The token property
                ## @param value Value to set for the token property.
                ## @return a void
                ## 
                def token=(value)
                    @token = value
                end
                ## 
                ## Gets the tokenExpiryDays property value. The tokenExpiryDays property
                ## @return a integer
                ## 
                def token_expiry_days
                    return @token_expiry_days
                end
                ## 
                ## Sets the tokenExpiryDays property value. The tokenExpiryDays property
                ## @param value Value to set for the tokenExpiryDays property.
                ## @return a void
                ## 
                def token_expiry_days=(value)
                    @token_expiry_days = value
                end
                ## 
                ## Gets the tokenId property value. The tokenId property
                ## @return a string
                ## 
                def token_id
                    return @token_id
                end
                ## 
                ## Sets the tokenId property value. The tokenId property
                ## @param value Value to set for the tokenId property.
                ## @return a void
                ## 
                def token_id=(value)
                    @token_id = value
                end
                ## 
                ## Gets the tokenQuantity property value. The tokenQuantity property
                ## @return a integer
                ## 
                def token_quantity
                    return @token_quantity
                end
                ## 
                ## Sets the tokenQuantity property value. The tokenQuantity property
                ## @param value Value to set for the tokenQuantity property.
                ## @return a void
                ## 
                def token_quantity=(value)
                    @token_quantity = value
                end
                ## 
                ## Gets the unitLabel property value. The unitLabel property
                ## @return a string
                ## 
                def unit_label
                    return @unit_label
                end
                ## 
                ## Sets the unitLabel property value. The unitLabel property
                ## @param value Value to set for the unitLabel property.
                ## @return a void
                ## 
                def unit_label=(value)
                    @unit_label = value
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
