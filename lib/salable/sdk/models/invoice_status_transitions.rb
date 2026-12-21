require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class InvoiceStatusTransitions
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The finalized_at property
                @finalized_at
                ## 
                # The paid_at property
                @paid_at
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
                ## Instantiates a new InvoiceStatusTransitions and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a invoice_status_transitions
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return InvoiceStatusTransitions.new
                end
                ## 
                ## Gets the finalized_at property value. The finalized_at property
                ## @return a integer
                ## 
                def finalized_at
                    return @finalized_at
                end
                ## 
                ## Sets the finalized_at property value. The finalized_at property
                ## @param value Value to set for the finalized_at property.
                ## @return a void
                ## 
                def finalized_at=(value)
                    @finalized_at = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "finalized_at" => lambda {|n| @finalized_at = n.get_number_value() },
                        "paid_at" => lambda {|n| @paid_at = n.get_number_value() },
                    }
                end
                ## 
                ## Gets the paid_at property value. The paid_at property
                ## @return a integer
                ## 
                def paid_at
                    return @paid_at
                end
                ## 
                ## Sets the paid_at property value. The paid_at property
                ## @param value Value to set for the paid_at property.
                ## @return a void
                ## 
                def paid_at=(value)
                    @paid_at = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_number_value("finalized_at", @finalized_at)
                    writer.write_number_value("paid_at", @paid_at)
                    writer.write_additional_data(@additional_data)
                end
            end
        end
    end
end
