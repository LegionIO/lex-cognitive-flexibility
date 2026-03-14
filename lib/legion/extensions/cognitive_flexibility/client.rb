# frozen_string_literal: true

require 'legion/extensions/cognitive_flexibility/helpers/constants'
require 'legion/extensions/cognitive_flexibility/helpers/task_set'
require 'legion/extensions/cognitive_flexibility/helpers/flexibility_engine'
require 'legion/extensions/cognitive_flexibility/runners/cognitive_flexibility'

module Legion
  module Extensions
    module CognitiveFlexibility
      class Client
        include Runners::CognitiveFlexibility

        def initialize(engine: nil, **)
          @engine = engine || Helpers::FlexibilityEngine.new
        end

        private

        attr_reader :engine
      end
    end
  end
end
