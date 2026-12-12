Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DashAttackPrep.EndState'
function EndState()
{
	local @NULL PostalDudeLocation;

	PostalDudeLocation = PostalDude.Location;
	PostalDudeLocation.Z = Pawn.Location.Z;
	DashDir = __NFUN_226__(__NFUN_216__(PostalDudeLocation, Pawn.Location));
	// End:0x96
	if(bUseSuperAttacks)
	{
		DashSpeed = DashAttacks[1].speed;
		DashDest = __NFUN_215__(Pawn.Location, __NFUN_212__(DashDir, DashAttacks[1].Range));		
	}
	else
	{
		DashSpeed = DashAttacks[0].speed;
		DashDest = __NFUN_215__(Pawn.Location, __NFUN_212__(DashDir, DashAttacks[0].Range));
	}
	return;
}
