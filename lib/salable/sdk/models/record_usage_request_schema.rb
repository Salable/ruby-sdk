require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class RecordUsageRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The increment property
                @increment
                ## 
                # The meterSlug property
                @meter_slug
                ## 
                # Owner value to record usage for.
                @owner
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a record_usage_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return RecordUsageRequestSchema.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "increment" => lambda {|n| @increment = n.get_number_value() },
                        "meterSlug" => lambda {|n| @meter_slug = n.get_string_value() },
                        "owner" => lambda {|n| @owner = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the increment property value. The increment property
                ## @return a integer
                ## 
                def increment
                    return @increment
                end
                ## 
                ## Sets the increment property value. The increment property
                ## @param value Value to set for the increment property.
                ## @return a void
                ## 
                def increment=(value)
                    @increment = value
                end
                ## 
                ## Gets the meterSlug property value. The meterSlug property
                ## @return a string
                ## 
                def meter_slug
                    return @meter_slug
                end
                ## 
                ## Sets the meterSlug property value. The meterSlug property
                ## @param value Value to set for the meterSlug property.
                ## @return a void
                ## 
                def meter_slug=(value)
                    @meter_slug = value
                end
                ## 
                ## Gets the owner property value. Owner value to record usage for.
                ## @return a string
                ## 
                def owner
                    return @owner
                end
                ## 
                ## Sets the owner property value. Owner value to record usage for.
                ## @param value Value to set for the owner property.
                ## @return a void
                ## 
                def owner=(value)
                    @owner = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_number_value("increment", @increment)
                    writer.write_string_value("meterSlug", @meter_slug)
                    writer.write_string_value("owner", @owner)
                end
            end
        end
    end
end
