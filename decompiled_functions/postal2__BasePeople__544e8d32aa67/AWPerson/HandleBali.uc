Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.HandleBali'
function HandleBali()
{
	local @NULL instigatedBy;

	// End:0x71
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(DecideSeverBone(HitLocation, Class'BaseFX.MacheteDamage'), -1), __NFUN_179__(float(Damage), __NFUN_175__(float(Health), 30.0000000))), __NFUN_129__(bHadThroatSlit)), Class'Postal2Game.P2Player'.static.BloodMode()))
	{
		SlitThroat(instigatedBy, HitLocation, Momentum);
		return true;		
	}
	else
	{
		return false;
	}
	return false;
	return;
}
