Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchAttackerHighUp.CheckObservePawnLooks'
function CheckObservePawnLooks()
{
	local @NULL LookAtMe;

	// End:0xB8
	if(__NFUN_114__(LookAtMe, Attacker))
	{
		StartLoc = MyPawn.Location;
		__NFUN_184__(StartLoc.Z, MyPawn.EyeHeight);
		// End:0x8E
		if(__NFUN_548__(StartLoc, LookAtMe.Location))
		{
			CurrentFloat = 0.0000000;
			Focus = Attacker;
			LastAttackerPos = LookAtMe.Location;
			GotoStateSave('ShootAtAttackerDistance');			
		}
		else
		{
			// End:0xB8
			if(__NFUN_114__(Focus, Attacker))
			{
				FocalPoint = Focus.Location;
				Focus = none;
			}
		}
	}
	return;
}
