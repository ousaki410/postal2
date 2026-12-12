Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpHUD.HUDSetup'
simulated function HUDSetup()
{
	local @NULL Canvas;

	super(P2HUD).HUDSetup(Canvas);
	// End:0x20
	if(__NFUN_114__(OurPlayer, none))
	{
		PawnOwnerPRI = none;		
	}
	else
	{
		// End:0x58
		if(__NFUN_130__(__NFUN_119__(PawnOwner, none), __NFUN_119__(PawnOwner.Controller, none)))
		{
			PawnOwnerPRI = PawnOwner.PlayerReplicationInfo;			
		}
		else
		{
			PawnOwnerPRI = OurPlayer.PlayerReplicationInfo;
		}
	}
	CurrentDeltaTime = __NFUN_175__(Level.TimeSeconds, LastTime);
	LastTime = Level.TimeSeconds;
	return;
}
