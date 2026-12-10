-- Super+B was the browser key on the hyprlang port. Quattro's own browser
-- chords are Super+Shift+Return and Super+Shift+B.
o.bind("SUPER + B", "Web browser", { omarchy = "browser" })

-- Windows+L. Default Quattro uses this chord to cycle the workspace layout
-- (Super+Ctrl+L was the lock). Super+Alt+L still cycles the layout backward.
o.rebind("SUPER + L", "Lock system", "omarchy-system-lock")
