Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardController.IsPillarInWay'
function IsPillarInWay()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Player, none))
	{
		return true;
	}
	i = 0;
	J0x14:

	// End:0x9B [Loop If]
	if(__NFUN_150__(i, PillarCheckOffsets.Length))
	{
		EndTrace = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotator(__NFUN_216__(Player.Location, Pawn.Location)), PillarCheckOffsets[i]));
		// End:0x91
		if(__NFUN_129__(__NFUN_548__(EndTrace, Pawn.Location)))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14;
	}
	return false;
	return;
}
