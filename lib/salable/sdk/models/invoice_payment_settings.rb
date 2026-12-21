require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class InvoicePaymentSettings
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The payment_method_options property
                @payment_method_options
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
                ## Instantiates a new InvoicePaymentSettings and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a invoice_payment_settings
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return InvoicePaymentSettings.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "payment_method_options" => lambda {|n| @payment_method_options = n.get_object_value(lambda {|pn| Salable::SDK::Models::InvoicePaymentMethodOptions.create_from_discriminator_value(pn) }) },
                    }
                end
                ## 
                ## Gets the payment_method_options property value. The payment_method_options property
                ## @return a invoice_payment_method_options
                ## 
                def payment_method_options
                    return @payment_method_options
                end
                ## 
                ## Sets the payment_method_options property value. The payment_method_options property
                ## @param value Value to set for the payment_method_options property.
                ## @return a void
                ## 
                def payment_method_options=(value)
                    @payment_method_options = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_object_value("payment_method_options", @payment_method_options)
                    writer.write_additional_data(@additional_data)
                end
            end
        end
    end
end
