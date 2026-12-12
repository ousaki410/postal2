Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWDogController.CheckCatchProjectile'
function CheckCatchProjectile()
{
	local @NULL catchme;

	// End:0xB9
	if(__NFUN_119__(catchme, none))
	{
		usepos = __NFUN_216__(catchme.Location, MyPawn.Location);
		usepos.Z = 0.0000000;
		usepos = __NFUN_215__(__NFUN_213__(float(200), __NFUN_226__(usepos)), MyPawn.Location);
		SetEndPoint(usepos, 70.0000000);
		// End:0x85
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		SetNextState('DropProjectile');
		GotoStateSave('CatchProjectile');
		CaughtProjectilePickupClass = MakeMe;
		SetupCatchProjectile(catchme);
		StateChange = 1;
	}
	return;
}
