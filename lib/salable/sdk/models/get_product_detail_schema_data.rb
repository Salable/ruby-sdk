require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class GetProductDetailSchemaData
                include MicrosoftKiotaAbstractions::AdditionalDataHolder, MicrosoftKiotaAbstractions::Parsable
                ## 
                # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
                @additional_data
                ## 
                # The archivedAt property
                @archived_at
                ## 
                # The createdAt property
                @created_at
                ## 
                # The id property
                @id
                ## 
                # The isActive property
                @is_active
                ## 
                # The name property
                @name
                ## 
                # The organisation property
                @organisation
                ## 
                # The plans property
                @plans
                ## 
                # The settings property
                @settings
                ## 
                # The updatedAt property
                @updated_at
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
                ## Gets the archivedAt property value. The archivedAt property
                ## @return a string
                ## 
                def archived_at
                    return @archived_at
                end
                ## 
                ## Sets the archivedAt property value. The archivedAt property
                ## @param value Value to set for the archivedAt property.
                ## @return a void
                ## 
                def archived_at=(value)
                    @archived_at = value
                end
                ## 
                ## Instantiates a new GetProductDetailSchemaData and sets the default values.
                ## @return a void
                ## 
                def initialize()
                    @additional_data = Hash.new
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
                ## @return a get_product_detail_schema_data
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return GetProductDetailSchemaData.new
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "archivedAt" => lambda {|n| @archived_at = n.get_string_value() },
                        "createdAt" => lambda {|n| @created_at = n.get_string_value() },
                        "id" => lambda {|n| @id = n.get_string_value() },
                        "isActive" => lambda {|n| @is_active = n.get_boolean_value() },
                        "name" => lambda {|n| @name = n.get_string_value() },
                        "organisation" => lambda {|n| @organisation = n.get_string_value() },
                        "plans" => lambda {|n| @plans = n.get_object_value(lambda {|pn| Salable::SDK::Models::GetProductDetailSchemaDataPlansList.create_from_discriminator_value(pn) }) },
                        "settings" => lambda {|n| @settings = n.get_object_value(lambda {|pn| Salable::SDK::Models::Settings.create_from_discriminator_value(pn) }) },
                        "updatedAt" => lambda {|n| @updated_at = n.get_string_value() },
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
                ## Gets the isActive property value. The isActive property
                ## @return a boolean
                ## 
                def is_active
                    return @is_active
                end
                ## 
                ## Sets the isActive property value. The isActive property
                ## @param value Value to set for the isActive property.
                ## @return a void
                ## 
                def is_active=(value)
                    @is_active = value
                end
                ## 
                ## Gets the name property value. The name property
                ## @return a string
                ## 
                def name
                    return @name
                end
                ## 
                ## Sets the name property value. The name property
                ## @param value Value to set for the name property.
                ## @return a void
                ## 
                def name=(value)
                    @name = value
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
                ## Gets the plans property value. The plans property
                ## @return a get_product_detail_schema_data_plans_list
                ## 
                def plans
                    return @plans
                end
                ## 
                ## Sets the plans property value. The plans property
                ## @param value Value to set for the plans property.
                ## @return a void
                ## 
                def plans=(value)
                    @plans = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_string_value("archivedAt", @archived_at)
                    writer.write_string_value("createdAt", @created_at)
                    writer.write_string_value("id", @id)
                    writer.write_boolean_value("isActive", @is_active)
                    writer.write_string_value("name", @name)
                    writer.write_string_value("organisation", @organisation)
                    writer.write_object_value("plans", @plans)
                    writer.write_object_value("settings", @settings)
                    writer.write_string_value("updatedAt", @updated_at)
                    writer.write_additional_data(@additional_data)
                end
                ## 
                ## Gets the settings property value. The settings property
                ## @return a settings
                ## 
                def settings
                    return @settings
                end
                ## 
                ## Sets the settings property value. The settings property
                ## @param value Value to set for the settings property.
                ## @return a void
                ## 
                def settings=(value)
                    @settings = value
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
            end
        end
    end
end
