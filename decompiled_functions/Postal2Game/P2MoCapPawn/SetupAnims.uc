Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetupAnims'
simulated function SetupAnims()
{
	LinkAnims();
	TurnLeftAnim = 's_turn1';
	TurnRightAnim = 's_turn1';
	MovementAnims[0] = 's_walk1';
	// End:0x46
	if(__NFUN_129__(AllowBackpeddle()))
	{
		MovementAnims[1] = MovementAnims[0];		
	}
	else
	{
		MovementAnims[1] = 's_walkback';
	}
	MovementAnims[2] = 's_strafel';
	MovementAnims[3] = 's_strafer';
	// End:0x8B
	if(__NFUN_155__(AnimGroupUsed, -1))
	{
		AnimGroupUsed = __NFUN_167__(2);		
	}
	else
	{
		AnimGroupUsed = 0;
	}
	// End:0xBC
	if(bIsFat)
	{
		// End:0xBC
		if(__NFUN_181__(default.Fitness, Fitness))
		{
			Fitness = __NFUN_171__(0.5000000, Fitness);
		}
	}
	return;
}
