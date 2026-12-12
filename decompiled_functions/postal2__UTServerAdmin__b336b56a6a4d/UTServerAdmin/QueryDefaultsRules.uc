Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryDefaultsRules'
function QueryDefaultsRules()
{
	local @NULL Request;

	GameType = string(Level.Game.Class);
	GameClass = Class<GameInfo>(DynamicLoadObject(GameType, Class'Core.Class'));
	MaxPlayers = Request.GetVariable("MaxPlayers", string(Class<MPGameInfo>(GameClass).default.MaxPlayers));
	MaxPlayers = string(__NFUN_250__(int(MaxPlayers), 0));
	Class<MPGameInfo>(GameClass).default.MaxPlayers = int(MaxPlayers);
	Response.Subst("MaxPlayers", MaxPlayers);
	MaxSpectators = Request.GetVariable("MaxSpectators", string(Class<MPGameInfo>(GameClass).default.MaxSpectators));
	MaxSpectators = string(__NFUN_250__(int(MaxSpectators), 0));
	Class<MPGameInfo>(GameClass).default.MaxSpectators = int(MaxSpectators);
	Response.Subst("MaxSpectators", MaxSpectators);
	WeaponsStay = "false";
	Tournament = "false";
	// End:0x233
	if(__NFUN_123__(Request.GetVariable("Apply", ""), ""))
	{
		// End:0x1E2
		if(__NFUN_119__(Class<TeamGame>(GameClass), none))
		{
			PlayersBalanceTeams = Request.GetVariable("PlayersBalanceTeams", "false");
			Class<TeamGame>(GameClass).default.bPlayersBalanceTeams = __NFUN_124__(PlayersBalanceTeams, "true");
		}
		WeaponsStay = Request.GetVariable("WeaponsStay", "false");
		Tournament = Request.GetVariable("Tournament", "false");
	}
	// End:0x269
	if(__NFUN_124__(WeaponsStay, "true"))
	{
		Response.Subst("WeaponsStay", " checked");
	}
	// End:0x29E
	if(__NFUN_124__(Tournament, "true"))
	{
		Response.Subst("Tournament", " checked");
	}
	// End:0x37C
	if(__NFUN_119__(Class<TeamGame>(GameClass), none))
	{
		// End:0x2D1
		if(__NFUN_124__(PlayersBalanceTeams, "true"))
		{
			PlayersBalanceTeams = " checked";			
		}
		else
		{
			PlayersBalanceTeams = "";
		}
		Response.Subst("BalanceSubst", __NFUN_112__(__NFUN_112__("<tr><td>Force Balanced Teams</td><td width=\"1%\"><input type=\"checkbox\" name=\"PlayersBalanceTeams\" value=\"true\"", PlayersBalanceTeams), "></td></tr>"));
	}
	Response.Subst("PostAction", DefaultsRulesPage);
	Response.Subst("GameType", GameType);
	Response.IncludeUHTM(__NFUN_112__(DefaultsRulesPage, htm));
	Response.ClearSubst();
	GameClass.static.StaticSaveConfig();
	return;
}
