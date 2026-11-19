require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreateCartItemRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The ID of the cart to add this item to. The cart's status must be active.
                @cart_id
                ## 
                # The grantee to assign this cart item to. Pass any identifier like a user ID to assign to an individual grantee. If the value is not provided, the cart `owner` is used. To assign to a group, pass a group ID prefixed with `grp_`, useful for onboarding entire teams (only applicable to per-seat). The grantee will receive access to the plan's when the subscription is active.
                @grantee
                ## 
                # The billing interval for this cart item. One of `day`, `week`, `month`, `year`. If the cart already has an interval set, this value must match it.
                @interval
                ## 
                # The number of intervals between billing cycles. If the cart already has an interval count set, this value must match it.
                @interval_count
                ## 
                # Optional per-line-item configuration, keyed by line item slug. Use this to set the quantity for per-seat line items. Not applicable to metered line items or per-seat line items with a flat-rate billing scheme.
                @metadata
                ## 
                # The ID of the plan to add to the cart. Each plan can only appear once per cart.
                @plan_id
                ## 
                ## Gets the cartId property value. The ID of the cart to add this item to. The cart's status must be active.
                ## @return a string
                ## 
                def cart_id
                    return @cart_id
                end
                ## 
                ## Sets the cartId property value. The ID of the cart to add this item to. The cart's status must be active.
                ## @param value Value to set for the cartId property.
                ## @return a void
                ## 
                def cart_id=(value)
                    @cart_id = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_cart_item_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreateCartItemRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "cartId" => lambda {|n| @cart_id = n.get_string_value() },
                        "grantee" => lambda {|n| @grantee = n.get_string_value() },
                        "interval" => lambda {|n| @interval = n.get_object_value(lambda {|pn| Salable::SDK::Models::CreateCartItemRequestSchemaInterval.create_from_discriminator_value(pn) }) },
                        "intervalCount" => lambda {|n| @interval_count = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                        "metadata" => lambda {|n| @metadata = n.get_object_value(lambda {|pn| Salable::SDK::Models::CreateCartItemRequestSchemaMetadata2.create_from_discriminator_value(pn) }) },
                        "planId" => lambda {|n| @plan_id = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the grantee property value. The grantee to assign this cart item to. Pass any identifier like a user ID to assign to an individual grantee. If the value is not provided, the cart `owner` is used. To assign to a group, pass a group ID prefixed with `grp_`, useful for onboarding entire teams (only applicable to per-seat). The grantee will receive access to the plan's when the subscription is active.
                ## @return a string
                ## 
                def grantee
                    return @grantee
                end
                ## 
                ## Sets the grantee property value. The grantee to assign this cart item to. Pass any identifier like a user ID to assign to an individual grantee. If the value is not provided, the cart `owner` is used. To assign to a group, pass a group ID prefixed with `grp_`, useful for onboarding entire teams (only applicable to per-seat). The grantee will receive access to the plan's when the subscription is active.
                ## @param value Value to set for the grantee property.
                ## @return a void
                ## 
                def grantee=(value)
                    @grantee = value
                end
                ## 
                ## Gets the interval property value. The billing interval for this cart item. One of `day`, `week`, `month`, `year`. If the cart already has an interval set, this value must match it.
                ## @return a create_cart_item_request_schema_interval
                ## 
                def interval
                    return @interval
                end
                ## 
                ## Sets the interval property value. The billing interval for this cart item. One of `day`, `week`, `month`, `year`. If the cart already has an interval set, this value must match it.
                ## @param value Value to set for the interval property.
                ## @return a void
                ## 
                def interval=(value)
                    @interval = value
                end
                ## 
                ## Gets the intervalCount property value. The number of intervals between billing cycles. If the cart already has an interval count set, this value must match it.
                ## @return a double
                ## 
                def interval_count
                    return @interval_count
                end
                ## 
                ## Sets the intervalCount property value. The number of intervals between billing cycles. If the cart already has an interval count set, this value must match it.
                ## @param value Value to set for the intervalCount property.
                ## @return a void
                ## 
                def interval_count=(value)
                    @interval_count = value
                end
                ## 
                ## Gets the metadata property value. Optional per-line-item configuration, keyed by line item slug. Use this to set the quantity for per-seat line items. Not applicable to metered line items or per-seat line items with a flat-rate billing scheme.
                ## @return a create_cart_item_request_schema_metadata2
                ## 
                def metadata
                    return @metadata
                end
                ## 
                ## Sets the metadata property value. Optional per-line-item configuration, keyed by line item slug. Use this to set the quantity for per-seat line items. Not applicable to metered line items or per-seat line items with a flat-rate billing scheme.
                ## @param value Value to set for the metadata property.
                ## @return a void
                ## 
                def metadata=(value)
                    @metadata = value
                end
                ## 
                ## Gets the planId property value. The ID of the plan to add to the cart. Each plan can only appear once per cart.
                ## @return a string
                ## 
                def plan_id
                    return @plan_id
                end
                ## 
                ## Sets the planId property value. The ID of the plan to add to the cart. Each plan can only appear once per cart.
                ## @param value Value to set for the planId property.
                ## @return a void
                ## 
                def plan_id=(value)
                    @plan_id = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("cartId", @cart_id)
                    writer.write_string_value("grantee", @grantee)
                    writer.write_object_value("interval", @interval)
                    writer.write_object_value("intervalCount", @interval_count)
                    writer.write_object_value("metadata", @metadata)
                    writer.write_string_value("planId", @plan_id)
                end
            end
        end
    end
end
