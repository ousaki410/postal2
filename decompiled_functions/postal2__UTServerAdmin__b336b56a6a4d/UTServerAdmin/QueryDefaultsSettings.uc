Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryDefaultsSettings'
function QueryDefaultsSettings()
{
	local @NULL Request;

	GameType = string(Level.Game.Class);
	GameClass = Class<GameInfo>(DynamicLoadObject(GameType, Class'Core.Class'));
	MaxPlayers = Request.GetVariable("MaxPlayers", string(Class<MPGameInfo>(GameClass).default.MaxPlayers));
	MaxPlayers = string(__NFUN_251__(int(MaxPlayers), 0, 16));
	Class<MPGameInfo>(GameClass).default.MaxPlayers = int(MaxPlayers);
	Response.Subst("MaxPlayers", MaxPlayers);
	MaxSpectators = Request.GetVariable("MaxSpectators", string(Class<MPGameInfo>(GameClass).default.MaxSpectators));
	MaxSpectators = string(__NFUN_251__(int(MaxSpectators), 0, 16));
	Class<MPGameInfo>(GameClass).default.MaxSpectators = int(MaxSpectators);
	Response.Subst("MaxSpectators", MaxSpectators);
	// End:0x25E
	if(__NFUN_123__(Request.GetVariable("Apply", ""), ""))
	{
		// End:0x1CC
		if(__NFUN_119__(Class<TeamGame>(GameClass), none))
		{
			PlayersBalanceTeams = Request.GetVariable("PlayersBalanceTeams", "false");
			Class<TeamGame>(GameClass).default.bPlayersBalanceTeams = __NFUN_124__(PlayersBalanceTeams, "true");
		}
		ForceRespawn = Request.GetVariable("ForceRespawn", "false");
		Class<DeathMatch>(GameClass).default.bForceRespawn = bool(ForceRespawn);
		PlayersMustBeReady = Request.GetVariable("PlayersMustBeReady", "false");
		Class<DeathMatch>(GameClass).default.bPlayersMustBeReady = bool(PlayersMustBeReady);
	}
	// End:0x358
	if(__NFUN_119__(Class<TeamGame>(GameClass), none))
	{
		PlayersBalanceTeams = string(Class<TeamGame>(GameClass).default.bPlayersBalanceTeams);
		// End:0x2AD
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
	ForceRespawn = string(Class<DeathMatch>(GameClass).default.bForceRespawn);
	// End:0x397
	if(__NFUN_124__(ForceRespawn, "true"))
	{
		ForceRespawn = " checked";		
	}
	else
	{
		ForceRespawn = "";
	}
	Response.Subst("ForceRespawnSubst", __NFUN_112__(__NFUN_112__("<tr><td>Force Respawn</td><td width=\"1%\"><input type=\"checkbox\" name=\"ForceRespawn\" value=\"true\"", ForceRespawn), "></td></tr>"));
	// End:0x93C
	if(__NFUN_119__(Class<MPGameInfo>(GameClass), none))
	{
		FragLimit = Request.GetVariable("FragLimit", string(Class<MPGameInfo>(GameClass).default.GoalScore));
		FragLimit = string(__NFUN_250__(int(FragLimit), 0));
		// End:0x4BB
		if(__NFUN_119__(Class<GrabBagGame>(GameClass), none))
		{
			FragLimit = string(Class<MPGameInfo>(GameClass).default.GoalScore);
		}
		Class<MPGameInfo>(GameClass).default.GoalScore = int(float(FragLimit));
		FragName = "Score Limit";
		Response.Subst("FragSubst", __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("<tr><td>", FragName), "</td><td width=\"1%\"><input type=\"text\" name=\"FragLimit\" maxlength=\"3\" size=\"3\" value=\""), FragLimit), "\"></td></tr>"));
		TimeLimit = Request.GetVariable("TimeLimit", string(Class<MPGameInfo>(GameClass).default.TimeLimit));
		TimeLimit = string(__NFUN_250__(int(TimeLimit), 0));
		Response.Subst("TimeLimitSubst", __NFUN_112__(__NFUN_112__("<tr><td>Time Limit</td><td width=\"1%\"><input type=\"text\" name=\"TimeLimit\" maxlength=\"3\" size=\"3\" value=\"", TimeLimit), "\"></td></tr>"));
		Class<MPGameInfo>(GameClass).default.TimeLimit = int(float(TimeLimit));
		PlayersMustBeReady = string(Class<DeathMatch>(GameClass).default.bPlayersMustBeReady);
		// End:0x6E4
		if(__NFUN_124__(PlayersMustBeReady, "true"))
		{
			Response.Subst("PlayersMustBeReady", " checked");
		}
		Class<DeathMatch>(GameClass).default.bPlayersMustBeReady = bool(PlayersMustBeReady);
		// End:0x803
		if(__NFUN_114__(Class<CTFGame>(GameClass), none))
		{
			MaxLives = Request.GetVariable("MaxLives", string(Class<DeathMatch>(GameClass).default.MaxLives));
			MaxLives = string(__NFUN_250__(int(MaxLives), 0));
			Response.Subst("MaxLivesSubst", __NFUN_112__(__NFUN_112__("<tr><td>Max Lives</td><td><input type=\"text\" name=\"MaxLives\" maxlength=\"3\" size=\"3\" value=\"", MaxLives), "\"></td></tr>"));
			Class<DeathMatch>(GameClass).default.MaxLives = int(MaxLives);
		}
		// End:0x93C
		if(__NFUN_119__(Class<TeamGame>(GameClass), none))
		{
			FRIENDLYFIRE = Request.GetVariable("FriendlyFire", string(__NFUN_171__(Class<TeamGame>(GameClass).default.FriendlyFireScale, float(100))));
			FRIENDLYFIRE = string(__NFUN_249__(__NFUN_250__(int(FRIENDLYFIRE), 0), 100));
			Class<TeamGame>(GameClass).default.FriendlyFireScale = __NFUN_172__(float(FRIENDLYFIRE), 100.0000000);
			Response.Subst("FriendlyFireSubst", __NFUN_112__(__NFUN_112__("<tr><td>Friendly Fire: [0-100]%</td><td width=\"1%\"><input type=\"text\" name=\"FriendlyFire\" maxlength=\"3\" size=\"3\" value=\"", FRIENDLYFIRE), "\"></td></tr>"));
		}
	}
	Response.Subst("PostAction", DefaultsSettingsPage);
	Response.Subst("GameType", GameType);
	Response.IncludeUHTM(__NFUN_112__(DefaultsSettingsPage, htm));
	Response.ClearSubst();
	GameClass.static.StaticSaveConfig();
	return;
}
