require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CheckEntitlementsSchemaData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The entitlements property
                @entitlements
                ## 
                # The signature property
                @signature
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
                ## Instantiates a new CheckEntitlementsSchemaData and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a check_entitlements_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CheckEntitlementsSchemaData.new
                end
                ## 
                ## Gets the entitlements property value. The entitlements property
                ## @return a data_entitlements
                ## 
                def entitlements
                    return @entitlements
                end
                ## 
                ## Sets the entitlements property value. The entitlements property
                ## @param value Value to set for the entitlements property.
                ## @return a void
                ## 
                def entitlements=(value)
                    @entitlements = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "entitlements" => lambda {|n| @entitlements = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::DataEntitlements.create_from_discriminator_value(pn) }) },
                        "signature" => lambda {|n| @signature = n.get_string_value() },
                    }
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_collection_of_object_values("entitlements", @entitlements)
                    writer.write_string_value("signature", @signature)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the signature property value. The signature property
                ## @return a string
                ## 
                def signature
                    return @signature
                end
                ## 
                ## Sets the signature property value. The signature property
                ## @param value Value to set for the signature property.
                ## @return a void
                ## 
                def signature=(value)
                    @signature = value
                end
            end
        end
    end
end
