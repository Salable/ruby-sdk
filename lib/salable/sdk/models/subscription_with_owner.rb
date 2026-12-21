require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class SubscriptionWithOwner
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The cancelAtPeriodEnd property
                @cancel_at_period_end
                ## 
                # The cancelledAt property
                @cancelled_at
                ## 
                # The createdAt property
                @created_at
                ## 
                # The currencyShortCode property
                @currency_short_code
                ## 
                # The customerId property
                @customer_id
                ## 
                # The id property
                @id
                ## 
                # The intervalCount property
                @interval_count
                ## 
                # The isPerpetual property
                @is_perpetual
                ## 
                # The isSalableOnly property
                @is_salable_only
                ## 
                # The organisation property
                @organisation
                ## 
                # The owner property
                @owner
                ## 
                # The ownerId property
                @owner_id
                ## 
                # The startDate property
                @start_date
                ## 
                # The status property
                @status
                ## 
                # The stripeSubscriptionId property
                @stripe_subscription_id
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
                ## Gets the cancelAtPeriodEnd property value. The cancelAtPeriodEnd property
                ## @return a boolean
                ## 
                def cancel_at_period_end
                    return @cancel_at_period_end
                end
                ## 
                ## Sets the cancelAtPeriodEnd property value. The cancelAtPeriodEnd property
                ## @param value Value to set for the cancelAtPeriodEnd property.
                ## @return a void
                ## 
                def cancel_at_period_end=(value)
                    @cancel_at_period_end = value
                end
                ## 
                ## Gets the cancelledAt property value. The cancelledAt property
                ## @return a string
                ## 
                def cancelled_at
                    return @cancelled_at
                end
                ## 
                ## Sets the cancelledAt property value. The cancelledAt property
                ## @param value Value to set for the cancelledAt property.
                ## @return a void
                ## 
                def cancelled_at=(value)
                    @cancelled_at = value
                end
                ## 
                ## Instantiates a new SubscriptionWithOwner and sets the default values.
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
                ## @return a subscription_with_owner
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return SubscriptionWithOwner.new
                end
                ## 
                ## Gets the currencyShortCode property value. The currencyShortCode property
                ## @return a string
                ## 
                def currency_short_code
                    return @currency_short_code
                end
                ## 
                ## Sets the currencyShortCode property value. The currencyShortCode property
                ## @param value Value to set for the currencyShortCode property.
                ## @return a void
                ## 
                def currency_short_code=(value)
                    @currency_short_code = value
                end
                ## 
                ## Gets the customerId property value. The customerId property
                ## @return a string
                ## 
                def customer_id
                    return @customer_id
                end
                ## 
                ## Sets the customerId property value. The customerId property
                ## @param value Value to set for the customerId property.
                ## @return a void
                ## 
                def customer_id=(value)
                    @customer_id = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "cancelAtPeriodEnd" => lambda {|n| @cancel_at_period_end = n.get_boolean_value() },
                        "cancelledAt" => lambda {|n| @cancelled_at = n.get_string_value() },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "currencyShortCode" => lambda {|n| @currency_short_code = n.get_string_value() },
                        "customerId" => lambda {|n| @customer_id = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "intervalCount" => lambda {|n| @interval_count = n.get_number_value() },
                        "isPerpetual" => lambda {|n| @is_perpetual = n.get_boolean_value() },
                        "isSalableOnly" => lambda {|n| @is_salable_only = n.get_boolean_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "owner" => lambda {|n| @owner = n.get_object_value(lambda {|pn| Salable::SDK::Models::PlanSubscriptionOwner.create_from_discriminator_value(pn) }) },
                        "ownerId" => lambda {|n| @owner_id = n.get_string_value() },
                        "startDate" => lambda {|n| @start_date = n.get_string_value() },
                        "status" => lambda {|n| @status = n.get_string_value() },
                        "stripeSubscriptionId" => lambda {|n| @stripe_subscription_id = n.get_string_value() },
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
                ## Gets the isPerpetual property value. The isPerpetual property
                ## @return a boolean
                ## 
                def is_perpetual
                    return @is_perpetual
                end
                ## 
                ## Sets the isPerpetual property value. The isPerpetual property
                ## @param value Value to set for the isPerpetual property.
                ## @return a void
                ## 
                def is_perpetual=(value)
                    @is_perpetual = value
                end
                ## 
                ## Gets the isSalableOnly property value. The isSalableOnly property
                ## @return a boolean
                ## 
                def is_salable_only
                    return @is_salable_only
                end
                ## 
                ## Sets the isSalableOnly property value. The isSalableOnly property
                ## @param value Value to set for the isSalableOnly property.
                ## @return a void
                ## 
                def is_salable_only=(value)
                    @is_salable_only = value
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
                ## Gets the owner property value. The owner property
                ## @return a plan_subscription_owner
                ## 
                def owner
                    return @owner
                end
                ## 
                ## Sets the owner property value. The owner property
                ## @param value Value to set for the owner property.
                ## @return a void
                ## 
                def owner=(value)
                    @owner = value
                end
                ## 
                ## Gets the ownerId property value. The ownerId property
                ## @return a string
                ## 
                def owner_id
                    return @owner_id
                end
                ## 
                ## Sets the ownerId property value. The ownerId property
                ## @param value Value to set for the ownerId property.
                ## @return a void
                ## 
                def owner_id=(value)
                    @owner_id = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_boolean_value("cancelAtPeriodEnd", @cancel_at_period_end)
                    writer.write_string_value("cancelledAt", @cancelled_at)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("currencyShortCode", @currency_short_code)
                    writer.write_string_value("customerId", @customer_id)
                    writer.write_string_value("id", @id)
                    writer.write_number_value("intervalCount", @interval_count)
                    writer.write_boolean_value("isPerpetual", @is_perpetual)
                    writer.write_boolean_value("isSalableOnly", @is_salable_only)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_object_value("owner", @owner)
                    writer.write_string_value("ownerId", @owner_id)
                    writer.write_string_value("startDate", @start_date)
                    writer.write_string_value("status", @status)
                    writer.write_string_value("stripeSubscriptionId", @stripe_subscription_id)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the startDate property value. The startDate property
                ## @return a string
                ## 
                def start_date
                    return @start_date
                end
                ## 
                ## Sets the startDate property value. The startDate property
                ## @param value Value to set for the startDate property.
                ## @return a void
                ## 
                def start_date=(value)
                    @start_date = value
                end
                ## 
                ## Gets the status property value. The status property
                ## @return a string
                ## 
                def status
                    return @status
                end
                ## 
                ## Sets the status property value. The status property
                ## @param value Value to set for the status property.
                ## @return a void
                ## 
                def status=(value)
                    @status = value
                end
                ## 
                ## Gets the stripeSubscriptionId property value. The stripeSubscriptionId property
                ## @return a string
                ## 
                def stripe_subscription_id
                    return @stripe_subscription_id
                end
                ## 
                ## Sets the stripeSubscriptionId property value. The stripeSubscriptionId property
                ## @param value Value to set for the stripeSubscriptionId property.
                ## @return a void
                ## 
                def stripe_subscription_id=(value)
                    @stripe_subscription_id = value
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
