Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.StartAttachDervish'
function StartAttachDervish()
{
	Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
	Velocity = vect(0.0000000, 0.0000000, 0.0000000);
	__NFUN_3970__(0);
	bCollideWorld = false;
	StopDust();
	// End:0x55
	if(__NFUN_129__(bDeleteMe))
	{
		StartBloodMist();
		AmbientSound = DervishAttackSound;
	}
	return;
}
