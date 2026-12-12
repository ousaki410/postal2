Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MarcherController.ProtestToTarget.Trigger'
function Trigger()
{
	local @NULL Other;

	MyPawn.bIgnoresSenses = false;
	MyPawn.bIgnoresHearing = false;
	// End:0x7F
	if(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_129__(Attacker.bPlayer)))
	{
		keepp = GetRandomPlayer();
		SetAttacker(keepp.MyPawn);
		InterestPawn = Attacker;
		ProtestingDisrupted(Attacker, InterestPawn, true);
	}
	return;
}
