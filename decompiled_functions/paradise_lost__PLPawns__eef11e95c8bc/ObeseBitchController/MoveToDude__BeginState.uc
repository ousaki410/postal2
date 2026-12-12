Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.MoveToDude.BeginState'
function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = none;
	PathNotFoundCnt = 0;
	Pawn.AmbientSound = RunSound;
	Pawn.SoundVolume = byte(RunSoundVolume);
	Pawn.SoundRadius = RunSoundRadius;
	// End:0xC6
	if(IsPostalDudeValid())
	{
		Pawn.AirSpeed = Pawn.default.AirSpeed;
		Pawn.GroundSpeed = ObeseBitch.RunSpeed;
		LoopAnimInfo(runanim, AnimBlendTime);		
	}
	else
	{
		Pawn.AirSpeed = Pawn.default.AirSpeed;
		Pawn.GroundSpeed = ObeseBitch.WalkSpeed;
		LoopAnimInfo(WalkAnim, AnimBlendTime);
	}
	__NFUN_280__(ThinkInterval, true);
	return;
}
