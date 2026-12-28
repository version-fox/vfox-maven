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

-- Older mvn launchers start the Maven named by M2_HOME even when PATH selects another one.
local plugin = test.load({ env = { M2_HOME = "/sdks/maven-3.9.9" } })
for _, selected in ipairs({ "/sdks/maven-3.3.9", "/sdks/maven-3.0.5" }) do
    local values = {}
    for _, entry in ipairs(plugin:EnvKeys({ path = selected })) do
        values[entry.key] = entry.value
    end
    assert(values.M2_HOME == selected, "M2_HOME must follow the selected Maven")
    assert(values.PATH == selected .. "/bin", values.PATH)
end

print("PASS: EnvKeys overrides an inherited M2_HOME on each selection")
