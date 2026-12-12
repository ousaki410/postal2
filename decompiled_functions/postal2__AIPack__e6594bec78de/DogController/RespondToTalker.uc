Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.RespondToTalker'
function RespondToTalker()
{
	local @NULL Talker;

	switch(TalkType)
	{
		// End:0x27
		case 0:
			BarkOrStare(FPSPawn(Talker));
			StateChange = 1;
			// End:0x4A
			break;
		// End:0x47
		case 1:
			BarkOrStare(FPSPawn(Talker));
			StateChange = 1;
			// End:0x4A
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
