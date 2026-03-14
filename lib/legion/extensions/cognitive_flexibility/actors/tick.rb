# frozen_string_literal: true

module Legion
  module Extensions
    module CognitiveFlexibility
      module Actors
        class Tick < Legion::Extensions::Actors::Every
          INTERVAL = 10

          def run
            Runners::CognitiveFlexibility.instance_method(:update_cognitive_flexibility).bind_call(runner_instance)
          end
        end
      end
    end
  end
end
