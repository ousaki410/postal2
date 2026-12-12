Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryDefaultsMenu'
function QueryDefaultsMenu()
{
	local @NULL Request;

	GameType = Request.GetVariable("GameType");
	Page = Request.GetVariable("Page");
	// End:0x65
	if(__NFUN_122__(GameType, ""))
	{
		GameType = string(Level.Game.Class);
	}
	// End:0xD0
	if(__NFUN_123__(Request.GetVariable("GameTypeSet", ""), ""))
	{
		TempStr = Request.GetVariable("GameTypeSelect", GameType);
		// End:0xD0
		if(__NFUN_129__(__NFUN_124__(TempStr, GameType)))
		{
			GameType = TempStr;
		}
	}
	Response.Subst("PostAction", DefaultsPage);
	Response.Subst("GameType", GameType);
	Response.Subst("Page", Page);
	Response.Subst("GameTypeOptions", GenerateGameTypeOptions(GameType));
	Response.Subst("DefaultBG", DefaultBG);
	Response.Subst("MapsBG", DefaultBG);
	Response.Subst("RulesBG", DefaultBG);
	Response.Subst("SettingsBG", DefaultBG);
	Response.Subst("BotsBG", DefaultBG);
	Response.Subst("ServerBG", DefaultBG);
	Response.Subst("IPPolicyBG", DefaultBG);
	Response.Subst("RestartBG", DefaultBG);
	switch(Page)
	{
		// End:0x272
		case DefaultsMapsPage:
			Response.Subst("MapsBG", HighlightedBG);
			// End:0x36D
			break;
		// End:0x29A
		case DefaultsRulesPage:
			Response.Subst("RulesBG", HighlightedBG);
			// End:0x36D
			break;
		// End:0x2C5
		case DefaultsSettingsPage:
			Response.Subst("SettingsBG", HighlightedBG);
			// End:0x36D
			break;
		// End:0x2EC
		case DefaultsBotsPage:
			Response.Subst("BotsBG", HighlightedBG);
			// End:0x36D
			break;
		// End:0x315
		case DefaultsServerPage:
			Response.Subst("ServerBG", HighlightedBG);
			// End:0x36D
			break;
		// End:0x340
		case DefaultsIPPolicyPage:
			Response.Subst("IPPolicyBG", HighlightedBG);
			// End:0x36D
			break;
		// End:0x36A
		case DefaultsRestartPage:
			Response.Subst("RestartBG", HighlightedBG);
			// End:0x36D
			break;
		// End:0xFFFF
		default:
			break;
	}
	Response.Subst("MapsURI", __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(DefaultsPage, "?GameType="), GameType), "&Page="), DefaultsMapsPage));
	Response.Subst("RulesURI", __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(DefaultsPage, "?GameType="), GameType), "&Page="), DefaultsRulesPage));
	Response.Subst("SettingsURI", __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(DefaultsPage, "?GameType="), GameType), "&Page="), DefaultsSettingsPage));
	Response.Subst("BotsURI", __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(DefaultsPage, "?GameType="), GameType), "&Page="), DefaultsBotsPage));
	Response.Subst("ServerURI", __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(DefaultsPage, "?GameType="), GameType), "&Page="), DefaultsServerPage));
	Response.Subst("IPPolicyURI", __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(DefaultsPage, "?GameType="), GameType), "&Page="), DefaultsIPPolicyPage));
	Response.Subst("RestartURI", __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(DefaultsPage, "?GameType="), GameType), "&Page="), DefaultsRestartPage));
	Response.IncludeUHTM(__NFUN_112__(DefaultsMenuPage, htm));
	Response.ClearSubst();
	return;
}
