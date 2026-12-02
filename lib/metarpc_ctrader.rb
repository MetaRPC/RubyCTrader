# frozen_string_literal: true

# The generated files live in <gem root>/package and require each other by bare name.
package = File.expand_path("../package", __dir__)
$LOAD_PATH.unshift(package) unless $LOAD_PATH.include?(package)
require "ctrader_services_pb"

# Ruby SDK for the MetaRPC CTrader API (ct.mrpc.pro), in three layers:
#
#   CTraderAccount: one method per call, raw messages
#   CTraderService: BigDecimal values and symbol names
#   CTraderSugar:   one-line trading
module MetaRPC
  module CTrader
    # The generated messages.
    PB = ::CtraderApi::V1
  end
end

require_relative "metarpc_ctrader/version"
require_relative "metarpc_ctrader/errors"
require_relative "metarpc_ctrader/discreet_messages"
require_relative "metarpc_ctrader/values"
require_relative "metarpc_ctrader/event_stream"
require_relative "metarpc_ctrader/ctrader_account"
require_relative "metarpc_ctrader/ctrader_service"
require_relative "metarpc_ctrader/ctrader_sugar"
