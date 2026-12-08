# frozen_string_literal: true

RgGen.define_list_item_feature(
  :bit_field, :type, [:row0trg, :row1trg, :rowo, :rowotrg, :w0trg, :w1trg]
) do
  verald do
    field_type { "rggen_verald_ral::#{type_name(bit_field.type.to_s)}" }
  end
end
