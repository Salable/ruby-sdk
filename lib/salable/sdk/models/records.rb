require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class Records
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The expiresAt property
                @expires_at
                ## 
                # The recordId property
                @record_id
                ## 
                # The remaining property
                @remaining
                ## 
                # The source property
                @source
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a records
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return Records.new
                end
                ## 
                ## Gets the expiresAt property value. The expiresAt property
                ## @return a string
                ## 
                def expires_at
                    return @expires_at
                end
                ## 
                ## Sets the expiresAt property value. The expiresAt property
                ## @param value Value to set for the expiresAt property.
                ## @return a void
                ## 
                def expires_at=(value)
                    @expires_at = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "expiresAt" => lambda {|n| @expires_at = n.get_string_value() },
                        "recordId" => lambda {|n| @record_id = n.get_string_value() },
                        "remaining" => lambda {|n| @remaining = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                        "source" => lambda {|n| @source = n.get_object_value(lambda {|pn| Salable::SDK::Models::RecordsSource.create_from_discriminator_value(pn) }) },
                    }
                end
                ## 
                ## Gets the recordId property value. The recordId property
                ## @return a string
                ## 
                def record_id
                    return @record_id
                end
                ## 
                ## Sets the recordId property value. The recordId property
                ## @param value Value to set for the recordId property.
                ## @return a void
                ## 
                def record_id=(value)
                    @record_id = value
                end
                ## 
                ## Gets the remaining property value. The remaining property
                ## @return a double
                ## 
                def remaining
                    return @remaining
                end
                ## 
                ## Sets the remaining property value. The remaining property
                ## @param value Value to set for the remaining property.
                ## @return a void
                ## 
                def remaining=(value)
                    @remaining = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("expiresAt", @expires_at)
                    writer.write_string_value("recordId", @record_id)
                    writer.write_object_value("remaining", @remaining)
                    writer.write_object_value("source", @source)
                end
                ## 
                ## Gets the source property value. The source property
                ## @return a records_source
                ## 
                def source
                    return @source
                end
                ## 
                ## Sets the source property value. The source property
                ## @param value Value to set for the source property.
                ## @return a void
                ## 
                def source=(value)
                    @source = value
                end
            end
        end
    end
end
