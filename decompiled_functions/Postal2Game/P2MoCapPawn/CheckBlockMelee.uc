Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.CheckBlockMelee'
function CheckBlockMelee()
{
	local @NULL HitLocation;

	// End:0xBD
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Controller, none), __NFUN_129__(Controller.bDeleteMe)), Controller.__NFUN_281__('BlockMelee')))
	{
		Rot = Vector(Rotation);
		Dir = __NFUN_216__(HitLocation, Location);
		Dir.Z = 0.0000000;
		Dir = __NFUN_226__(Dir);
		dot1 = __NFUN_219__(Rot, Dir);
		// End:0xBD
		if(__NFUN_177__(dot1, 0.0500000))
		{
			// End:0xBD
			if(__NFUN_119__(PersonController(Controller), none))
			{
				PersonController(Controller).DidBlockMelee(StateChange);
			}
		}
	}
	return;
}
