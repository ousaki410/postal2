Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.RestartPlayer'
function RestartPlayer()
{
	local @NULL aPlayer;

	// End:0x41
	if(__NFUN_130__(__NFUN_130__(bRestartLevel, __NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer))), __NFUN_155__(int(Level.NetMode), int(NM_ListenServer))))
	{
		return;
	}
	// End:0x7F
	if(__NFUN_132__(__NFUN_114__(aPlayer.PlayerReplicationInfo, none), __NFUN_114__(aPlayer.PlayerReplicationInfo.Team, none)))
	{
		TeamNum = 255;		
	}
	else
	{
		TeamNum = aPlayer.PlayerReplicationInfo.Team.TeamIndex;
	}
	StartSpot = FindPlayerStart(aPlayer, byte(TeamNum));
	// End:0xE8
	if(__NFUN_114__(StartSpot, none))
	{
		__NFUN_231__(" Player start not found!!!");
		return;
	}
	// End:0x133
	if(__NFUN_130__(__NFUN_119__(aPlayer.PreviousPawnClass, none), __NFUN_119__(aPlayer.PawnClass, aPlayer.PreviousPawnClass)))
	{
		BaseMutator.PlayerChangedClass(aPlayer);
	}
	// End:0x185
	if(__NFUN_119__(aPlayer.PawnClass, none))
	{
		aPlayer.Pawn = __NFUN_278__(aPlayer.PawnClass,,, StartSpot.Location, StartSpot.Rotation);
	}
	// End:0x1DF
	if(__NFUN_114__(aPlayer.Pawn, none))
	{
		DefaultPlayerClass = GetDefaultPlayerClass(aPlayer);
		aPlayer.Pawn = __NFUN_278__(DefaultPlayerClass,,, StartSpot.Location, StartSpot.Rotation);
	}
	// End:0x24A
	if(__NFUN_114__(aPlayer.Pawn, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Couldn't spawn player of type ", string(aPlayer.PawnClass)), " at "), string(StartSpot)));
		aPlayer.__NFUN_113__('Dead');
		return;
	}
	aPlayer.Pawn.LastStartSpot = PlayerStart(StartSpot);
	aPlayer.Pawn.LastStartTime = Level.TimeSeconds;
	aPlayer.PreviousPawnClass = aPlayer.Pawn.Class;
	aPlayer.Possess(aPlayer.Pawn);
	aPlayer.PawnClass = aPlayer.Pawn.Class;
	aPlayer.Pawn.PlayTeleportEffect(true, true);
	aPlayer.ClientSetRotation(aPlayer.Pawn.Rotation);
	AddDefaultInventory(aPlayer.Pawn);
	// End:0x3AB
	if(__NFUN_255__(StartSpot.Event, 'None'))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("PlayerStart ", string(StartSpot)), " is triggering event "), string(StartSpot.Event)));
	}
	TriggerEvent(StartSpot.Event, StartSpot, aPlayer.Pawn);
	return;
}
