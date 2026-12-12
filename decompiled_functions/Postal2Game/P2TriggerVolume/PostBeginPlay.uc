Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2TriggerVolume.PostBeginPlay'
simulated function PostBeginPlay()
{
	// End:0x11
	if(__NFUN_129__(bInitiallyActive))
	{
		FindTriggerActor();
	}
	// End:0x39
	if(__NFUN_154__(int(TriggerType), int(4)))
	{
		bHidden = false;
		bProjTarget = true;
		SetDrawType(0);
	}
	bSavedInitialActive = bInitiallyActive;
	bSavedInitialCollision = bCollideActors;
	super.PostBeginPlay();
	return;
}
