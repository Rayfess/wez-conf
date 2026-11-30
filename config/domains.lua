local platform = require('utils.platform')

---@type Config
local options = {
   -- ref: https://wezfurlong.org/wezterm/config/lua/SshDomain.html
   ssh_domains = {},

   -- ref: https://wezfurlong.org/wezterm/multiplexing.html#unix-domains
   unix_domains = {},

   -- ref: https://wezfurlong.org/wezterm/config/lua/WslDomain.html
   wsl_domains = {},
}

-- change into your personalized wsl env, correspond to shortcut wsl spawnTab with domain name
if platform.is_win then
   options.wsl_domains = {
      {
         name = 'wsl:debian-bash',
         distribution = 'Debian',
         username = 'nann',
         default_cwd = '/home/nann',
         default_prog = { 'zsh', '-l' },
      },
   }
end

return options
