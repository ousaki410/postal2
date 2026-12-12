Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineInteraction.Tick'
function Tick()
{
	local float DeltaTime;

	ScrollDelta = __NFUN_175__(ItemButtonScrollOffset, ItemButtonScrollCurOffset);
	ScrollAccel = __NFUN_171__(ItemButtonScrollSpringConstant, ScrollDelta);
	ScrollVel = __NFUN_171__(ScrollAccel, DeltaTime);
	ItemButtonScrollCurOffset = __NFUN_246__(__NFUN_174__(ItemButtonScrollCurOffset, __NFUN_171__(ScrollVel, DeltaTime)), ItemButtonScrollRange.Min, ItemButtonScrollRange.Max);
	GreetingDelay = __NFUN_245__(__NFUN_175__(GreetingDelay, DeltaTime), 0.0000000);
	// End:0xCB
	if(__NFUN_130__(bPlayGreeting, __NFUN_180__(GreetingDelay, float(0))))
	{
		bPlayGreeting = false;
		GetSoundActor().__NFUN_264__(VMT.GreetingSounds[__NFUN_167__(VMT.GreetingSounds.Length)]);
	}
	return;
}
