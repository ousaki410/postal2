Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetupDialog'
function SetupDialog()
{
	SetDialogClass();
	// End:0xA6
	if(bStartupRandomization)
	{
		// End:0x35
		if(bIsFemale)
		{
			RandomizeAttribute(VoicePitch, 0.2000000, 1.1000000, 0.8500000);			
		}
		else
		{
			// End:0x5B
			if(bIsGay)
			{
				RandomizeAttribute(VoicePitch, 0.2000000, 1.1000000, 1.0300000);				
			}
			else
			{
				// End:0x8C
				if(__NFUN_132__(bIsFat, bIsBlack))
				{
					RandomizeAttribute(VoicePitch, 0.2000000, 0.9000000, 0.8000000);					
				}
				else
				{
					RandomizeAttribute(VoicePitch, 0.2000000, 1.0300000, 0.9000000);
				}
			}
		}
	}
	// End:0x117
	if(__NFUN_119__(P2GameInfo(Level.Game), none))
	{
		myDialog = P2GameInfo(Level.Game).GetDialogObj(string(DialogClass));
		// End:0x117
		if(__NFUN_114__(myDialog, none))
		{
			__NFUN_232__(__NFUN_112__("Couldn't load dialog: ", string(DialogClass)));
		}
	}
	return;
}
