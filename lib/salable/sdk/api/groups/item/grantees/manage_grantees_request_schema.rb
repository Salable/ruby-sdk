require 'microsoft_kiota_abstractions'
require_relative '../../../../models/grantee_add'
require_relative '../../../../models/grantee_remove'
require_relative '../../../../models/grantee_replace'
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
                        # Composed type wrapper for classes GranteeAdd, GranteeRemove, GranteeReplace
                        class ManageGranteesRequestSchema
                            include MicrosoftKiotaAbstractions::Parsable
                            ## 
                            # Composed type representation for type GranteeAdd
                            @grantee_add
                            ## 
                            # Composed type representation for type GranteeRemove
                            @grantee_remove
                            ## 
                            # Composed type representation for type GranteeReplace
                            @grantee_replace
                            ## 
                            ## Creates a new instance of the appropriate class based on discriminator value
                            ## @param parse_node The parse node to use to read the discriminator value and create the object
                            ## @return a manage_grantees_request_schema
                            ## 
                            def self.create_from_discriminator_value(parse_node)
                                raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                                result = ManageGranteesRequestSchema.new
                                result.grantee_add = GranteeAdd.new
                                result.grantee_remove = GranteeRemove.new
                                result.grantee_replace = GranteeReplace.new
                                return result
                            end
                            ## 
                            ## The deserialization information for the current model
                            ## @return a i_dictionary
                            ## 
                            def get_field_deserializers()
                                if @grantee_add || @grantee_remove || @grantee_replace
                                    return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@grantee_add, @grantee_remove, @grantee_replace)
                                end
                                return {}
                            end
                            ## 
                            ## Gets the GranteeAdd property value. Composed type representation for type GranteeAdd
                            ## @return a grantee_add
                            ## 
                            def grantee_add
                                return @grantee_add
                            end
                            ## 
                            ## Sets the GranteeAdd property value. Composed type representation for type GranteeAdd
                            ## @param value Value to set for the GranteeAdd property.
                            ## @return a void
                            ## 
                            def grantee_add=(value)
                                @grantee_add = value
                            end
                            ## 
                            ## Gets the GranteeRemove property value. Composed type representation for type GranteeRemove
                            ## @return a grantee_remove
                            ## 
                            def grantee_remove
                                return @grantee_remove
                            end
                            ## 
                            ## Sets the GranteeRemove property value. Composed type representation for type GranteeRemove
                            ## @param value Value to set for the GranteeRemove property.
                            ## @return a void
                            ## 
                            def grantee_remove=(value)
                                @grantee_remove = value
                            end
                            ## 
                            ## Gets the GranteeReplace property value. Composed type representation for type GranteeReplace
                            ## @return a grantee_replace
                            ## 
                            def grantee_replace
                                return @grantee_replace
                            end
                            ## 
                            ## Sets the GranteeReplace property value. Composed type representation for type GranteeReplace
                            ## @param value Value to set for the GranteeReplace property.
                            ## @return a void
                            ## 
                            def grantee_replace=(value)
                                @grantee_replace = value
                            end
                            ## 
                            ## Serializes information the current object
                            ## @param writer Serialization writer to use to serialize this model
                            ## @return a void
                            ## 
                            def serialize(writer)
                                raise StandardError, 'writer cannot be null' if writer.nil?
                                composed_values = [@grantee_add, @grantee_remove, @grantee_replace].compact
                                writer.write_object_value(nil, *composed_values) unless composed_values.empty?
                            end
                        end
                    end
                end
            end
        end
    end
end
