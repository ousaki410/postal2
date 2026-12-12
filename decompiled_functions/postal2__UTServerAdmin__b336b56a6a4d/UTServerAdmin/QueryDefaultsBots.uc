Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryDefaultsBots'
function QueryDefaultsBots()
{
	local @NULL Request;

	GameType = Request.GetVariable("GameType", GameTypeList.Data);
	GameClass = Class<GameInfo>(DynamicLoadObject(GameType, Class'Core.Class'));
	// End:0x1ED
	if(__NFUN_123__(Request.GetVariable("Apply", ""), ""))
	{
		AutoFill = Request.GetVariable("AutoFillBots", "false");
		Class<DeathMatch>(GameClass).default.bAutoFillBots = bool(AutoFill);
		BotDifficulty = int(Request.GetVariable("BotDifficulty", string(BotDifficulty)));
		Class<MPGameInfo>(GameClass).default.BotDifficulty = float(BotDifficulty);
		MinPlayers = __NFUN_249__(__NFUN_250__(int(Request.GetVariable("MinPlayers", string(MinPlayers))), 0), 8);
		Class<MPGameInfo>(GameClass).default.MinPlayers = MinPlayers;
		AutoAdjustSkill = Request.GetVariable("AutoAdjustSkill", "false");
		Class<DeathMatch>(GameClass).default.bAdjustSkill = bool(AutoAdjustSkill);
		// End:0x1DE
		if(__NFUN_119__(Class<TeamGame>(GameClass), none))
		{
			BalanceTeams = Request.GetVariable("BalanceTeams", "false");
			Class<TeamGame>(GameClass).default.bBalanceTeams = bool(BalanceTeams);
		}
		GameClass.static.StaticSaveConfig();
	}
	AutoFill = string(Class<DeathMatch>(GameClass).default.bAutoFillBots);
	BotDifficulty = int(Class<MPGameInfo>(GameClass).default.BotDifficulty);
	MinPlayers = Class<MPGameInfo>(GameClass).default.MinPlayers;
	AutoAdjustSkill = string(Class<DeathMatch>(GameClass).default.bAdjustSkill);
	// End:0x290
	if(__NFUN_124__(AutoFill, "true"))
	{
		Response.Subst("AutoFillBots", " checked");
	}
	// End:0x2BC
	if(__NFUN_119__(Class<TeamGame>(GameClass), none))
	{
		BalanceTeams = string(Class<TeamGame>(GameClass).default.bBalanceTeams);
	}
	Response.Subst(__NFUN_112__("BotDifficulty", string(BotDifficulty)), " selected");
	Response.Subst("MinPlayers", string(MinPlayers));
	// End:0x34A
	if(__NFUN_124__(AutoAdjustSkill, "true"))
	{
		Response.Subst("AutoAdjustSkill", " checked");
	}
	// End:0x41F
	if(__NFUN_119__(Class<TeamGame>(GameClass), none))
	{
		// End:0x37D
		if(__NFUN_124__(BalanceTeams, "true"))
		{
			BalanceTeams = " checked";			
		}
		else
		{
			BalanceTeams = "";
		}
		Response.Subst("BalanceSubst", __NFUN_112__(__NFUN_112__("<tr><td>Bots Balance Teams</td><td width=\"1%\"><input type=\"checkbox\" name=\"BalanceTeams\" value=\"true\"", BalanceTeams), "></td></tr>"));
	}
	Response.Subst("PostAction", DefaultsBotsPage);
	Response.Subst("GameType", GameType);
	Response.IncludeUHTM(__NFUN_112__(DefaultsBotsPage, htm));
	Response.ClearSubst();
	return;
}
