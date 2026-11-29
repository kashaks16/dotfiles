package.path = os.getenv("HOME") .. "/.config/hypr/?.lua;" .. package.path

require("env")
require("startup")
require("config")
require("binds")
