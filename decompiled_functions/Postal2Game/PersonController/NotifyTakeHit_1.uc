Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RestAfterFlashbangHit.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x4C
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(instigatedBy, none), __NFUN_119__(instigatedBy, Pawn)), __NFUN_119__(DamageType, Class'BaseFX.FlashBangDamage')), __NFUN_151__(Damage, 0)))
	{
		global.damageAttitudeTo(instigatedBy, float(Damage));
	}
	return;
}
