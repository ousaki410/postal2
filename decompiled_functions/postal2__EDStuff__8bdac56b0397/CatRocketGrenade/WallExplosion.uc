Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.CatRocketGrenade.WallExplosion'
function WallExplosion()
{
	local @NULL HitNormal;

	// End:0x3E
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		__NFUN_278__(Class'Postal2Game.BloodMachinegunSplatMaker', self,, Location, Rotator(HitNormal));
		__NFUN_278__(Class'FX.GrenadeExplosion', self,, Location, Rotator(HitNormal));
	}
	__NFUN_264__(BouncingSound,, 1.0000000,,, __NFUN_174__(0.9600000, __NFUN_171__(__NFUN_195__(), 0.0800000)));
	__NFUN_279__();
	return;
}
