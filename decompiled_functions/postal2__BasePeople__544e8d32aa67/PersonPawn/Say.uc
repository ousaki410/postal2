Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.Say'
function Say()
{
	local @NULL Line;

	Duration = super(P2Pawn).Say(Line, false, bIndexValid, SpecIndex);
	// End:0x8E
	if(__NFUN_130__(__NFUN_119__(myHead, none), __NFUN_177__(Duration, float(0))))
	{
		// End:0x75
		if(__NFUN_132__(__NFUN_154__(int(mood), int(2)), __NFUN_154__(int(mood), int(4))))
		{
			Head(myHead).yell(Duration);			
		}
		else
		{
			Head(myHead).Talk(Duration);
		}
	}
	return Duration;
	return;
}
