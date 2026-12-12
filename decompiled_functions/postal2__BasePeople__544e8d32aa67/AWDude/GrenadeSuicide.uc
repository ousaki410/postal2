Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWDude.GrenadeSuicide'
function GrenadeSuicide()
{
	local @NULL Killer;

	checkcoords = GetBoneCoords('MALE01 neck');
	exploc = checkcoords.Origin;
	__NFUN_224__(exploc, __NFUN_212__(checkcoords.YAxis, float(10)));
	Notify_RemoveGrenadeHead();
	Exp = __NFUN_278__(Class'FX.GrenadeHeadExplosion', self,, exploc);
	Exp.ShakeCamera(300.0000000);
	// End:0x91
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		ExplodeHead(exploc, vect(0.0000000, 0.0000000, 0.0000000));
	}
	Health = 0;
	Died(Killer, Class'Engine.Suicided', Location);
	return;
}
