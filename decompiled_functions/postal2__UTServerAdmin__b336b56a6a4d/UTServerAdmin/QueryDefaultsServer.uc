Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryDefaultsServer'
function QueryDefaultsServer()
{
	local @NULL Request;

	ServerName = Class'Engine.GameReplicationInfo'.default.ServerName;
	AdminName = Class'Engine.GameReplicationInfo'.default.AdminName;
	AdminEmail = Class'Engine.GameReplicationInfo'.default.AdminEmail;
	MOTDLine1 = Class'Engine.GameReplicationInfo'.default.MOTDLine1;
	MOTDLine2 = Class'Engine.GameReplicationInfo'.default.MOTDLine2;
	MOTDLine3 = Class'Engine.GameReplicationInfo'.default.MOTDLine3;
	MOTDLine4 = Class'Engine.GameReplicationInfo'.default.MOTDLine4;
	GamePassword = Level.ConsoleCommand(__NFUN_168__(__NFUN_168__("get", "Engine.AccessControl"), "GamePassword"));
	bDoUplink = Class'IpDrv.UdpServerUplink'.default.DoUplink;
	bWorldLog = Level.Game.default.bEnableStatLogging;
	// End:0x3C5
	if(__NFUN_123__(Request.GetVariable("Apply", ""), ""))
	{
		ServerName = Request.GetVariable("ServerName", "");
		AdminName = Request.GetVariable("AdminName", "");
		AdminEmail = Request.GetVariable("AdminEmail", "");
		MOTDLine1 = Request.GetVariable("MOTDLine1", "");
		MOTDLine2 = Request.GetVariable("MOTDLine2", "");
		MOTDLine3 = Request.GetVariable("MOTDLine3", "");
		MOTDLine4 = Request.GetVariable("MOTDLine4", "");
		bDoUplink = bool(Request.GetVariable("DoUplink", "false"));
		bWorldLog = bool(Request.GetVariable("WorldLog", "false"));
		GamePassword = Request.GetVariable("GamePassword", "");
		Class'Engine.GameReplicationInfo'.default.ServerName = ServerName;
		Class'Engine.GameReplicationInfo'.default.AdminName = AdminName;
		Class'Engine.GameReplicationInfo'.default.AdminEmail = AdminEmail;
		Class'Engine.GameReplicationInfo'.default.MOTDLine1 = MOTDLine1;
		Class'Engine.GameReplicationInfo'.default.MOTDLine2 = MOTDLine2;
		Class'Engine.GameReplicationInfo'.default.MOTDLine3 = MOTDLine3;
		Class'Engine.GameReplicationInfo'.default.MOTDLine4 = MOTDLine4;
		Class'Engine.GameReplicationInfo'.static.StaticSaveConfig();
		Class'IpDrv.UdpServerUplink'.default.DoUplink = bDoUplink;
		Class'IpDrv.UdpServerUplink'.static.StaticSaveConfig();
		Level.ConsoleCommand(__NFUN_112__(__NFUN_168__(__NFUN_168__("set", "Engine.AccessControl"), "GamePassword "), GamePassword));
		Level.Game.default.bEnableStatLogging = bWorldLog;
		Level.Game.StaticSaveConfig();
	}
	Response.Subst("ServerName", ServerName);
	Response.Subst("AdminName", AdminName);
	Response.Subst("AdminEmail", AdminEmail);
	Response.Subst("MOTDLine1", MOTDLine1);
	Response.Subst("MOTDLine2", MOTDLine2);
	Response.Subst("MOTDLine3", MOTDLine3);
	Response.Subst("MOTDLine4", MOTDLine4);
	Response.Subst("GamePassword", GamePassword);
	// End:0x4EE
	if(bDoUplink)
	{
		Response.Subst("DoUplink", " checked");
	}
	// End:0x51A
	if(bWorldLog)
	{
		Response.Subst("WorldLog", " checked");
	}
	Response.Subst("PostAction", DefaultsServerPage);
	Response.IncludeUHTM(__NFUN_112__(DefaultsServerPage, htm));
	return;
}
