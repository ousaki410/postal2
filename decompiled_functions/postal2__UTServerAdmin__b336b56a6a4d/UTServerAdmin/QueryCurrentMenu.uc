Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryCurrentMenu'
function QueryCurrentMenu()
{
	local @NULL Request;

	Page = Request.GetVariable("Page", CurrentGamePage);
	GameType = string(Level.Game.Class);
	Response.Subst("DefaultBG", DefaultBG);
	Response.Subst("PlayersBG", DefaultBG);
	Response.Subst("GameBG", DefaultBG);
	Response.Subst("ConsoleBG", DefaultBG);
	Response.Subst("MutatorsBG", DefaultBG);
	Response.Subst("RestartBG", DefaultBG);
	Response.Subst("MapsBG", DefaultBG);
	Response.Subst("RulesBG", DefaultBG);
	Response.Subst("SettingsBG", DefaultBG);
	Response.Subst("BotsBG", DefaultBG);
	Response.Subst("ServerBG", DefaultBG);
	Response.Subst("IPPolicyBG", DefaultBG);
	switch(Page)
	{
		// End:0x1DB
		case CurrentPlayersPage:
			Response.Subst("PlayersBG", HighlightedBG);
			// End:0x379
			break;
		// End:0x202
		case CurrentGamePage:
			Response.Subst("GameBG", HighlightedBG);
			// End:0x379
			break;
		// End:0x22C
		case CurrentConsolePage:
			Response.Subst("ConsoleBG", HighlightedBG);
			// End:0x379
			break;
		// End:0x257
		case CurrentMutatorsPage:
			Response.Subst("MutatorsBG", HighlightedBG);
			// End:0x379
			break;
		// End:0x281
		case CurrentRestartPage:
			Response.Subst("RestartBG", HighlightedBG);
			// End:0x379
			break;
		// End:0x2A8
		case DefaultsMapsPage:
			Response.Subst("MapsBG", HighlightedBG);
			// End:0x379
			break;
		// End:0x2D0
		case DefaultsRulesPage:
			Response.Subst("RulesBG", HighlightedBG);
			// End:0x379
			break;
		// End:0x2FB
		case DefaultsSettingsPage:
			Response.Subst("SettingsBG", HighlightedBG);
			// End:0x379
			break;
		// End:0x322
		case DefaultsBotsPage:
			Response.Subst("BotsBG", HighlightedBG);
			// End:0x379
			break;
		// End:0x34B
		case DefaultsServerPage:
			Response.Subst("ServerBG", HighlightedBG);
			// End:0x379
			break;
		// End:0x376
		case DefaultsIPPolicyPage:
			Response.Subst("IPPolicyBG", HighlightedBG);
			// End:0x379
			break;
		// End:0xFFFF
		default:
			break;
	}
	Response.Subst("PlayersURI", __NFUN_112__(__NFUN_112__(CurrentPage, "?Page="), CurrentPlayersPage));
	Response.Subst("GameURI", __NFUN_112__(__NFUN_112__(CurrentPage, "?Page="), CurrentGamePage));
	Response.Subst("ConsoleURI", __NFUN_112__(__NFUN_112__(CurrentPage, "?Page="), CurrentConsolePage));
	Response.Subst("MutatorsURI", __NFUN_112__(__NFUN_112__(CurrentPage, "?Page="), CurrentMutatorsPage));
	Response.Subst("RestartURI", __NFUN_112__(__NFUN_112__(CurrentPage, "?Page="), CurrentRestartPage));
	Response.Subst("MapsURI", __NFUN_112__(__NFUN_112__(CurrentPage, "?Page="), DefaultsMapsPage));
	Response.Subst("RulesURI", __NFUN_112__(__NFUN_112__(CurrentPage, "?Page="), DefaultsRulesPage));
	Response.Subst("SettingsURI", __NFUN_112__(__NFUN_112__(CurrentPage, "?Page="), DefaultsSettingsPage));
	Response.Subst("BotsURI", __NFUN_112__(__NFUN_112__(CurrentPage, "?Page="), DefaultsBotsPage));
	Response.Subst("ServerURI", __NFUN_112__(__NFUN_112__(CurrentPage, "?Page="), DefaultsServerPage));
	Response.Subst("IPPolicyURI", __NFUN_112__(__NFUN_112__(CurrentPage, "?Page="), DefaultsIPPolicyPage));
	Response.IncludeUHTM(__NFUN_112__(CurrentMenuPage, htm));
	Response.ClearSubst();
	return;
}
