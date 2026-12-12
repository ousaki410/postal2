Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.HurtThings'
function HurtThings()
{
	local @NULL HitPos;

	// End:0x86
	foreach __NFUN_321__(Class'Engine.Actor', HitActor, Rad, HitPos)
	{
		// End:0x85
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, self), __NFUN_119__(HitActor.Owner, self)), __NFUN_548__(HitPos, HitActor.Location)))
		{
			HitActor.TakeDamage(int(DamageAmount), self, HitActor.Location, HitMomentum, Class'BaseFX.KickingDamage');
		}		
	}	
	return;
}
