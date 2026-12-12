Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.GenerateMapListOptions'
function GenerateMapListOptions()
{
	local string GameType;

	GameClass = Class<GameInfo>(DynamicLoadObject(GameType, Class'Core.Class'));
	// End:0x29
	if(__NFUN_114__(GameClass, none))
	{
		return "";
	}
	DefaultBaseClass = GameClass.default.MapListType;
	// End:0x4C
	if(__NFUN_122__(DefaultBaseClass, ""))
	{
		return "";
	}
	NextDefault = "Custom";
	NextDesc = "Custom";
	// End:0x81
	if(__NFUN_114__(DynamicLoadObject(DefaultBaseClass, Class'Core.Class'), none))
	{
		return "";
	}
	J0x81:

	// End:0x138 [Loop If]
	if(__NFUN_130__(__NFUN_123__(NextDefault, ""), __NFUN_150__(NumDefaultClasses, 50)))
	{
		// End:0xBE
		if(__NFUN_124__(MapListType, NextDefault))
		{
			SelectedStr = " selected";			
		}
		else
		{
			SelectedStr = "";
		}
		OptionStr = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(OptionStr, "<option value=\""), NextDefault), "\""), SelectedStr), ">"), NextDesc), "</option>");
		Level.GetNextIntDesc(DefaultBaseClass, __NFUN_165__(NumDefaultClasses), NextDefault, NextDesc);
		// [Loop Continue]
		goto J0x81;
	}
	return OptionStr;
	return;
}
