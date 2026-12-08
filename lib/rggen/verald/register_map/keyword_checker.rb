# frozen_string_literal: true

module RgGen
  module Verald
    module RegisterMap
      module KeywordChecker
        RUST_KEYWORDS = [
          'abstract', 'as', 'async', 'await', 'become', 'box', 'break', 'const', 'continue',
          'crate', 'do', 'dyn', 'else', 'enum', 'extern', 'false', 'final', 'fn', 'for', 'gen',
          'if', 'impl', 'in', 'let', 'loop', 'macro', 'match', 'mod', 'move', 'mut', 'override',
          'priv', 'pub', 'ref', 'return', 'self', 'Self', 'static', 'struct', 'super', 'trait',
          'true', 'try', 'type', 'typeof', 'unsafe', 'unsized', 'use', 'virtual', 'where',
          'while', 'yield'
        ].freeze

        def self.included(klass)
          klass.class_eval do
            verify(:feature, prepend: true) do
              error_condition do
                @name && RUST_KEYWORDS.include?(@name)
              end
              message do
                layer_name = component.layer.to_s.sub('_', ' ')
                "rust keyword is not allowed for #{layer_name} name: #{@name}"
              end
            end
          end
        end
      end
    end
  end
end
