require 'microsoft_kiota_abstractions'
require_relative '../../models/create_grantee_request_schema'
require_relative '../../models/create_grantee_response_schema'
require_relative '../../models/error_response_body'
require_relative '../../models/get_grantee_list_schema'
require_relative '../api'
require_relative './batch/batch_request_builder'
require_relative './grantees'
require_relative './item/grantees_item_request_builder'

module Salable
    module SDK
        module Api
            module Grantees
                ## 
                # Builds and executes requests for operations under #api#grantees
                class GranteesRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                    ## 
                    # The batch property
                    def batch()
                        return Salable::SDK::Api::Grantees::Batch::BatchRequestBuilder.new(@path_parameters, @request_adapter)
                    end
                    ## 
                    ## Gets an item from the Salable::SDK.api.grantees.item collection
                    ## @param id Resource ID
                    ## @return a grantees_item_request_builder
                    ## 
                    def by_id(id)
                        raise StandardError, 'id cannot be null' if id.nil?
                        url_tpl_params = @path_parameters.clone
                        url_tpl_params["id"] = id
                        return Salable::SDK::Api::Grantees::Item::GranteesItemRequestBuilder.new(url_tpl_params, @request_adapter)
                    end
                    ## 
                    ## Instantiates a new GranteesRequestBuilder and sets the default values.
                    ## @param path_parameters Path parameters for the request
                    ## @param request_adapter The request adapter to use to execute the requests.
                    ## @return a void
                    ## 
                    def initialize(path_parameters, request_adapter)
                        super(path_parameters, request_adapter, "{+baseurl}/api/grantees{?after*,before*,entitlement*,group*,groupId*,limit*,owner*,search*,sort*}")
                    end
                    ## 
                    ## List Grantees
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a Fiber of get_grantee_list_schema
                    ## 
                    def get(request_configuration=nil)
                        request_info = self.to_get_request_information(
                            request_configuration
                        )
                        error_mapping = Hash.new
                        error_mapping["400"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["401"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["403"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["404"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["405"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["429"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["500"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::GetGranteeListSchema.create_from_discriminator_value(pn) }, error_mapping)
                    end
                    ## 
                    ## Create Grantee
                    ## @param body The request body
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a Fiber of create_grantee_response_schema
                    ## 
                    def post(body, request_configuration=nil)
                        raise StandardError, 'body cannot be null' if body.nil?
                        request_info = self.to_post_request_information(
                            body, request_configuration
                        )
                        error_mapping = Hash.new
                        error_mapping["400"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["401"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["403"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["404"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["405"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["429"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        error_mapping["500"] = lambda {|pn| Salable::SDK::Models::ErrorResponseBody.create_from_discriminator_value(pn) }
                        return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::CreateGranteeResponseSchema.create_from_discriminator_value(pn) }, error_mapping)
                    end
                    ## 
                    ## List Grantees
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a request_information
                    ## 
                    def to_get_request_information(request_configuration=nil)
                        request_info = MicrosoftKiotaAbstractions::RequestInformation.new()
                        unless request_configuration.nil?
                            request_info.add_headers_from_raw_object(request_configuration.headers)
                            request_info.set_query_string_parameters_from_raw_object(request_configuration.query_parameters)
                            request_info.add_request_options(request_configuration.options)
                        end
                        request_info.url_template = @url_template
                        request_info.path_parameters = @path_parameters
                        request_info.http_method = :GET
                        request_info.headers.try_add('Accept', 'application/json')
                        return request_info
                    end
                    ## 
                    ## Create Grantee
                    ## @param body The request body
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a request_information
                    ## 
                    def to_post_request_information(body, request_configuration=nil)
                        raise StandardError, 'body cannot be null' if body.nil?
                        request_info = MicrosoftKiotaAbstractions::RequestInformation.new()
                        unless request_configuration.nil?
                            request_info.add_headers_from_raw_object(request_configuration.headers)
                            request_info.add_request_options(request_configuration.options)
                        end
                        request_info.set_content_from_parsable(@request_adapter, 'application/json', body)
                        request_info.url_template = @url_template
                        request_info.path_parameters = @path_parameters
                        request_info.http_method = :POST
                        request_info.headers.try_add('Accept', 'application/json')
                        return request_info
                    end
                    ## 
                    ## Returns a request builder with the provided arbitrary URL. Using this method means any other path or query parameters are ignored.
                    ## @param raw_url The raw URL to use for the request builder.
                    ## @return a grantees_request_builder
                    ## 
                    def with_url(raw_url)
                        raise StandardError, 'raw_url cannot be null' if raw_url.nil?
                        return GranteesRequestBuilder.new(raw_url, @request_adapter)
                    end

                    ## 
                    # List Grantees
                    class GranteesRequestBuilderGetQueryParameters
                        attr_accessor :after
                        attr_accessor :before
                        ## 
                        # Returns grantees who have access to this entitlement.
                        attr_accessor :entitlement
                        ## 
                        # Returns only grantees belonging to this group ID.
                        attr_accessor :group
                        ## 
                        # Deprecated: use `group` instead.
                        attr_accessor :group_id
                        ## 
                        # The number of records returned in a response. Value between 1 and 100. Defaults to 25.
                        attr_accessor :limit
                        ## 
                        # Returns only grantees with a membership belonging to this owner ID or value.
                        attr_accessor :owner
                        attr_accessor :search
                        ## 
                        # Sort results by a field and direction. Supported values: id:asc, id:desc, granteeId:asc, granteeId:desc, name:asc, name:desc, createdAt:asc, createdAt:desc, updatedAt:asc, updatedAt:desc.
                        attr_accessor :sort

                        ## 
                        ## Maps the query parameters names to their encoded names for the URI template parsing.
                        ## @param original_name The original query parameter name in the class.
                        ## @return a string
                        ## 
                        def get_query_parameter(original_name)
                            raise StandardError, 'original_name cannot be null' if original_name.nil?
                            case original_name
                            when "group_id"
                                return "groupId"
                            else
                                return original_name
                            end
                        end
                    end
                end
            end
        end
    end
end
