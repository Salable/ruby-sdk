require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class InvoiceSubscriptionItemDetails
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The invoice_item property
                @invoice_item
                ## 
                # The proration property
                @proration
                ## 
                # The proration_details property
                @proration_details
                ## 
                # The subscription property
                @subscription
                ## 
                # The subscription_item property
                @subscription_item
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
                ## Instantiates a new InvoiceSubscriptionItemDetails and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a invoice_subscription_item_details
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return InvoiceSubscriptionItemDetails.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "invoice_item" => lambda {|n| @invoice_item = n.get_string_value() },
                        "proration" => lambda {|n| @proration = n.get_boolean_value() },
                        "proration_details" => lambda {|n| @proration_details = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoiceItemProrationDetails.create_from_discriminator_value(pn) }) },
                        "subscription" => lambda {|n| @subscription = n.get_string_value() },
                        "subscription_item" => lambda {|n| @subscription_item = n.get_string_value() },
                    }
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
                ## @return a invoice_item_proration_details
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
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("invoice_item", @invoice_item)
                    writer.write_boolean_value("proration", @proration)
                    writer.write_object_value("proration_details", @proration_details)
                    writer.write_string_value("subscription", @subscription)
                    writer.write_string_value("subscription_item", @subscription_item)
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
            end
        end
    end
end
