Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.WipeHouseCashierController.GetPriceHikeCount'
function GetPriceHikeCount()
{
	local int ReturnValue;

	// End:0x3B
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		usegs = P2GameInfoSingle(Level.Game).TheGameState;
	}
	// End:0xAF
	if(__NFUN_119__(usegs, none))
	{
		i = 0;
		J0x4D:

		// End:0xAF [Loop If]
		if(__NFUN_150__(i, usegs.GameStateVariables.Length))
		{
			// End:0xA5
			if(__NFUN_254__(usegs.GameStateVariables[i].VarName, 'WipeHouse_Pricehikes'))
			{
				return int(usegs.GameStateVariables[i].Value);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x4D;
		}
	}
	return -1;
	return;
}
