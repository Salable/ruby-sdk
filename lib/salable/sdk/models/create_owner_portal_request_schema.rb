require 'microsoft_kiota_abstractions'
require_relative './models'

module Salable
    module SDK
        module Models
            class CreateOwnerPortalRequestSchema
                include MicrosoftKiotaAbstractions::Parsable
                ## 
                # The portal features to enable for this session.
                @features
                ## 
                # The URL to redirect customers to after they have finished managing their subscription in the portal.
                @return_url
                ## 
                ## Creates a new instance of the appropriate class based on discriminator value
                ## @param parse_node The parse node to use to read the discriminator value and create the object
                ## @return a create_owner_portal_request_schema
                ## 
                def self.create_from_discriminator_value(parse_node)
                    raise StandardError, 'parse_node cannot be null' if parse_node.nil?
                    return CreateOwnerPortalRequestSchema.new
                end
                ## 
                ## Gets the features property value. The portal features to enable for this session.
                ## @return a create_owner_portal_request_schema_features
                ## 
                def features
                    return @features
                end
                ## 
                ## Sets the features property value. The portal features to enable for this session.
                ## @param value Value to set for the features property.
                ## @return a void
                ## 
                def features=(value)
                    @features = value
                end
                ## 
                ## The deserialization information for the current model
                ## @return a i_dictionary
                ## 
                def get_field_deserializers()
                    return {
                        "features" => lambda {|n| @features = n.get_object_value(lambda {|pn| Salable::SDK::Models::CreateOwnerPortalRequestSchemaFeatures.create_from_discriminator_value(pn) }) },
                        "returnUrl" => lambda {|n| @return_url = n.get_string_value() },
                    }
                end
                ## 
                ## Gets the returnUrl property value. The URL to redirect customers to after they have finished managing their subscription in the portal.
                ## @return a string
                ## 
                def return_url
                    return @return_url
                end
                ## 
                ## Sets the returnUrl property value. The URL to redirect customers to after they have finished managing their subscription in the portal.
                ## @param value Value to set for the returnUrl property.
                ## @return a void
                ## 
                def return_url=(value)
                    @return_url = value
                end
                ## 
                ## Serializes information the current object
                ## @param writer Serialization writer to use to serialize this model
                ## @return a void
                ## 
                def serialize(writer)
                    raise StandardError, 'writer cannot be null' if writer.nil?
                    writer.write_object_value("features", @features)
                    writer.write_string_value("returnUrl", @return_url)
                end
            end
        end
    end
end
