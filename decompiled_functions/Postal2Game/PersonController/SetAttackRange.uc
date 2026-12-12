Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SetAttackRange'
function SetAttackRange()
{
	local float nMin;

	// End:0x19
	if(__NFUN_176__(nMin, float(70)))
	{
		nMin = 70.0000000;
	}
	MyPawn.AttackRange.Min = nMin;
	// End:0x71
	if(__NFUN_177__(nMax, float(0)))
	{
		// End:0x58
		if(__NFUN_176__(nMax, float(70)))
		{
			nMax = 70.0000000;
		}
		MyPawn.AttackRange.Max = nMax;
	}
	return;
}
