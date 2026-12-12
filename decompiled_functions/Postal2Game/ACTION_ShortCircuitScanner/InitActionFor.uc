Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ACTION_ShortCircuitScanner.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	Scanner = C.__NFUN_278__(Class'Postal2Game.ShortCircuitScanner',,, C.Pawn.Location);
	// End:0xC5
	if(__NFUN_119__(Scanner, none))
	{
		Scanner.MinViolenceRank = MinimumViolenceRank;
		Scanner.CheckRadius = ThreatCheckRadius;
		Scanner.CheckAngle = ThreatCheckAngle;
		Scanner.Pawn = C.Pawn;
		Scanner.ScriptedController = C;
		Scanner.PendingController = C.PendingController;
	}
	return false;
	return;
}
