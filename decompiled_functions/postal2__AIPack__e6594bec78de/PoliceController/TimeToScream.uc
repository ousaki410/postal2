Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.TimeToScream'
function TimeToScream()
{
	local int ScreamType;

	// End:0xE9
	if(__NFUN_154__(int(ScreamState), 1))
	{
		PrintDialogue("Aaaaah! or maybe no screaming sometimes");
		// End:0xB5
		if(__NFUN_130__(__NFUN_154__(ScreamType, 1), __NFUN_119__(MyPawn.MyBodyFire, none)))
		{
			// End:0x8F
			if(__NFUN_176__(__NFUN_195__(), 0.5000000))
			{
				SayTime = Say(MyPawn.myDialog.lScreamingOnFire);				
			}
			else
			{
				SayTime = Say(MyPawn.myDialog.lScreaming);
			}			
		}
		else
		{
			SayTime = Say(MyPawn.myDialog.lScreaming);
		}
		ScreamState = 2;
		__NFUN_280__(SayTime, false);
	}
	return;
}
