require 'microsoft_kiota_abstractions'
require_relative '../../api'
require_relative '../products'
require_relative './export'
require_relative './item/export_item_request_builder'

module Salable
    module SDK
        module Api
            module Products
                module Export
                    ## 
                    # Builds and executes requests for operations under #api#products#export
                    class ExportRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                        ## 
                        ## Gets an item from the Salable::SDK.api.products.export.item collection
                        ## @param id Resource ID
                        ## @return a export_item_request_builder
                        ## 
                        def by_id(id)
                            raise StandardError, 'id cannot be null' if id.nil?
                            url_tpl_params = @path_parameters.clone
                            url_tpl_params["id"] = id
                            return Salable::SDK::Api::Products::Export::Item::ExportItemRequestBuilder.new(url_tpl_params, @request_adapter)
                        end
                        ## 
                        ## Instantiates a new ExportRequestBuilder and sets the default values.
                        ## @param path_parameters Path parameters for the request
                        ## @param request_adapter The request adapter to use to execute the requests.
                        ## @return a void
                        ## 
                        def initialize(path_parameters, request_adapter)
                            super(path_parameters, request_adapter, "{+baseurl}/api/products/export")
                        end
                    end
                end
            end
        end
    end
end
