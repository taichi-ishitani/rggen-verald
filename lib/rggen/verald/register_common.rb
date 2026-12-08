# frozen_string_literal: true

module RgGen
  module Verald
    module RegisterCommon
      private

      def ral_member_code(name, type)
        [
          attribute('addrmap', addrmap_arguments),
          member_declaration(name, member_type(type))
        ].join(nl)
      end

      # The type of a model in a register file is in the module named after
      # the register file, beside the register file's own type.
      def member_type(type)
        parent = component.register_file
        parent && "#{parent.name}::#{type}" || type
      end

      def model_type
        type_name(component.name)
      end

      def addrmap_arguments
        [offset_address, *array_arguments]
      end

      def offset_address
        hex(component.offset_address, register_block.local_address_width)
      end

      def array_arguments
        return [] unless component.array?

        [step_argument, "array = #{array_literal(component.array_size)}"].compact
      end

      def step_argument
        step = component.entry_byte_size
        "step = #{hex(step)}" unless step == default_step
      end

      def block_argument
        ral_refs? && "block = #{block_type}" || nil
      end

      def block_type
        path = "#{'super::' * module_depth}#{type_name(register_block.name)}"
        size = register_block.registers.count { |r| r.type == :external }
        size.zero? && path || "#{path}<#{Array.new(size, '_').join(', ')}>"
      end

      # The modules the model is in: one for each register file above it.
      def module_depth
        component.ancestors[0...-1].count(&:register_file?)
      end
    end
  end
end
