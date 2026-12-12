Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.Query'
event Query()
{
	local @NULL Request;

	Response.Subst("BugAddress", "support@gopostal.com");
	switch(__NFUN_127__(Request.URI, 1))
	{
		// End:0x49
		case "":
		// End:0x64
		case RootPage:
			QueryRoot(Request, Response);
			// End:0x2A8
			break;
		// End:0x7F
		case MenuPage:
			QueryMenu(Request, Response);
			// End:0x2A8
			break;
		// End:0x9A
		case CurrentPage:
			QueryCurrent(Request, Response);
			// End:0x2A8
			break;
		// End:0xB5
		case CurrentMenuPage:
			QueryCurrentMenu(Request, Response);
			// End:0x2A8
			break;
		// End:0xD0
		case CurrentPlayersPage:
			QueryCurrentPlayers(Request, Response);
			// End:0x2A8
			break;
		// End:0xEB
		case CurrentGamePage:
			QueryCurrentGame(Request, Response);
			// End:0x2A8
			break;
		// End:0x106
		case CurrentConsolePage:
			QueryCurrentConsole(Request, Response);
			// End:0x2A8
			break;
		// End:0x121
		case CurrentConsoleLogPage:
			QueryCurrentConsoleLog(Request, Response);
			// End:0x2A8
			break;
		// End:0x13C
		case CurrentConsoleSendPage:
			QueryCurrentConsoleSend(Request, Response);
			// End:0x2A8
			break;
		// End:0x157
		case CurrentMutatorsPage:
			QueryCurrentMutators(Request, Response);
			// End:0x2A8
			break;
		// End:0x15F
		case CurrentRestartPage:
		// End:0x185
		case DefaultsRestartPage:
			// End:0x182
			if(__NFUN_129__(MapIsChanging()))
			{
				QueryRestartPage(Request, Response);
			}
			// End:0x2A8
			break;
		// End:0x1A0
		case DefaultsPage:
			QueryDefaults(Request, Response);
			// End:0x2A8
			break;
		// End:0x1BB
		case DefaultsMenuPage:
			QueryCurrentMenu(Request, Response);
			// End:0x2A8
			break;
		// End:0x1D6
		case DefaultsMapsPage:
			QueryDefaultsMaps(Request, Response);
			// End:0x2A8
			break;
		// End:0x1F1
		case DefaultsRulesPage:
			QueryDefaultsRules(Request, Response);
			// End:0x2A8
			break;
		// End:0x20C
		case DefaultsSettingsPage:
			QueryDefaultsSettings(Request, Response);
			// End:0x2A8
			break;
		// End:0x227
		case DefaultsBotsPage:
			QueryDefaultsBots(Request, Response);
			// End:0x2A8
			break;
		// End:0x242
		case DefaultsServerPage:
			QueryDefaultsServer(Request, Response);
			// End:0x2A8
			break;
		// End:0x25D
		case DefaultsIPPolicyPage:
			QueryDefaultsIPPolicy(Request, Response);
			// End:0x2A8
			break;
		// End:0xFFFF
		default:
			Response.SendText(__NFUN_112__(__NFUN_112__("ERROR: Page not found or enabled (", Request.URI), ")"));
			break;
	}
	return;
}
