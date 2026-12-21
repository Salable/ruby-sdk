require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class UsageRecordSummary
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The count property
                @count
                ## 
                # The createdAt property
                @created_at
                ## 
                # The id property
                @id
                ## 
                # The organisation property
                @organisation
                ## 
                # The ownerId property
                @owner_id
                ## 
                # The recordedAt property
                @recorded_at
                ## 
                # The updatedAt property
                @updated_at
                ## 
                # The usageId property
                @usage_id
                ## 
                ## Gets the count property value. The count property
                ## @return a integer
                ## 
                def count
                    return @count
                end
                ## 
                ## Sets the count property value. The count property
                ## @param value Value to set for the count property.
                ## @return a void
                ## 
                def count=(value)
                    @count = value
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
                ## @return a usage_record_summary
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return UsageRecordSummary.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "count" => lambda {|n| @count = n.get_number_value() },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "ownerId" => lambda {|n| @owner_id = n.get_string_value() },
                        "recordedAt" => lambda {|n| @recorded_at = n.get_object_value(lambda {|pn| Salable::SDK::Models::UsageRecordSummaryRecordedAt.create_from_discriminator_value(pn) }) },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
                        "usageId" => lambda {|n| @usage_id = n.get_string_value() },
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
                ## Gets the recordedAt property value. The recordedAt property
                ## @return a usage_record_summary_recorded_at
                ## 
                def recorded_at
                    return @recorded_at
                end
                ## 
                ## Sets the recordedAt property value. The recordedAt property
                ## @param value Value to set for the recordedAt property.
                ## @return a void
                ## 
                def recorded_at=(value)
                    @recorded_at = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_number_value("count", @count)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("id", @id)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_string_value("ownerId", @owner_id)
                    writer.write_object_value("recordedAt", @recorded_at)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_string_value("usageId", @usage_id)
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
                ## 
                ## Gets the usageId property value. The usageId property
                ## @return a string
                ## 
                def usage_id
                    return @usage_id
                end
                ## 
                ## Sets the usageId property value. The usageId property
                ## @param value Value to set for the usageId property.
                ## @return a void
                ## 
                def usage_id=(value)
                    @usage_id = value
                end
            end
        end
    end
end
