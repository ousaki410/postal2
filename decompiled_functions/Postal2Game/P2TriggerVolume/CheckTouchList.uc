Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2TriggerVolume.CheckTouchList'
function CheckTouchList()
{
	local @NULL A;

	// End:0x1C
	foreach __NFUN_307__(Class'Engine.Actor', A)
	{
		Touch(A);		
	}	
	return;
}
