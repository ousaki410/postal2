Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.Possess'
function Possess()
{
	local @NULL aPawn;

	super(ScriptedController).Possess(aPawn);
	// End:0x8B
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(aPawn), none), __NFUN_129__(FPSPawn(aPawn).bPersistent)), FPSPawn(aPawn).bUsePawnSlider))
	{
		__NFUN_165__(P2GameInfo(Level.Game).SliderPawnsActive);
		__NFUN_165__(P2GameInfo(Level.Game).SliderPawnsTotal);
	}
	// End:0x120
	if(__NFUN_154__(P2GameInfo(Level.Game).LogStasis, 1))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " i was pawn number "), string(P2GameInfo(Level.Game).PawnsActive)), " and slider number "), string(P2GameInfo(Level.Game).SliderPawnsActive)));
	}
	return;
}
