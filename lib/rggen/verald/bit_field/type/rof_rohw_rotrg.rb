# frozen_string_literal: true

RgGen.define_list_item_feature(:bit_field, :type, [:rof, :rohw, :rotrg]) do
  verald { field_type 'verald::tb::ral::field_types::Ro' }
end
