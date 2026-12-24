-- Decompiled with Potassium's decompiler.

local ServiceModule = require(script:FindFirstAncestor("client").ServiceModule);
local ServerSettings = ServiceModule.ServerSettings;
local List = ServiceModule.PlayerGui.TopBar.Fake_TopBar.List;

function UpdateServerType()
    -- upvalues: ServerSettings (copy), List (copy)
    local Attribute = ServerSettings:GetAttribute("ServerType");
    List.Server.Visible = Attribute ~= nil;
    List.Server.Text = Attribute;
end;

function UpdateServerName()
    -- upvalues: ServerSettings (copy), List (copy)
    local Attribute = ServerSettings:GetAttribute("ServerName");
    List.ServerName.Text = Attribute or "";
end;

UpdateServerType();
UpdateServerName();
ServerSettings:GetAttributeChangedSignal("ServerType"):Connect(UpdateServerType);
ServerSettings:GetAttributeChangedSignal("ServerName"):Connect(UpdateServerName);

return true;