Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Dude.Living.TossThisInventory'
function TossThisInventory()
{
	local @NULL TossVel;

	// End:0x48
	if(__NFUN_132__(__NFUN_129__(bNoDropItem), __NFUN_152__(Health, 0)))
	{
		bNoDropItem = true;
		// End:0x37
		if(__NFUN_151__(Health, 0))
		{
			__NFUN_113__('Living', 'ResetDropTimer');
		}
		return super(P2Pawn).TossThisInventory(TossVel, thisinv);
	}
	return false;
	return;
}
