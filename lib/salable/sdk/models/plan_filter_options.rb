require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class PlanFilterOptions
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The currencies property
                @currencies
                ## 
                # The intervals property
                @intervals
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
                ## Instantiates a new PlanFilterOptions and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
                end
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a plan_filter_options
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return PlanFilterOptions.new
                end
                ## 
                ## Gets the currencies property value. The currencies property
                ## @return a string
                ## 
                def currencies
                    return @currencies
                end
                ## 
                ## Sets the currencies property value. The currencies property
                ## @param value Value to set for the currencies property.
                ## @return a void
                ## 
                def currencies=(value)
                    @currencies = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "currencies" => lambda {|n| @currencies = n.get_collection_of_primitive_values(String) },
                        "intervals" => lambda {|n| @intervals = n.get_collection_of_object_values(lambda {|pn| Salable::SDK::Models::PlanInterval.create_from_discriminator_value(pn) }) },
                    }
                end
                ## 
                ## Gets the intervals property value. The intervals property
                ## @return a plan_interval
                ## 
                def intervals
                    return @intervals
                end
                ## 
                ## Sets the intervals property value. The intervals property
                ## @param value Value to set for the intervals property.
                ## @return a void
                ## 
                def intervals=(value)
                    @intervals = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_collection_of_primitive_values("currencies", @currencies)
                    writer.write_collection_of_object_values("intervals", @intervals)
                    writer.write_additional_data(@additional_data)
                end
            end
        end
    end
end
