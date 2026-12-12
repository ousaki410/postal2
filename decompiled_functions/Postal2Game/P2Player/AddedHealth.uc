Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.AddedHealth'
function AddedHealth()
{
	local float HealthAdded;

	SetHeartBeatBasedOnHealth();
	// End:0x3A
	if(__NFUN_154__(Tainted, 1))
	{
		MyPawn.Say(MyPawn.myDialog.lPissOnSelf);		
	}
	else
	{
		// End:0xA0
		if(__NFUN_129__(bIsAddictive))
		{
			// End:0x77
			if(bIsFood)
			{
				MyPawn.Say(MyPawn.myDialog.lGotHealthFood);				
			}
			else
			{
				MyPawn.Say(MyPawn.myDialog.lGotHealth);
			}			
		}
		else
		{
			InitCrackAddiction();
		}
	}
	return;
}
