require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class InvoiceParentSubscriptionDetails
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The metadata property
                @metadata
                ## 
                # The subscription property
                @subscription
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
                ## Instantiates a new InvoiceParentSubscriptionDetails and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a invoice_parent_subscription_details
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return InvoiceParentSubscriptionDetails.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "metadata" => lambda {|n| @metadata = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoiceParentSubscriptionMetadata.create_from_discriminator_value(pn) }) },
                        "subscription" => lambda {|n| @subscription = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the metadata property value. The metadata property
                ## @return a invoice_parent_subscription_metadata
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
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_object_value("metadata", @metadata)
                    writer.write_string_value("subscription", @subscription)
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
            end
        end
    end
end
