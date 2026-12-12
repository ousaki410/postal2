Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.Destroyed'
function Destroyed()
{
	__NFUN_166__(P2GameInfo(Level.Game).PawnsActive);
	// End:0xB7
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(Pawn), none), __NFUN_129__(FPSPawn(Pawn).bPersistent)), FPSPawn(Pawn).bUsePawnSlider))
	{
		// End:0x99
		if(__NFUN_129__(FPSPawn(Pawn).bSliderStasis))
		{
			__NFUN_166__(P2GameInfo(Level.Game).SliderPawnsActive);
		}
		__NFUN_166__(P2GameInfo(Level.Game).SliderPawnsTotal);
	}
	__NFUN_113__('Destroying');
	super(ScriptedController).Destroyed();
	return;
}
