# frozen_string_literal: true

RgGen.define_list_item_feature(:bit_field, :type, [:rwe, :rwl]) do
  verald do
    field_type { "rggen_verald_ral::#{type_name(bit_field.type.to_s)}" }
    use_reference
  end
end
