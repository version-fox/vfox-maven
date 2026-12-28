-- Copyright 2026 Han Li and contributors
--
-- Licensed under the Apache License, Version 2.0 (the "License");
-- you may not use this file except in compliance with the License.
-- You may obtain a copy of the License at
--
--   http://www.apache.org/licenses/LICENSE-2.0
--
-- Unless required by applicable law or agreed to in writing, software
-- distributed under the License is distributed on an "AS IS" BASIS,
-- WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
-- See the License for the specific language governing permissions and
-- limitations under the License.

local test = require("vfox.test")
local plugin = test.load({ env = {} })

-- vfox can reuse this result even if the shell sets M2_HOME after activation.
local selected = "/sdks/maven-3.10.1"
local keys = plugin:EnvKeys({ path = selected })
assert(#keys == 2, "EnvKeys must set both PATH and M2_HOME in a clean shell")
assert(keys[1].key == "PATH", keys[1].key)
assert(keys[1].value == selected .. "/bin", keys[1].value)
assert(keys[2].key == "M2_HOME", keys[2].key)
assert(keys[2].value == selected, keys[2].value)

print("PASS: EnvKeys sets PATH and M2_HOME in a clean shell")
