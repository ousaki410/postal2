Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Fluid.Destroyed'
simulated function Destroyed()
{
	ToggleFlow(0.0000000, false);
	// End:0x42
	if(__NFUN_119__(Next, none))
	{
		// End:0x3B
		if(__NFUN_114__(Next.Prev, self))
		{
			Next.Prev = none;
		}
		Next = none;
	}
	// End:0x78
	if(__NFUN_119__(Prev, none))
	{
		// End:0x71
		if(__NFUN_114__(Prev.Next, self))
		{
			Prev.Next = none;
		}
		Prev = none;
	}
	MyOwner = none;
	super(Actor).Destroyed();
	return;
}
