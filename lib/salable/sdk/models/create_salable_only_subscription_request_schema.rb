require 'date'
require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreateSalableOnlySubscriptionRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # When `true`, the subscription will be cancelled at the end of the current billing period rather than renewing. Required and must be `true` when `expiryDate` is provided without an `interval`.
                @cancel_at_period_end
                ## 
                # A future ISO 8601 date-time with a timezone offset or `Z`. The value is stored and compared in UTC. When `interval` is omitted, `cancelAtPeriodEnd` must be `true`. Cannot be used together with `isPerpetual`.
                @expiry_date
                ## 
                # When `true`, tier-tag conflicts between requested plans or an owner's active subscriptions are ignored.
                @ignore_tier_tag_restrictions
                ## 
                # The billing interval for the subscription. One of `day`, `week`, `month`, `year`.
                @interval
                ## 
                # The number of intervals between each billing cycle. For example, `2` with interval `month` means every 2 months.
                @interval_count
                ## 
                # When `true`, the subscription never expires. Cannot be used together with `expiryDate` or `cancelAtPeriodEnd`.
                @is_perpetual
                ## 
                # An owner is the tenant a subscription, cart, receipt, or usage record belongs to. Usually a team, organization, or workspace ID, or the user ID for single-user products.
                @owner
                ## 
                # The plans to include in this subscription. At least one plan is required.
                @plans
                ## 
                ## Gets the cancelAtPeriodEnd property value. When `true`, the subscription will be cancelled at the end of the current billing period rather than renewing. Required and must be `true` when `expiryDate` is provided without an `interval`.
                ## @return a boolean
                ## 
                def cancel_at_period_end
                    return @cancel_at_period_end
                end
                ## 
                ## Sets the cancelAtPeriodEnd property value. When `true`, the subscription will be cancelled at the end of the current billing period rather than renewing. Required and must be `true` when `expiryDate` is provided without an `interval`.
                ## @param value Value to set for the cancelAtPeriodEnd property.
                ## @return a void
                ## 
                def cancel_at_period_end=(value)
                    @cancel_at_period_end = value
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_salable_only_subscription_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreateSalableOnlySubscriptionRequestSchema.new
                end
                ## 
                ## Gets the expiryDate property value. A future ISO 8601 date-time with a timezone offset or `Z`. The value is stored and compared in UTC. When `interval` is omitted, `cancelAtPeriodEnd` must be `true`. Cannot be used together with `isPerpetual`.
                ## @return a date_time
                ## 
                def expiry_date
                    return @expiry_date
                end
                ## 
                ## Sets the expiryDate property value. A future ISO 8601 date-time with a timezone offset or `Z`. The value is stored and compared in UTC. When `interval` is omitted, `cancelAtPeriodEnd` must be `true`. Cannot be used together with `isPerpetual`.
                ## @param value Value to set for the expiryDate property.
                ## @return a void
                ## 
                def expiry_date=(value)
                    @expiry_date = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "cancelAtPeriodEnd" => lambda {|n| @cancel_at_period_end = n.get_boolean_value() },
                        "expiryDate" => lambda {|n| @expiry_date = n.get_date_time_value() },
                        "ignoreTierTagRestrictions" => lambda {|n| @ignore_tier_tag_restrictions = n.get_boolean_value() },
                        "interval" => lambda {|n| @interval = n.get_enum_value(Salable::SDK::Models::CreateSalableOnlySubscriptionRequestSchemaInterval) },
                        "intervalCount" => lambda {|n| @interval_count = n.get_float_value() },
                        "isPerpetual" => lambda {|n| @is_perpetual = n.get_boolean_value() },
                        "owner" => lambda {|n| @owner = n.get_string_value() },
                        "plans" => lambda {|n| @plans = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::Plans.create_from_discriminator_value(pn) }) },
                    }
                end
                ## 
                ## Gets the ignoreTierTagRestrictions property value. When `true`, tier-tag conflicts between requested plans or an owner's active subscriptions are ignored.
                ## @return a boolean
                ## 
                def ignore_tier_tag_restrictions
                    return @ignore_tier_tag_restrictions
                end
                ## 
                ## Sets the ignoreTierTagRestrictions property value. When `true`, tier-tag conflicts between requested plans or an owner's active subscriptions are ignored.
                ## @param value Value to set for the ignoreTierTagRestrictions property.
                ## @return a void
                ## 
                def ignore_tier_tag_restrictions=(value)
                    @ignore_tier_tag_restrictions = value
                end
                ## 
                ## Gets the interval property value. The billing interval for the subscription. One of `day`, `week`, `month`, `year`.
                ## @return a create_salable_only_subscription_request_schema_interval
                ## 
                def interval
                    return @interval
                end
                ## 
                ## Sets the interval property value. The billing interval for the subscription. One of `day`, `week`, `month`, `year`.
                ## @param value Value to set for the interval property.
                ## @return a void
                ## 
                def interval=(value)
                    @interval = value
                end
                ## 
                ## Gets the intervalCount property value. The number of intervals between each billing cycle. For example, `2` with interval `month` means every 2 months.
                ## @return a double
                ## 
                def interval_count
                    return @interval_count
                end
                ## 
                ## Sets the intervalCount property value. The number of intervals between each billing cycle. For example, `2` with interval `month` means every 2 months.
                ## @param value Value to set for the intervalCount property.
                ## @return a void
                ## 
                def interval_count=(value)
                    @interval_count = value
                end
                ## 
                ## Gets the isPerpetual property value. When `true`, the subscription never expires. Cannot be used together with `expiryDate` or `cancelAtPeriodEnd`.
                ## @return a boolean
                ## 
                def is_perpetual
                    return @is_perpetual
                end
                ## 
                ## Sets the isPerpetual property value. When `true`, the subscription never expires. Cannot be used together with `expiryDate` or `cancelAtPeriodEnd`.
                ## @param value Value to set for the isPerpetual property.
                ## @return a void
                ## 
                def is_perpetual=(value)
                    @is_perpetual = value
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
                ## Gets the plans property value. The plans to include in this subscription. At least one plan is required.
                ## @return a plans
                ## 
                def plans
                    return @plans
                end
                ## 
                ## Sets the plans property value. The plans to include in this subscription. At least one plan is required.
                ## @param value Value to set for the plans property.
                ## @return a void
                ## 
                def plans=(value)
                    @plans = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_boolean_value("cancelAtPeriodEnd", @cancel_at_period_end)
                    writer.write_date_time_value("expiryDate", @expiry_date)
                    writer.write_boolean_value("ignoreTierTagRestrictions", @ignore_tier_tag_restrictions)
                    writer.write_enum_value("interval", @interval)
                    writer.write_float_value("intervalCount", @interval_count)
                    writer.write_boolean_value("isPerpetual", @is_perpetual)
                    writer.write_string_value("owner", @owner)
                    writer.write_collection_of_object_values("plans", @plans)
                end
            end
        end
    end
end
