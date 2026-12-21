require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class InvoiceLineParent
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The subscription_item_details property
                @subscription_item_details
                ## 
                # The type property
                @type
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
                ## Instantiates a new InvoiceLineParent and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a invoice_line_parent
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return InvoiceLineParent.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "subscription_item_details" => lambda {|n| @subscription_item_details = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoiceSubscriptionItemDetails.create_from_discriminator_value(pn) }) },
                        "type" => lambda {|n| @type = n.get_string_value() },
                    }
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_object_value("subscription_item_details", @subscription_item_details)
                    writer.write_string_value("type", @type)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the subscription_item_details property value. The subscription_item_details property
                ## @return a invoice_subscription_item_details
                ## 
                def subscription_item_details
                    return @subscription_item_details
                end
                ## 
                ## Sets the subscription_item_details property value. The subscription_item_details property
                ## @param value Value to set for the subscription_item_details property.
                ## @return a void
                ## 
                def subscription_item_details=(value)
                    @subscription_item_details = value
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
            end
        end
    end
end
