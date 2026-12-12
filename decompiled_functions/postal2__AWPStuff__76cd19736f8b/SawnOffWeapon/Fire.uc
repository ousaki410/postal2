Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.SawnOffWeapon.Fire'
simulated function Fire()
{
	local float Value;

	// End:0x19
	if(__NFUN_129__(HasAmmo()))
	{
		ClientForceFinish();
		ServerForceFinish();
		return;
	}
	super(P2Weapon).Fire(Value);
	// End:0x7B
	if(__NFUN_132__(__NFUN_129__(P2GameInfoSingle(Level.Game).VerifySeqTime()), __NFUN_129__(Pawn(Owner).Controller.bIsPlayer)))
	{
		// End:0x7B
		if(HasAmmo())
		{
			bForceReload = true;
		}
	}
	return;
}
