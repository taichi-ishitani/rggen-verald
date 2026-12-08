# frozen_string_literal: true

RgGen.define_simple_feature(:register_file, :verald_ral_model) do
  verald do
    include RgGen::Verald::RegisterCommon

    export :ral_member
    export :type_parameter
    export :ral_refs?

    main_code :ral_model do
      [module_definition, model_definition].join(nl * 2)
    end

    def ral_member
      ral_member_code(register_file.name, model_type)
    end

    def type_parameter
    end

    def ral_refs?
      register_file.children.any?(&:ral_refs?)
    end

    private

    def module_definition
      code_block do |code|
        code << "pub mod #{register_file.name}"
        wrap(code, ' {', '}') do
          indent(code, 4) { code << [macro_use(register_file), *child_models].join(nl * 2) << nl }
        end
      end
    end

    def child_models
      models = []
      register_file.generate_code(models, :ral_model, :bottom_up, 1)
      models
    end

    def model_definition
      struct_definition(
        attribute('regfile', [block_argument].compact), model_type, members
      )
    end

    def members
      register_file.children.filter_map(&:ral_member)
    end

    def default_step
      register_file.files_and_registers
        .map { |child| child.offset_address + child.total_byte_size }.max
    end
  end
end
