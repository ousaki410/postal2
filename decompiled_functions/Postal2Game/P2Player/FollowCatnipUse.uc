Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.FollowCatnipUse'
function FollowCatnipUse()
{
	local float TimePassed;

	// End:0x0F
	if(__NFUN_180__(CatnipUseTime, float(0)))
	{
		return;
	}
	__NFUN_185__(CatnipUseTime, TimePassed);
	// End:0x42
	if(__NFUN_178__(CatnipUseTime, float(5)))
	{
		P2HUD(myHUD).StopCatnipEffects(CatnipUseTime);
	}
	// End:0x7C
	if(__NFUN_178__(CatnipUseTime, float(0)))
	{
		CatnipUseTime = 0.0000000;
		P2GameInfoSingle(Level.Game).SetGameSpeedNoSave(1.0000000);
	}
	return;
}
