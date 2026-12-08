#![cfg_attr(rustfmt, rustfmt_skip)]

use verald::tb::ral::{block, regfile};

pub mod register_file_0 {
    use verald::tb::ral::reg;

    #[reg(width = 32)]
    pub struct Register0 {
        #[field(lsb = 0, width = 8, reset = 0x00)]
        pub bit_field_0: verald::tb::ral::field_types::Rw,
    }

    #[reg(width = 32)]
    pub struct Register1 {
        #[field(lsb = 0, width = 8, reset = 0x00)]
        pub bit_field_0: verald::tb::ral::field_types::Rw,
    }
}

#[regfile]
pub struct RegisterFile0 {
    #[addrmap(0x00)]
    pub register_0: register_file_0::Register0,
    #[addrmap(0x04)]
    pub register_1: register_file_0::Register1,
}

pub mod register_file_1 {
    use verald::tb::ral::reg;

    #[reg(width = 32, kind = indirect, array = [2], block = super::Block1, ref(register_file_0.register_0.bit_field_0), ref(register_file_0.register_1.bit_field_0, 0x00))]
    pub struct Register0 {
        #[field(lsb = 0, width = 8, reset = 0x00)]
        pub bit_field_0: verald::tb::ral::field_types::Rw,
    }

    #[reg(width = 32, kind = indirect, array = [2], block = super::Block1, ref(register_file_0.register_0.bit_field_0), ref(register_file_0.register_1.bit_field_0, 0x01))]
    pub struct Register1 {
        #[field(lsb = 0, width = 8, reset = 0x00)]
        pub bit_field_0: verald::tb::ral::field_types::Rw,
    }
}

#[regfile(block = Block1)]
pub struct RegisterFile1 {
    #[addrmap(0x00)]
    pub register_0: register_file_1::Register0,
    #[addrmap(0x00)]
    pub register_1: register_file_1::Register1,
}

pub mod register_file_2 {
    use verald::tb::ral::regfile;

    pub mod register_file_0 {
        use verald::tb::ral::reg;

        #[reg(width = 32, block = super::super::Block1)]
        pub struct Register0 {
            #[field(lsb = 0, width = 4, array = [2], reset = 0x0)]
            pub bit_field_0: verald::tb::ral::field_types::Rw,
            #[field(lsb = 8, width = 4, array = [2], reset = 0x0, ref(register_file_0.register_0.bit_field_0))]
            pub bit_field_1: rggen_verald_ral::Rwe,
            #[field(lsb = 16, width = 4, array = [2], reset = 0x0, ref(register_file_2[..].register_file_0.register_1.bit_field_0[..]))]
            pub bit_field_2: rggen_verald_ral::Rwl,
        }

        #[reg(width = 32)]
        pub struct Register1 {
            #[field(lsb = 0, width = 1, array = [2], reset = 0x0)]
            pub bit_field_0: verald::tb::ral::field_types::Rw,
        }
    }

    #[regfile(block = super::Block1)]
    pub struct RegisterFile0 {
        #[addrmap(0x00, array = [2, 3])]
        pub register_0: register_file_0::Register0,
        #[addrmap(0x18)]
        pub register_1: register_file_0::Register1,
    }
}

#[regfile(block = Block1)]
pub struct RegisterFile2 {
    #[addrmap(0x00)]
    pub register_file_0: register_file_2::RegisterFile0,
}

#[block]
pub struct Block1 {
    #[addrmap(0x00)]
    pub register_file_0: RegisterFile0,
    #[addrmap(0x10)]
    pub register_file_1: RegisterFile1,
    #[addrmap(0x20, step = 0x20, array = [2])]
    pub register_file_2: RegisterFile2,
}
