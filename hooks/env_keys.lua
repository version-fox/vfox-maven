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

--- @class EnvKeysContext
--- @field path string SDK installation directory

--- Each SDK may have different environment variable configurations.
--- This allows plugins to define custom environment variables (including PATH settings)
--- Note: Be sure to distinguish between environment variable settings for different platforms!
--- @param ctx EnvKeysContext Context information
function PLUGIN:EnvKeys(ctx)
    --- this variable is same as ctx.sdkInfo['plugin-name'].path
    local mainPath = ctx.path
    local keys = {
        {
            key = "PATH",
            value = mainPath .. "/bin",
        },
    }
    -- Maven 2 and 3.0 through 3.3 start the Maven named by M2_HOME. Override a stale
    -- value, but leave it unset in a clean shell so it cannot outlive the selection.
    if (os.getenv("M2_HOME") or "") ~= "" then
        table.insert(keys, { key = "M2_HOME", value = mainPath })
    end
    return keys
end
