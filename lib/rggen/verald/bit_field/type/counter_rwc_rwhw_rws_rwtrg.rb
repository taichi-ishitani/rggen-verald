# frozen_string_literal: true

RgGen.define_list_item_feature(:bit_field, :type, [:counter, :rwc, :rwhw, :rws, :rwtrg]) do
  verald { field_type 'verald::tb::ral::field_types::Rw' }
end
