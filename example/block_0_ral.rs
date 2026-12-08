#![cfg_attr(rustfmt, rustfmt_skip)]

use verald::tb::ral::{block, reg};

#[reg(width = 32)]
pub struct Register0 {
    #[field(lsb = 0, width = 4, reset = 0x0)]
    pub bit_field_0: verald::tb::ral::field_types::Rw,
    #[field(lsb = 4, width = 4, reset = 0x0)]
    pub bit_field_1: verald::tb::ral::field_types::Rw,
    #[field(lsb = 8, width = 1, reset = 0x0)]
    pub bit_field_2: verald::tb::ral::field_types::Rw,
    #[field(lsb = 9, width = 2, reset = 0x0)]
    pub bit_field_3: verald::tb::ral::field_types::W1,
    #[field(lsb = 11, width = 2, reset = 0x0)]
    pub bit_field_4: verald::tb::ral::field_types::Wrc,
    #[field(lsb = 13, width = 2, reset = 0x0)]
    pub bit_field_5: verald::tb::ral::field_types::Wrs,
    #[field(lsb = 15, width = 2, reset = 0x0, volatile)]
    pub bit_field_6: rggen_verald_ral::Rowo,
}

#[reg(width = 32)]
pub struct Register1 {
    #[field(lsb = 0, width = 1, reset = 0x0)]
    pub register_1: verald::tb::ral::field_types::Rw,
}

#[reg(width = 32, rights = ro)]
pub struct Register2 {
    #[field(lsb = 0, width = 4, volatile)]
    pub bit_field_0: verald::tb::ral::field_types::Ro,
    #[field(lsb = 8, width = 8, reset = 0xab)]
    pub bit_field_1: verald::tb::ral::field_types::Ro,
    #[field(lsb = 16, width = 4, reset = 0x0, volatile)]
    pub bit_field_2: verald::tb::ral::field_types::Ro,
    #[field(lsb = 20, width = 4, reset = 0x0, volatile)]
    pub bit_field_3: verald::tb::ral::field_types::Ro,
}

#[reg(width = 32, rights = wo)]
pub struct Register3 {
    #[field(lsb = 0, width = 4, reset = 0x0)]
    pub bit_field_0: verald::tb::ral::field_types::Wo,
    #[field(lsb = 4, width = 4, reset = 0x0)]
    pub bit_field_1: verald::tb::ral::field_types::Wo1,
    #[field(lsb = 8, width = 4)]
    pub bit_field_2: rggen_verald_ral::W0trg,
    #[field(lsb = 16, width = 4)]
    pub bit_field_3: rggen_verald_ral::W1trg,
}

#[reg(width = 32, rights = ro)]
pub struct Register4 {
    #[field(lsb = 0, width = 4, reset = 0x0, volatile)]
    pub bit_field_0: verald::tb::ral::field_types::Rc,
    #[field(lsb = 8, width = 4, reset = 0x0, volatile)]
    pub bit_field_1: verald::tb::ral::field_types::Rc,
    #[field(lsb = 12, width = 4, volatile)]
    pub bit_field_2: verald::tb::ral::field_types::Ro,
    #[field(lsb = 16, width = 4, reset = 0x0, volatile)]
    pub bit_field_3: verald::tb::ral::field_types::Rs,
}

#[reg(width = 32, block = Block0<_>)]
pub struct Register5 {
    #[field(lsb = 0, width = 2, reset = 0x0, volatile)]
    pub bit_field_0: verald::tb::ral::field_types::Rw,
    #[field(lsb = 2, width = 2, reset = 0x0, volatile)]
    pub bit_field_1: verald::tb::ral::field_types::Rw,
    #[field(lsb = 4, width = 2, reset = 0x0, volatile)]
    pub bit_field_2: verald::tb::ral::field_types::Rw,
    #[field(lsb = 6, width = 2, reset = 0x0, volatile)]
    pub bit_field_3: verald::tb::ral::field_types::Rw,
    #[field(lsb = 8, width = 2, reset = 0x0, volatile)]
    pub bit_field_4: verald::tb::ral::field_types::Rw,
    #[field(lsb = 10, width = 2, reset = 0x0, volatile)]
    pub bit_field_5: verald::tb::ral::field_types::Rw,
    #[field(lsb = 12, width = 2, reset = 0x0, volatile)]
    pub bit_field_6: rggen_verald_ral::Rwe,
    #[field(lsb = 14, width = 2, reset = 0x0, ref(register_0.bit_field_2))]
    pub bit_field_7: rggen_verald_ral::Rwe,
    #[field(lsb = 16, width = 2, reset = 0x0, ref(register_1.register_1))]
    pub bit_field_8: rggen_verald_ral::Rwe,
    #[field(lsb = 20, width = 2, reset = 0x0, volatile)]
    pub bit_field_9: rggen_verald_ral::Rwl,
    #[field(lsb = 22, width = 2, reset = 0x0, ref(register_0.bit_field_2))]
    pub bit_field_10: rggen_verald_ral::Rwl,
    #[field(lsb = 24, width = 2, reset = 0x0, ref(register_1.register_1))]
    pub bit_field_11: rggen_verald_ral::Rwl,
}

#[reg(width = 64)]
pub struct Register6 {
    #[field(lsb = 0, width = 4, reset = 0x0, volatile)]
    pub bit_field_0: verald::tb::ral::field_types::W0c,
    #[field(lsb = 4, width = 4, reset = 0x0, volatile)]
    pub bit_field_1: verald::tb::ral::field_types::W0c,
    #[field(lsb = 8, width = 4, volatile)]
    pub bit_field_2: verald::tb::ral::field_types::Ro,
    #[field(lsb = 12, width = 4, reset = 0x0, volatile)]
    pub bit_field_3: verald::tb::ral::field_types::W1c,
    #[field(lsb = 16, width = 4, reset = 0x0, volatile)]
    pub bit_field_4: verald::tb::ral::field_types::W1c,
    #[field(lsb = 20, width = 4, volatile)]
    pub bit_field_5: verald::tb::ral::field_types::Ro,
    #[field(lsb = 24, width = 4, reset = 0x0, volatile)]
    pub bit_field_6: verald::tb::ral::field_types::W0s,
    #[field(lsb = 28, width = 4, reset = 0x0, volatile)]
    pub bit_field_7: verald::tb::ral::field_types::W1s,
    #[field(lsb = 32, width = 4, reset = 0x0)]
    pub bit_field_8: verald::tb::ral::field_types::W0t,
    #[field(lsb = 36, width = 4, reset = 0x0)]
    pub bit_field_9: verald::tb::ral::field_types::W1t,
}

#[reg(width = 32)]
pub struct Register7 {
    #[field(lsb = 0, width = 4, reset = 0x0)]
    pub bit_field_0: verald::tb::ral::field_types::W0crs,
    #[field(lsb = 8, width = 4, reset = 0x0)]
    pub bit_field_1: verald::tb::ral::field_types::W1crs,
    #[field(lsb = 16, width = 4, reset = 0x0)]
    pub bit_field_2: verald::tb::ral::field_types::W0src,
    #[field(lsb = 24, width = 4, reset = 0x0)]
    pub bit_field_3: verald::tb::ral::field_types::W1src,
}

#[reg(width = 64)]
pub struct Register8 {
    #[field(lsb = 0, width = 4, reset = 0x0, volatile)]
    pub bit_field_0: verald::tb::ral::field_types::Wc,
    #[field(lsb = 8, width = 4, reset = 0x0, volatile)]
    pub bit_field_1: verald::tb::ral::field_types::Ws,
    #[field(lsb = 16, width = 4, reset = 0x0, volatile)]
    pub bit_field_2: verald::tb::ral::field_types::Woc,
    #[field(lsb = 24, width = 4, reset = 0x0, volatile)]
    pub bit_field_3: verald::tb::ral::field_types::Wos,
    #[field(lsb = 32, width = 4, reset = 0x0)]
    pub bit_field_4: verald::tb::ral::field_types::Wcrs,
    #[field(lsb = 40, width = 4, reset = 0x0)]
    pub bit_field_5: verald::tb::ral::field_types::Wsrc,
}

#[reg(width = 32)]
pub struct Register9 {
    #[field(lsb = 0, width = 2, reset = 0x0)]
    pub bit_field_0: verald::tb::ral::field_types::Rw,
    #[field(lsb = 2, width = 2, volatile)]
    pub bit_field_1: verald::tb::ral::field_types::Ro,
    #[field(lsb = 4, width = 2, reset = 0x0)]
    pub bit_field_2: verald::tb::ral::field_types::Wo,
    #[field(lsb = 6, width = 2, reset = 0x0, volatile)]
    pub bit_field_3: rggen_verald_ral::Rowotrg,
    #[field(lsb = 8, width = 2, volatile)]
    pub bit_field_4: rggen_verald_ral::Row0trg,
    #[field(lsb = 10, width = 2, volatile)]
    pub bit_field_5: rggen_verald_ral::Row1trg,
}

#[reg(width = 32)]
pub struct Register10 {
    #[field(lsb = 0, width = 2, step = 8, array = [4], reset = 0x0)]
    pub bit_field_0: verald::tb::ral::field_types::Rw,
    #[field(lsb = 2, width = 2, step = 8, array = [4], reset = 0x0)]
    pub bit_field_1: verald::tb::ral::field_types::Rw,
    #[field(lsb = 4, width = 2, step = 8, array = [4], reset = [0x0, 0x1, 0x2, 0x3, 0x1, 0x2, 0x3, 0x0, 0x2, 0x3, 0x0, 0x1, 0x3, 0x0, 0x1, 0x2])]
    pub bit_field_2: verald::tb::ral::field_types::Rw,
}

#[reg(width = 64, kind = indirect, array = [2, 4], block = Block0<_>, ref(register_0.bit_field_0), ref(register_0.bit_field_1), ref(register_0.bit_field_2, 0x0))]
pub struct Register11 {
    #[field(lsb = 0, width = 8, step = 16, array = [4], reset = 0x00)]
    pub bit_field_0: verald::tb::ral::field_types::Rw,
    #[field(lsb = 8, width = 8, step = 16, array = [4], reset = 0x00)]
    pub bit_field_1: verald::tb::ral::field_types::Rw,
}

#[reg(width = 64, kind = indirect, block = Block0<_>, ref(register_0.bit_field_2, 0x1))]
pub struct Register12 {
    #[field(lsb = 0, width = 1, reset = 0x0)]
    pub bit_field_0: verald::tb::ral::field_types::Rw,
    #[field(lsb = 32, width = 1, reset = 0x0)]
    pub bit_field_1: verald::tb::ral::field_types::Rw,
}

#[reg(width = 32)]
pub struct Register13 {
    #[field(lsb = 0, width = 2, reset = 0x0)]
    pub bit_field_0: rggen_verald_ral::Custom<rggen_verald_ral::ReadDefault, rggen_verald_ral::WriteDefault, false>,
    #[field(lsb = 2, width = 2, volatile)]
    pub bit_field_1: rggen_verald_ral::Custom<rggen_verald_ral::ReadDefault, rggen_verald_ral::WriteNone, false>,
    #[field(lsb = 4, width = 2, reset = 0x0)]
    pub bit_field_2: rggen_verald_ral::Custom<rggen_verald_ral::ReadDefault, rggen_verald_ral::WriteDefault, true>,
    #[field(lsb = 6, width = 2, reset = 0x0)]
    pub bit_field_3: rggen_verald_ral::Custom<rggen_verald_ral::ReadDefault, rggen_verald_ral::WriteDefault, false>,
    #[field(lsb = 8, width = 2, reset = 0x0)]
    pub bit_field_4: rggen_verald_ral::Custom<rggen_verald_ral::ReadClear, rggen_verald_ral::WriteSet1, false>,
    #[field(lsb = 10, width = 2, reset = 0x0)]
    pub bit_field_5: rggen_verald_ral::Custom<rggen_verald_ral::ReadSet, rggen_verald_ral::WriteClear1, false>,
    #[field(lsb = 12, width = 2, reset = 0x0, volatile)]
    pub bit_field_6: rggen_verald_ral::Custom<rggen_verald_ral::ReadDefault, rggen_verald_ral::WriteSet1, false>,
    #[field(lsb = 14, width = 2, reset = 0x0, volatile)]
    pub bit_field_7: rggen_verald_ral::Custom<rggen_verald_ral::ReadDefault, rggen_verald_ral::WriteClear1, false>,
    #[field(lsb = 16, width = 2, reset = 0x0, volatile)]
    pub bit_field_8: rggen_verald_ral::Custom<rggen_verald_ral::ReadDefault, rggen_verald_ral::WriteDefault, false>,
}

#[reg(width = 32)]
pub struct Register14 {
    #[field(lsb = 0, width = 8, reset = 0x00, volatile)]
    pub bit_field_0: verald::tb::ral::field_types::Rw,
    #[field(lsb = 8, width = 8, reset = 0x00, volatile)]
    pub bit_field_1: verald::tb::ral::field_types::Rw,
}

#[reg(width = 32)]
pub struct Register15 {
    #[field(lsb = 0, width = 1, volatile)]
    pub bit_field_0: verald::tb::ral::field_types::Ro,
}

#[reg(width = 32)]
pub struct Register16 {
    #[field(lsb = 0, width = 1, reset = 0x0)]
    pub bit_field_0: verald::tb::ral::field_types::Wo,
}

#[reg(width = 32, kind = rggen_verald_ral::Maskable)]
pub struct Register17 {
    #[field(lsb = 0, width = 16, reset = 0x0000)]
    pub bit_field_0: verald::tb::ral::field_types::Rw,
}

#[block]
pub struct Block0<Register19: verald::tb::ral::Block = verald::tb::ral::NullBlock> {
    #[addrmap(0x00)]
    pub register_0: Register0,
    #[addrmap(0x04)]
    pub register_1: Register1,
    #[addrmap(0x08)]
    pub register_2: Register2,
    #[addrmap(0x08)]
    pub register_3: Register3,
    #[addrmap(0x0c)]
    pub register_4: Register4,
    #[addrmap(0x10)]
    pub register_5: Register5,
    #[addrmap(0x14)]
    pub register_6: Register6,
    #[addrmap(0x1c)]
    pub register_7: Register7,
    #[addrmap(0x20)]
    pub register_8: Register8,
    #[addrmap(0x28)]
    pub register_9: Register9,
    #[addrmap(0x30, step = 0x8, array = [4])]
    pub register_10: Register10,
    #[addrmap(0x50)]
    pub register_11: Register11,
    #[addrmap(0x50)]
    pub register_12: Register12,
    #[addrmap(0x60)]
    pub register_13: Register13,
    #[addrmap(0x64)]
    pub register_14: Register14,
    #[addrmap(0x70)]
    pub register_15: Register15,
    #[addrmap(0x74)]
    pub register_16: Register16,
    #[addrmap(0x78)]
    pub register_17: Register17,
    #[addrmap(0x80, size = 0x80)]
    pub register_19: Register19,
}
