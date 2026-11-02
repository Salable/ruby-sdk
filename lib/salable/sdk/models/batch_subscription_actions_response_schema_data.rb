require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class BatchSubscriptionActionsResponseSchemaData
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The failed property
                @failed
                ## 
                # The results property
                @results
                ## 
                # The skipped property
                @skipped
                ## 
                # The succeeded property
                @succeeded
                ## 
                # The total property
                @total
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a batch_subscription_actions_response_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return BatchSubscriptionActionsResponseSchemaData.new
                end
                ## 
                ## Gets the failed property value. The failed property
                ## @return a double
                ## 
                def failed
                    return @failed
                end
                ## 
                ## Sets the failed property value. The failed property
                ## @param value Value to set for the failed property.
                ## @return a void
                ## 
                def failed=(value)
                    @failed = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "failed" => lambda {|n| @failed = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                        "results" => lambda {|n| @results = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::BatchSubscriptionActionsResponseSchemaDataResult.create_from_discriminator_value(pn) }) },
                        "skipped" => lambda {|n| @skipped = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                        "succeeded" => lambda {|n| @succeeded = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                        "total" => lambda {|n| @total = n.get_object_value(lambda {|pn| Double.create_from_discriminator_value(pn) }) },
                    }
                end
                ## 
                ## Gets the results property value. The results property
                ## @return a batch_subscription_actions_response_schema_data_result
                ## 
                def results
                    return @results
                end
                ## 
                ## Sets the results property value. The results property
                ## @param value Value to set for the results property.
                ## @return a void
                ## 
                def results=(value)
                    @results = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_object_value("failed", @failed)
                    writer.write_collection_of_object_values("results", @results)
                    writer.write_object_value("skipped", @skipped)
                    writer.write_object_value("succeeded", @succeeded)
                    writer.write_object_value("total", @total)
                end
                ## 
                ## Gets the skipped property value. The skipped property
                ## @return a double
                ## 
                def skipped
                    return @skipped
                end
                ## 
                ## Sets the skipped property value. The skipped property
                ## @param value Value to set for the skipped property.
                ## @return a void
                ## 
                def skipped=(value)
                    @skipped = value
                end
                ## 
                ## Gets the succeeded property value. The succeeded property
                ## @return a double
                ## 
                def succeeded
                    return @succeeded
                end
                ## 
                ## Sets the succeeded property value. The succeeded property
                ## @param value Value to set for the succeeded property.
                ## @return a void
                ## 
                def succeeded=(value)
                    @succeeded = value
                end
                ## 
                ## Gets the total property value. The total property
                ## @return a double
                ## 
                def total
                    return @total
                end
                ## 
                ## Sets the total property value. The total property
                ## @param value Value to set for the total property.
                ## @return a void
                ## 
                def total=(value)
                    @total = value
                end
            end
        end
    end
end
