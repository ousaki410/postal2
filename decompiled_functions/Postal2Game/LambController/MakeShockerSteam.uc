Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.MakeShockerSteam'
function MakeShockerSteam()
{
	local @NULL HitLocation;

	// End:0x8F
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(MySteam, none), __NFUN_254__(MySteam.__NFUN_284__(), 'FinishingUp')), MySteam.bDeleteMe))
	{
		MySteam = __NFUN_278__(Class'Postal2Game.ShockerSteamEmitter', Pawn,, Pawn.Location);
		// End:0x76
		if(bPreserveOffset)
		{
			MySteam.__NFUN_298__(Pawn);			
		}
		else
		{
			Pawn.AttachToBone(MySteam, PelvisBone);
		}
	}
	MySteam.Refresh();
	// End:0xCB
	if(bPreserveOffset)
	{
		MySteam.SetRelativeLocation(__NFUN_216__(HitLocation, Pawn.Location));
	}
	return;
}
