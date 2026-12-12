Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawPlayerDeath'
simulated function DrawPlayerDeath()
{
	local @NULL Canvas;

	// End:0x16
	if(__NFUN_119__(PawnOwner, none))
	{
		bDisplayOtherStuff = true;		
	}
	else
	{
		// End:0x49
		if(__NFUN_130__(OurPlayer.IsDead(), __NFUN_129__(OurPlayer.bFrozen)))
		{
			DrawDeadMessage(Canvas);
		}
	}
	return bDisplayOtherStuff;
	return;
}
