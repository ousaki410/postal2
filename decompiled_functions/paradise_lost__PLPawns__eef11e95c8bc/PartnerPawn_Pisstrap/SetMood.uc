Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerPawn_Pisstrap.SetMood'
function SetMood()
{
	local byte moodNew;

	super(PersonPawn).SetMood(moodNew, Amount);
	switch(moodNew)
	{
		// End:0x1C
		case 0:
		// End:0x21
		case 1:
		// End:0x26
		case 3:
		// End:0x2B
		case 6:
		// End:0x3E
		case 7:
			SetEyes(EyesNormal);
			// End:0x6C
			break;
		// End:0x43
		case 2:
		// End:0x56
		case 4:
			SetEyes(EyesAngry);
			// End:0x6C
			break;
		// End:0x69
		case 5:
			SetEyes(eyeslove);
			// End:0x6C
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
