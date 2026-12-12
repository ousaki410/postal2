Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawRocketHints'
simulated function DrawRocketHints()
{
	local @NULL Canvas;

	MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(0.0500000, CanvasHeight), RocketHint1, 2, true, 2);
	// End:0xC8
	if(__NFUN_119__(P2Projectile(OurPlayer.ViewTarget), none))
	{
		// End:0x7B
		if(OurPlayer.RocketHasGas())
		{
			UseHint = RocketHint2;			
		}
		else
		{
			UseHint = RocketHint3;
		}
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(0.0800000, CanvasHeight), UseHint, 2, true, 2);
	}
	return;
}
