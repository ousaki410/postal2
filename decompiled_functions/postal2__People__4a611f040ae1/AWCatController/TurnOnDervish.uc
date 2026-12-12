Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.TurnOnDervish'
function TurnOnDervish()
{
	local bool bDontSetState;

	// End:0xA6
	if(__NFUN_129__(bDervish))
	{
		bDervish = true;
		usetime = __NFUN_171__(0.5000000, CatPawn(MyPawn).DervishTimeMax);
		DervishTime = __NFUN_174__(__NFUN_171__(usetime, __NFUN_195__()), usetime);
		DervishStartTime = Level.TimeSeconds;
		CatPawn(MyPawn).TurnOnDervish();
		CatPawn(MyPawn).PlayDervish();
		SecondaryEndRadius = DervishEndRadius;
		// End:0xA6
		if(__NFUN_129__(bDontSetState))
		{
			GotoStateSave('DervishThink');
		}
	}
	return;
}
