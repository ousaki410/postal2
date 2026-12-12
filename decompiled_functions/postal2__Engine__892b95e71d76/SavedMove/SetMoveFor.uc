Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.SavedMove.SetMoveFor'
final function SetMoveFor()
{
	local @NULL P;

	// End:0x29
	if(__NFUN_177__(__NFUN_225__(NewAccel), float(3072)))
	{
		NewAccel = __NFUN_213__(float(3072), __NFUN_226__(NewAccel));
	}
	// End:0x67
	if(__NFUN_177__(Delta, float(0)))
	{
		Acceleration = __NFUN_214__(__NFUN_215__(__NFUN_213__(DeltaTime, NewAccel), __NFUN_213__(Delta, Acceleration)), __NFUN_174__(Delta, DeltaTime));		
	}
	else
	{
		Acceleration = NewAccel;
	}
	__NFUN_184__(Delta, DeltaTime);
	// End:0x99
	if(__NFUN_154__(int(DoubleClickMove), int(0)))
	{
		DoubleClickMove = InDoubleClick;
	}
	bRun = __NFUN_151__(int(P.bRun), 0);
	bDuck = __NFUN_151__(int(P.bDuck), 0);
	bPressedJump = __NFUN_132__(P.bPressedJump, bPressedJump);
	TimeStamp = Level.TimeSeconds;
	return;
}
