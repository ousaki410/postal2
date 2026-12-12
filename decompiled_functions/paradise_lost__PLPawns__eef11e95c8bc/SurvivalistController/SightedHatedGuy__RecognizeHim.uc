Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SurvivalistController.SightedHatedGuy.RecognizeHim'
function RecognizeHim()
{
	local bool ReturnValue;

	// End:0x2F
	if(ConcernedAboutWeapon(P2Weapon(Attacker.Weapon)))
	{
		MakeMoreAlert();
		SayTime = 0.0000000;
		return true;
	}
	Dist = __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location));
	// End:0x10C
	if(__NFUN_154__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
	{
		SayTime = 0.0000000;
		// End:0xC7
		if(MyPawn.bPlayerHater)
		{
			PrintDialogue("I hate you!");
			Say(MyPawn.myDialog.lLynchMob);			
		}
		else
		{
			PrintDialogue("Hey, it's the player enemy!");
			Say(MyPawn.myDialog.lSeesEnemy);
		}
		return true;		
	}
	else
	{
		// End:0x1DD
		if(__NFUN_132__(__NFUN_177__(__NFUN_195__(), __NFUN_172__(__NFUN_171__(float(2), Dist), P2Pawn(Attacker).ReportLooksRadius)), MyPawn.bRiotMode))
		{
			// End:0x192
			if(MyPawn.bPlayerHater)
			{
				PrintDialogue("I hate you!");
				SayTime = Say(MyPawn.myDialog.lLynchMob);				
			}
			else
			{
				PrintDialogue("Hey, it's the player enemy!");
				SayTime = Say(MyPawn.myDialog.lSeesEnemy);
			}
			return true;			
		}
		else
		{
			return false;
		}
	}
	return;
}
