# frozen_string_literal: true

require 'microsoft_kiota_abstractions'
require 'microsoft_kiota_serialization_json'

module Salable
  # Reads a JSON body when a response is labeled text/plain.
  #
  # Kiota's text parser rejects objects, which surfaces as a parse error on
  # create and update calls that return JSON with a text/plain content type.
  class JsonFallbackParseNodeFactory
    include MicrosoftKiotaAbstractions::ParseNodeFactory

    def get_parse_node(content_type, content)
      media_type = content_type.to_s.split(';', 2).first.to_s.strip.downcase
      if media_type == 'text/plain'
        if json_body?(content)
          return MicrosoftKiotaSerializationJson::JsonParseNodeFactory.new.get_parse_node(
            'application/json',
            content
          )
        end

        snippet = content.to_s.strip
        snippet = snippet.byteslice(0, 200) if snippet.bytesize > 200
        raise ArgumentError, "salable: server returned text/plain instead of JSON: #{snippet}"
      end

      MicrosoftKiotaAbstractions::ParseNodeFactoryRegistry.default_instance.get_parse_node(content_type, content)
    end

    private

    def json_body?(content)
      trimmed = content.to_s.lstrip
      !trimmed.empty? && (trimmed.start_with?('{') || trimmed.start_with?('['))
    end
  end
end
