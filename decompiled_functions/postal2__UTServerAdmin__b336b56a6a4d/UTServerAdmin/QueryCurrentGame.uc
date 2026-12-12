Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryCurrentGame'
function QueryCurrentGame()
{
	local @NULL Request;

	// End:0x7A
	if(__NFUN_123__(Request.GetVariable("SwitchGameTypeAndMap", ""), ""))
	{
		ServerChangeMap(Request, Response, Request.GetVariable("MapSelect"), Request.GetVariable("GameTypeSelect"));		
	}
	else
	{
		// End:0x257
		if(__NFUN_123__(Request.GetVariable("SwitchGameType", ""), ""))
		{
			NewGameType = Request.GetVariable("GameTypeSelect");
			NewClass = Class<MPGameInfo>(DynamicLoadObject(NewGameType, Class'Core.Class'));
			ReloadExcludeMaps(ExcludeMaps, NewGameType);
			ReloadIncludeMaps(ExcludeMaps, IncludeMaps, NewGameType);
			Response.Subst("GameTypeButton", "");
			Response.Subst("MapButton", "<input type=\"submit\" name=\"SwitchGameTypeAndMap\" value=\"Switch\">");
			Response.Subst("GameTypeSelect", __NFUN_112__(__NFUN_112__(__NFUN_112__(NewClass.default.GameName, "<input type=\"hidden\" name=\"GameTypeSelect\" value=\""), NewGameType), "\">"));
			Response.Subst("MapSelect", GenerateMapListSelect(IncludeMaps));
			Response.Subst("PostAction", CurrentGamePage);
			Response.IncludeUHTM(__NFUN_112__(CurrentGamePage, htm));			
		}
		else
		{
			// End:0x2C0
			if(__NFUN_123__(Request.GetVariable("SwitchMap", ""), ""))
			{
				ServerChangeMap(Request, Response, Request.GetVariable("MapSelect"), string(Level.Game.Class));				
			}
			else
			{
				ReloadExcludeMaps(ExcludeMaps, string(Level.Game.Class));
				ReloadIncludeMaps(ExcludeMaps, IncludeMaps, string(Level.Game.Class));
				Response.Subst("GameTypeButton", "<input type=\"submit\" name=\"SwitchGameType\" value=\"Switch\">");
				Response.Subst("MapButton", "<input type=\"submit\" name=\"SwitchMap\" value=\"Switch\">");
				Response.Subst("GameTypeSelect", __NFUN_112__(__NFUN_112__("<select name=\"GameTypeSelect\">", GenerateGameTypeOptions(string(Level.Game.Class))), "</select>"));
				Response.Subst("MapSelect", GenerateMapListSelect(IncludeMaps, __NFUN_112__(__NFUN_128__(string(Level), __NFUN_126__(string(Level), ".")), ".fuk")));
				Response.Subst("PostAction", CurrentGamePage);
				Response.IncludeUHTM(__NFUN_112__(CurrentGamePage, htm));
			}
		}
	}
	return;
}
