Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BucketWeapon.CanMilkCow'
function CanMilkCow()
{
	local @NULL CheckCow;

	// End:0x12F
	if(__NFUN_176__(__NFUN_225__(__NFUN_216__(Instigator.Location, CheckCow.Location)), 224.0000000))
	{
		Dir = __NFUN_216__(Instigator.Location, CheckCow.Location);
		Dir.Z = 0.0000000;
		Dir = __NFUN_226__(Dir);
		DotProduct = __NFUN_219__(Vector(CheckCow.Rotation), Dir);
		// End:0x12F
		if(__NFUN_178__(DotProduct, -0.5000000))
		{
			// End:0x125
			if(__NFUN_178__(CheckCow.CowMilk, float(0)))
			{
				HintStatus = 2;
				UpdateHudHints();
				// End:0x122
				if(__NFUN_129__(bCowEmpty))
				{
					P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CowMilking_Empty);
					bCowEmpty = true;
				}				
			}
			else
			{
				bCowEmpty = true;
				return true;
			}
		}
	}
	return false;
	return;
}
