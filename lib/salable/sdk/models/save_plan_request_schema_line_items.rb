require 'date'
require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class SavePlanRequestSchemaLineItems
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
                # The billingScheme property
                @billing_scheme
                ## 
                # The id property
                @id
                ## 
                # The intervalType property
                @interval_type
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
                # The meterSlug property
                @meter_slug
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
                # The priceType property
                @price_type
                ## 
                # The prices property
                @prices
                ## 
                # The slug property
                @slug
                ## 
                # The tiersMode property
                @tiers_mode
                ## 
                # The tokenExpiryDays property
                @token_expiry_days
                ## 
                # The tokenQuantity property
                @token_quantity
                ## 
                # The tokenResetBehaviour property
                @token_reset_behaviour
                ## 
                # The tokenSlug property
                @token_slug
                ## 
                # The unitLabel property
                @unit_label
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
                ## @return a date_time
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
                ## Gets the billingScheme property value. The billingScheme property
                ## @return a save_plan_request_schema_line_items_billing_scheme
                ## 
                def billing_scheme
                    return @billing_scheme
                end
                ## 
                ## Sets the billingScheme property value. The billingScheme property
                ## @param value Value to set for the billingScheme property.
                ## @return a void
                ## 
                def billing_scheme=(value)
                    @billing_scheme = value
                end
                ## 
                ## Instantiates a new SavePlanRequestSchemaLineItems and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                    @allow_changing_quantity = false
                    @is_active = true
                    @is_unlimited = false
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a save_plan_request_schema_line_items
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return SavePlanRequestSchemaLineItems.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "allowChangingQuantity" => lambda {|n| @allow_changing_quantity = n.get_boolean_value() },
                        "archivedAt" => lambda {|n| @archived_at = n.get_date_time_value() },
                        "billingScheme" => lambda {|n| @billing_scheme = n.get_enum_value(Salable::SDK::Models::SavePlanRequestSchemaLineItemsBillingScheme) },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "intervalType" => lambda {|n| @interval_type = n.get_enum_value(Salable::SDK::Models::SavePlanRequestSchemaLineItemsIntervalType) },
                        "isActive" => lambda {|n| @is_active = n.get_boolean_value() },
                        "isUnlimited" => lambda {|n| @is_unlimited = n.get_boolean_value() },
                        "maxQuantity" => lambda {|n| @max_quantity = n.get_number_value() },
                        "meterSlug" => lambda {|n| @meter_slug = n.get_string_value() },
                        "minQuantity" => lambda {|n| @min_quantity = n.get_number_value() },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "nickname" => lambda {|n| @nickname = n.get_string_value() },
                        "priceType" => lambda {|n| @price_type = n.get_enum_value(Salable::SDK::Models::SavePlanRequestSchemaLineItemsPriceType) },
                        "prices" => lambda {|n| @prices = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::SavePlanRequestSchemaLineItemsPrices.create_from_discriminator_value(pn) }) },
                        "slug" => lambda {|n| @slug = n.get_string_value() },
                        "tiersMode" => lambda {|n| @tiers_mode = n.get_enum_value(Salable::SDK::Models::SavePlanRequestSchemaLineItemsTiersMode) },
                        "tokenExpiryDays" => lambda {|n| @token_expiry_days = n.get_number_value() },
                        "tokenQuantity" => lambda {|n| @token_quantity = n.get_number_value() },
                        "tokenResetBehaviour" => lambda {|n| @token_reset_behaviour = n.get_enum_value(Salable::SDK::Models::SavePlanRequestSchemaLineItemsTokenResetBehaviour) },
                        "tokenSlug" => lambda {|n| @token_slug = n.get_string_value() },
                        "unitLabel" => lambda {|n| @unit_label = n.get_string_value() },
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
                ## Gets the intervalType property value. The intervalType property
                ## @return a save_plan_request_schema_line_items_interval_type
                ## 
                def interval_type
                    return @interval_type
                end
                ## 
                ## Sets the intervalType property value. The intervalType property
                ## @param value Value to set for the intervalType property.
                ## @return a void
                ## 
                def interval_type=(value)
                    @interval_type = value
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
                ## Gets the meterSlug property value. The meterSlug property
                ## @return a string
                ## 
                def meter_slug
                    return @meter_slug
                end
                ## 
                ## Sets the meterSlug property value. The meterSlug property
                ## @param value Value to set for the meterSlug property.
                ## @return a void
                ## 
                def meter_slug=(value)
                    @meter_slug = value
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
                ## Gets the priceType property value. The priceType property
                ## @return a save_plan_request_schema_line_items_price_type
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
                ## @return a save_plan_request_schema_line_items_prices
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
                    writer.write_date_time_value("archivedAt", @archived_at)
                    writer.write_enum_value("billingScheme", @billing_scheme)
                    writer.write_string_value("id", @id)
                    writer.write_enum_value("intervalType", @interval_type)
                    writer.write_boolean_value("isActive", @is_active)
                    writer.write_boolean_value("isUnlimited", @is_unlimited)
                    writer.write_number_value("maxQuantity", @max_quantity)
                    writer.write_string_value("meterSlug", @meter_slug)
                    writer.write_number_value("minQuantity", @min_quantity)
                    writer.write_string_value("name", @name)
                    writer.write_string_value("nickname", @nickname)
                    writer.write_enum_value("priceType", @price_type)
                    writer.write_collection_of_object_values("prices", @prices)
                    writer.write_string_value("slug", @slug)
                    writer.write_enum_value("tiersMode", @tiers_mode)
                    writer.write_number_value("tokenExpiryDays", @token_expiry_days)
                    writer.write_number_value("tokenQuantity", @token_quantity)
                    writer.write_enum_value("tokenResetBehaviour", @token_reset_behaviour)
                    writer.write_string_value("tokenSlug", @token_slug)
                    writer.write_string_value("unitLabel", @unit_label)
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
                ## Gets the tiersMode property value. The tiersMode property
                ## @return a save_plan_request_schema_line_items_tiers_mode
                ## 
                def tiers_mode
                    return @tiers_mode
                end
                ## 
                ## Sets the tiersMode property value. The tiersMode property
                ## @param value Value to set for the tiersMode property.
                ## @return a void
                ## 
                def tiers_mode=(value)
                    @tiers_mode = value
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
                ## Gets the tokenResetBehaviour property value. The tokenResetBehaviour property
                ## @return a save_plan_request_schema_line_items_token_reset_behaviour
                ## 
                def token_reset_behaviour
                    return @token_reset_behaviour
                end
                ## 
                ## Sets the tokenResetBehaviour property value. The tokenResetBehaviour property
                ## @param value Value to set for the tokenResetBehaviour property.
                ## @return a void
                ## 
                def token_reset_behaviour=(value)
                    @token_reset_behaviour = value
                end
                ## 
                ## Gets the tokenSlug property value. The tokenSlug property
                ## @return a string
                ## 
                def token_slug
                    return @token_slug
                end
                ## 
                ## Sets the tokenSlug property value. The tokenSlug property
                ## @param value Value to set for the tokenSlug property.
                ## @return a void
                ## 
                def token_slug=(value)
                    @token_slug = value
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
            end
        end
    end
end
