# frozen_string_literal: true

require 'legion/extensions/cognitive_flexibility/version'
require 'legion/extensions/cognitive_flexibility/helpers/constants'
require 'legion/extensions/cognitive_flexibility/helpers/task_set'
require 'legion/extensions/cognitive_flexibility/helpers/flexibility_engine'
require 'legion/extensions/cognitive_flexibility/runners/cognitive_flexibility'
require 'legion/extensions/cognitive_flexibility/client'

module Legion
  module Extensions
    module CognitiveFlexibility
      extend Legion::Extensions::Core if Legion::Extensions.const_defined?(:Core)
    end
  end
end
