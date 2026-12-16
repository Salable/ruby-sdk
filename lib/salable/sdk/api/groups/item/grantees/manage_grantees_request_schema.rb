require 'microsoft_kiota_abstractions'
require_relative '../../../../models/manage_grantees_request_schema_add'
require_relative '../../../../models/manage_grantees_request_schema_remove'
require_relative '../../../../models/manage_grantees_request_schema_replace'
require_relative '../../../api'
require_relative '../../groups'
require_relative '../item'
require_relative './grantees'

module Salable
    module SDK
        module Api
            module Groups
                module Item
                    module Grantees
                        ## 
                        # Composed type wrapper for classes ManageGranteesRequestSchemaAdd, ManageGranteesRequestSchemaRemove, ManageGranteesRequestSchemaReplace
                        class ManageGranteesRequestSchema
                            include MicrosoftKiotaAbstractions::Parsable
                            ## 
                            # Composed type representation for type ManageGranteesRequestSchemaAdd
                            @manage_grantees_request_schema_add
                            ## 
                            # Composed type representation for type ManageGranteesRequestSchemaRemove
                            @manage_grantees_request_schema_remove
                            ## 
                            # Composed type representation for type ManageGranteesRequestSchemaReplace
                            @manage_grantees_request_schema_replace
                            ## 
                            ## Creates a new instance of the appropriate class based on discriminator value
                            ## @param parse_node The parse node to use to read the discriminator value and create the object
                            ## @return a manage_grantees_request_schema
                            ## 
                            def self.create_from_discriminator_value(parse_node)
                                raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                                result = ManageGranteesRequestSchema.new
                                result.manage_grantees_request_schema_add = ManageGranteesRequestSchemaAdd.new
                                result.manage_grantees_request_schema_remove = ManageGranteesRequestSchemaRemove.new
                                result.manage_grantees_request_schema_replace = ManageGranteesRequestSchemaReplace.new
                                return result
                            end
                            ## 
                            ## The deserialization information for the current model
                            ## @return a i_dictionary
                            ## 
                            def get_field_deserializers()
                                if @manage_grantees_request_schema_add || @manage_grantees_request_schema_remove || @manage_grantees_request_schema_replace
                                    return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@manage_grantees_request_schema_add, @manage_grantees_request_schema_remove, @manage_grantees_request_schema_replace)
                                end
                                return {}
                            end
                            ## 
                            ## Gets the ManageGranteesRequestSchemaAdd property value. Composed type representation for type ManageGranteesRequestSchemaAdd
                            ## @return a manage_grantees_request_schema_add
                            ## 
                            def manage_grantees_request_schema_add
                                return @manage_grantees_request_schema_add
                            end
                            ## 
                            ## Sets the ManageGranteesRequestSchemaAdd property value. Composed type representation for type ManageGranteesRequestSchemaAdd
                            ## @param value Value to set for the ManageGranteesRequestSchemaAdd property.
                            ## @return a void
                            ## 
                            def manage_grantees_request_schema_add=(value)
                                @manage_grantees_request_schema_add = value
                            end
                            ## 
                            ## Gets the ManageGranteesRequestSchemaRemove property value. Composed type representation for type ManageGranteesRequestSchemaRemove
                            ## @return a manage_grantees_request_schema_remove
                            ## 
                            def manage_grantees_request_schema_remove
                                return @manage_grantees_request_schema_remove
                            end
                            ## 
                            ## Sets the ManageGranteesRequestSchemaRemove property value. Composed type representation for type ManageGranteesRequestSchemaRemove
                            ## @param value Value to set for the ManageGranteesRequestSchemaRemove property.
                            ## @return a void
                            ## 
                            def manage_grantees_request_schema_remove=(value)
                                @manage_grantees_request_schema_remove = value
                            end
                            ## 
                            ## Gets the ManageGranteesRequestSchemaReplace property value. Composed type representation for type ManageGranteesRequestSchemaReplace
                            ## @return a manage_grantees_request_schema_replace
                            ## 
                            def manage_grantees_request_schema_replace
                                return @manage_grantees_request_schema_replace
                            end
                            ## 
                            ## Sets the ManageGranteesRequestSchemaReplace property value. Composed type representation for type ManageGranteesRequestSchemaReplace
                            ## @param value Value to set for the ManageGranteesRequestSchemaReplace property.
                            ## @return a void
                            ## 
                            def manage_grantees_request_schema_replace=(value)
                                @manage_grantees_request_schema_replace = value
                            end
                            ## 
                            ## Serializes information the current object
                            ## @param writer Serialization writer to use to serialize this model
                            ## @return a void
                            ## 
                            def serialize(writer)
                                raise StandardError, 'writer cannot be null' if writer.nil?
                                composed_values = [@manage_grantees_request_schema_add, @manage_grantees_request_schema_remove, @manage_grantees_request_schema_replace].compact
                                writer.write_object_value(nil, *composed_values) unless composed_values.empty?
                            end
                        end
                    end
                end
            end
        end
    end
end
