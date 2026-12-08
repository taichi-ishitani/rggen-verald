# frozen_string_literal: true

RgGen.define_list_feature(:bit_field, :type) do
  verald do
    base_feature do
      define_helpers do
        def field_type(value = nil, &body)
          (new_value = value || body) && (@field_type = new_value)
          @field_type
        end

        def use_reference
          @use_reference = true
        end

        def use_reference?
          @use_reference || false
        end
      end

      export :ral_member
      export :ral_refs?

      def ral_member
        [
          attribute('field', field_arguments),
          member_declaration(bit_field.name, field_type)
        ].join(nl)
      end

      def ral_refs?
        helper.use_reference? && bit_field.reference?
      end

      private

      def field_type
        value = helper.field_type
        value.is_a?(Proc) && instance_eval(&value) || value
      end

      def field_arguments
        [
          "lsb = #{bit_field.lsb}", "width = #{bit_field.width}",
          *array_arguments, reset_argument, volatile_argument, ref_argument
        ].compact
      end

      def array_arguments
        return [] unless bit_field.sequential?

        step = bit_field.step
        [
          ("step = #{step}" unless step == bit_field.width),
          "array = [#{bit_field.sequence_size}]"
        ].compact
      end

      def reset_argument
        return unless bit_field.initial_value?

        "reset = #{reset_value}"
      end

      def reset_value
        values = bit_field.initial_values(flatten: true)
        if values
          array_literal(values.map { |value| hex(value, bit_field.width) })
        else
          hex(bit_field.initial_value, bit_field.width)
        end
      end

      def volatile_argument
        bit_field.volatile? && 'volatile' || nil
      end

      def ref_argument
        ral_refs? && "ref(#{reference_path})" || nil
      end

      def reference_path
        field = bit_field.reference
        [
          *[*field.register_files, field.register].map(&method(:path_element)),
          path_element(field)
        ].join('.')
      end

      def path_element(component)
        dimensions =
          if component.bit_field?
            component.sequential? && 1 || 0
          else
            component.array? && component.array_size.size || 0
          end
        "#{component.name}#{'[..]' * dimensions}"
      end
    end

    default_feature do
    end

    factory do
      def target_feature_key(_configuration, bit_field)
        bit_field.type
      end
    end
  end
end
