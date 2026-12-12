Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.SmokedCrackPipe'
function SmokedCrackPipe()
{
	local bool bWasCatnip;

	// End:0x13
	if(bWasCatnip)
	{
		__NFUN_165__(CatnipSmoked);		
	}
	else
	{
		__NFUN_165__(CrackSmoked);
	}
	// End:0xA0
	if(__NFUN_130__(__NFUN_153__(CrackSmoked, 10), __NFUN_153__(CatnipSmoked, 10)))
	{
		// End:0xA0
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			P2GameInfoSingle(Level.Game).GetPlayer().GetEntryLevel().EvaluateAchievement(P2GameInfoSingle(Level.Game).GetPlayer(), 'FearAndLoathing');
		}
	}
	return;
}
