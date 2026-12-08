# frozen_string_literal: true

RgGen.define_simple_feature(:register_block, :verald_ral_file) do
  verald do
    write_file '<%= file_name %>' do |file|
      file.body do
        [rustfmt_skip, macro_use(register_block, ['block']), *models].join(nl * 2)
      end
    end

    private

    # The generated code is left out of rustfmt's formatting and checks.
    def rustfmt_skip
      '#![cfg_attr(rustfmt, rustfmt_skip)]'
    end

    def file_name
      "#{register_block.name}_ral.rs"
    end

    def models
      models = []
      register_block.generate_code(models, :ral_model, :bottom_up, 0..1)
      models
    end
  end
end
