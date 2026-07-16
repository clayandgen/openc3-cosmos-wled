# WLED requires "Content-Type: application/json" on every POST to /json/state
# or it responds HTTP 400 and ignores the command. COSMOS's
# Packet#restore_defaults skips writing accessor header defaults when a command
# has a TEMPLATE (which our body-carrying commands do), so the header can't be
# set from the command definition. We force it here for POST/PUT requests.

require 'openc3/interfaces/http_client_interface'

module OpenC3
  class WledHttpClientInterface < HttpClientInterface
    def write_interface(data, extra = nil)
      extra ||= {}
      method = extra['HTTP_METHOD'].to_s.downcase
      if method == 'post' || method == 'put'
        headers = extra['HTTP_HEADERS'] ||= {}
        unless headers.keys.any? { |k| k.to_s.downcase == 'content-type' }
          headers['Content-Type'] = 'application/json'
        end
      end
      super(data, extra)
    end
  end
end
