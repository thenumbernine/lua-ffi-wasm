#!/usr/bin/env luajit
local ffi = require 'ffi'
local assert = require 'ext.assert'

assert.eq(ffi.sizeof'uint16_t', 2)
assert.eq(ffi.sizeof'uint16_t[16]', 2*16)
assert.eq(ffi.sizeof'uint16_t[16][85]', 2*16*85)

local function arrayType(baseType, size)
	size = math.floor(size)
	return ffi.typeof('$['..size..']', baseType)
end

local uint16_t = ffi.typeof'uint16_t'
assert.eq(ffi.sizeof(uint16_t), 2)

local uint16_t_16 = arrayType(uint16_t, 16)
assert.eq(ffi.sizeof(uint16_t_16), 2*16)

local uint16_t_16_85 = arrayType(uint16_t_16, 85)
assert.eq(ffi.sizeof(uint16_t_16_85), 2*16*85)

local T = ffi.typeof([[struct {
	$ a;
	int b;
}]], uint16_t_16_85)
assert.eq(ffi.offsetof(T, 'b'), 2*16*85)
