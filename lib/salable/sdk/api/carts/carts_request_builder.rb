require 'microsoft_kiota_abstractions'
require_relative '../../models/create_cart_request_schema'
require_relative '../../models/create_cart_response_schema'
require_relative '../../models/error_response_body'
require_relative '../../models/get_cart_list_schema'
require_relative '../api'
require_relative './batch/batch_request_builder'
require_relative './carts'
require_relative './item/carts_item_request_builder'

module Salable
    module SDK
        module Api
            module Carts
                ## 
                # Builds and executes requests for operations under #api#carts
                class CartsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                    ## 
                    # The batch property
                    def batch()
                        return Salable::SDK::Api::Carts::Batch::BatchRequestBuilder.new(@path_parameters, @request_adapter)
                    end
                    ## 
                    ## Gets an item from the Salable::SDK.api.carts.item collection
                    ## @param id Resource ID
                    ## @return a carts_item_request_builder
                    ## 
                    def by_id(id)
                        raise StandardError, 'id cannot be null' if id.nil?
                        url_tpl_params = @path_parameters.clone
                        url_tpl_params["id"] = id
                        return Salable::SDK::Api::Carts::Item::CartsItemRequestBuilder.new(url_tpl_params, @request_adapter)
                    end
                    ## 
                    ## Instantiates a new CartsRequestBuilder and sets the default values.
                    ## @param path_parameters Path parameters for the request
                    ## @param request_adapter The request adapter to use to execute the requests.
                    ## @return a void
                    ## 
                    def initialize(path_parameters, request_adapter)
                        super(path_parameters, request_adapter, "{+baseurl}/api/carts{?after*,before*,expand,limit*,owner,ownerId,search*,sort*,status}")
                    end
                    ## 
                    ## Returns a list of active carts. By default, carts are sorted by creation date in descending order.
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a Fiber of get_cart_list_schema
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
                        return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::GetCartListSchema.create_from_discriminator_value(pn) }, error_mapping)
                    end
                    ## 
                    ## Creates a new Cart for the specified owner. A Cart supports multi-Plan purchases on a single Subscription which enables plugin and add-on pricing models. Carts may also be created without a grantee, this allows customer to assemble a purchase before signing up; the Cart can then be attached to their account at sign-in.
                    ## @param body The request body
                    ## @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
                    ## @return a Fiber of create_cart_response_schema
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
                        return @request_adapter.send_async(request_info, lambda {|pn| Salable::SDK::Models::CreateCartResponseSchema.create_from_discriminator_value(pn) }, error_mapping)
                    end
                    ## 
                    ## Returns a list of active carts. By default, carts are sorted by creation date in descending order.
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
                    ## Creates a new Cart for the specified owner. A Cart supports multi-Plan purchases on a single Subscription which enables plugin and add-on pricing models. Carts may also be created without a grantee, this allows customer to assemble a purchase before signing up; the Cart can then be attached to their account at sign-in.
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
                    ## @return a carts_request_builder
                    ## 
                    def with_url(raw_url)
                        raise StandardError, 'raw_url cannot be null' if raw_url.nil?
                        return CartsRequestBuilder.new(raw_url, @request_adapter)
                    end

                    ## 
                    # Returns a list of active carts. By default, carts are sorted by creation date in descending order.
                    class CartsRequestBuilderGetQueryParameters
                        ## 
                        # Return records after this cursor for forward pagination. Use the `nextCursor` from a previous response.
                        attr_accessor :after
                        ## 
                        # Return records before this cursor for backwards pagination. Use the `previousCursor` from a previous response.
                        attr_accessor :before
                        ## 
                        # Expand related resources inline. Accepts a comma-separated list. Supported values: `owner`.
                        attr_accessor :expand
                        ## 
                        # The number of records returned in a response. Value between 1 and 100. Defaults to 25.
                        attr_accessor :limit
                        ## 
                        # Filter by owner ID. Accepts a comma-separated list of owner IDs.
                        attr_accessor :owner
                        ## 
                        # Deprecated: use `owner` instead.
                        attr_accessor :owner_id
                        ## 
                        # Search carts by ID.
                        attr_accessor :search
                        ## 
                        # Sort results by a field and direction. Supported values: id:asc, id:desc, owner:asc, owner:desc, createdAt:asc, createdAt:desc, updatedAt:asc, updatedAt:desc, status:asc, status:desc.
                        attr_accessor :sort
                        ## 
                        # Filter by cart status. Accepts a comma-separated list. One of `active`, `abandoned`, `complete`.
                        attr_accessor :status

                        ## 
                        ## Maps the query parameters names to their encoded names for the URI template parsing.
                        ## @param original_name The original query parameter name in the class.
                        ## @return a string
                        ## 
                        def get_query_parameter(original_name)
                            raise StandardError, 'original_name cannot be null' if original_name.nil?
                            case original_name
                            when "owner_id"
                                return "ownerId"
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
