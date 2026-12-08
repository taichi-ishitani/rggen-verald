# frozen_string_literal: true

RgGen.define_simple_feature(:register_block, :verald_ral_model) do
  verald do
    main_code :ral_model do
      struct_definition(
        attribute('block', []), model_type, members, type_parameters
      )
    end

    private

    def model_type
      type_name(register_block.name)
    end

    def type_parameters
      register_block.children.filter_map(&:type_parameter)
    end

    def members
      register_block.children.filter_map(&:ral_member)
    end
  end
end
