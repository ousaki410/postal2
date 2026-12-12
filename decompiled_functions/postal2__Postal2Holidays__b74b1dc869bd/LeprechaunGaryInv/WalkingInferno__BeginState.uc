Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGaryInv.WalkingInferno.BeginState'
function BeginState()
{
	// End:0x29
	if(__NFUN_119__(P2Pawn(Owner), none))
	{
		P2Pawn(Owner).TakesOnFireDamage = 0.0000000;
	}
	__NFUN_280__(InfernoExplosionInterval, true);
	return;
}
