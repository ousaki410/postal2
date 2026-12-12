Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CheckToPuke'
function CheckToPuke()
{
	local float Modifier;

	// End:0xEC
	if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_176__(MyPawn.Stomach, 1.0000000), __NFUN_179__(__NFUN_195__(), __NFUN_171__(MyPawn.Stomach, Modifier))), __NFUN_154__(MyPawn.PukeCount, 0)), bForce))
	{
		DangerPos = MyPawn.Location;
		GenSafeRangeMin();
		SetNextState('FleeFromDanger');
		__NFUN_113__('DoPuking');
		StateChange = 1;
		// End:0xE2
		if(bRKellyTest)
		{
			// End:0xE1
			foreach __NFUN_313__(Class'Engine.PlayerController', Pisser)
			{
				// End:0xE0
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					Pisser.GetEntryLevel().EvaluateAchievement(Pisser, 'PissInFace');
				}				
			}			
		}
		bRKellyTest = false;
		return;
	}
	bRKellyTest = false;
	return;
}
