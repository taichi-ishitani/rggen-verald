# frozen_string_literal: true

RgGen.define_list_item_feature(
  :bit_field, :type,
  [
    :rw, :ro, :wo, :rc, :rs, :wrc, :wrs, :wc, :ws, :wsrc, :wcrs,
    :w1c, :w1s, :w1t, :w0c, :w0s, :w0t, :w1src, :w1crs, :w0src, :w0crs,
    :woc, :wos, :w1, :wo1
  ]
) do
  verald do
    field_type { "verald::tb::ral::field_types::#{type_name(bit_field.type.to_s)}" }
  end
end
