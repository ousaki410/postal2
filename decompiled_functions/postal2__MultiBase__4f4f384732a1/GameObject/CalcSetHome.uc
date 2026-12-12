Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GameObject.CalcSetHome'
protected function CalcSetHome()
{
	local @NULL C;

	C = Level.ControllerList;
	J0x14:

	// End:0x5E [Loop If]
	if(__NFUN_119__(C, none))
	{
		// End:0x47
		if(__NFUN_114__(C.MoveTarget, self))
		{
			C.MoveTimer = -1.0000000;
		}
		C = C.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	LogReturned();
	FirstTouch = none;
	J0x6B:

	// End:0x82 [Loop If]
	if(__NFUN_155__(Assists.Length, 0))
	{
		Assists.Remove(0, 1);
		// [Loop Continue]
		goto J0x6B;
	}
	return;
}
