Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLGameState.SetDynamicVariable'
function SetDynamicVariable()
{
	local name VarName;

	// End:0xA1
	if(__NFUN_130__(__NFUN_154__(int(VarType), int(0)), __NFUN_180__(Number, float(1))))
	{
		// End:0x8A
		if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_254__(VarName, 'WhizzedOn_BackyardSnowman'), __NFUN_254__(VarName, 'WhizzedOn_BookRepoSnowman')), __NFUN_254__(VarName, 'WhizzedOn_HumanSnowtipede')), __NFUN_254__(VarName, 'WhizzedOn_GhettoSnowman')), __NFUN_254__(VarName, 'WhizzedOn_PoliceGarageSnowman')), __NFUN_254__(VarName, 'WhizzedOn_HouseSnowman')))
		{
			__NFUN_165__(SnowmenPeedOn);
		}
		// End:0xA1
		if(__NFUN_254__(VarName, 'ApocalypseConquerorEnding'))
		{
			bSpecialEnding = true;
		}
	}
	super(GameState).SetDynamicVariable(VarName, VarType, Operator, Number, Text, bCurrentDayOnly);
	return;
}
