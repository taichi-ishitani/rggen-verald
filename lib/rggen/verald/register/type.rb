# frozen_string_literal: true

RgGen.define_list_feature(:register, :type) do
  verald do
    base_feature do
      include RgGen::Verald::RegisterCommon

      define_helpers do
        def kind(value = nil, &body)
          (new_value = value || body) && (@kind = new_value)
          @kind
        end
      end

      export :ral_member
      export :type_parameter
      export :ral_refs?

      main_code :ral_model do |code|
        model? && (code << model_definition)
      end

      def ral_member
        ral_member_code(register.name, model_type)
      end

      def type_parameter
      end

      def ral_refs?
        register.bit_fields.any?(&:ral_refs?)
      end

      private

      def model?
        true
      end

      def model_definition
        struct_definition(
          attribute('reg', reg_arguments), model_type, field_members
        )
      end

      def reg_arguments
        [
          "width = #{register.width}", rights_argument, kind_argument,
          *own_array_arguments, block_argument, *ref_arguments
        ].compact
      end

      def rights_argument
        if !register.writable?
          'rights = ro'
        elsif !register.readable?
          'rights = wo'
        end
      end

      def kind_argument
        value = helper.kind
        value && "kind = #{value.is_a?(Proc) && instance_eval(&value) || value}"
      end

      def own_array_arguments
        []
      end

      def ref_arguments
        []
      end

      def default_step
        register.byte_width
      end

      def field_members
        register.bit_fields.filter_map(&:ral_member)
      end
    end

    default_feature do
    end

    factory do
      def target_feature_key(_configuration, register)
        register.type
      end
    end
  end
end
