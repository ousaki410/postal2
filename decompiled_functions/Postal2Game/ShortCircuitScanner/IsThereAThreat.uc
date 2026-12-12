Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ShortCircuitScanner.IsThereAThreat'
function IsThereAThreat()
{
	local bool ReturnValue;

	// End:0x6C
	foreach __NFUN_321__(Class'Engine.Actor', A, CheckRadius, Pawn.Location)
	{
		// End:0x6B
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(A), none), IsInFieldOfVision(A)), IsPawnAThreat(Pawn(A))))
		{
			ThreatPawn = Pawn(A);			
			return true;
		}		
	}	
	return false;
	return;
}
