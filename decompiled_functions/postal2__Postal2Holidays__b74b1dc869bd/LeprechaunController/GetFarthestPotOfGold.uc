Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunController.GetFarthestPotOfGold'
function GetFarthestPotOfGold()
{
	local @NULL ReturnValue;

	PathNodeDistance = 0.0000000;
	// End:0x77
	foreach __NFUN_304__(Class'Postal2Holidays.PotOfGoldNode', PathNode)
	{
		// End:0x76
		if(__NFUN_177__(__NFUN_225__(__NFUN_216__(PathNode.Location, Pawn.Location)), PathNodeDistance))
		{
			PotOfGoldNode = PathNode;
			PathNodeDistance = __NFUN_225__(__NFUN_216__(PathNode.Location, Pawn.Location));
		}		
	}	
	return PotOfGoldNode;
	return;
}
