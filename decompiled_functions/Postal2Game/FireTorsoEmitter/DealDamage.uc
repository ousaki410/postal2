Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.FireTorsoEmitter.DealDamage'
function DealDamage()
{
	local float DeltaTime;

	usedamage = __NFUN_171__(Damage, DeltaTime);
	// End:0x2A
	if(__NFUN_178__(usedamage, float(1)))
	{
		usedamage = 1.0000000;
	}
	HurtRadiusEX(usedamage, CollisionRadius, MyDamageType, 0.0000000, Location, true);
	return;
}
