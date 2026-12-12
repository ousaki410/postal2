Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.SeeMonster'
function SeeMonster()
{
	local @NULL Seen;

	// End:0x76
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(Seen), none), __NFUN_119__(LambController(Seen.Controller), none)), __NFUN_114__(HandsWeapon(Seen.Weapon), none)))
	{
		__NFUN_231__(__NFUN_112__(string(self), ": Someone's eyeing our boss!"));
		SetAttackTarget(Seen);
	}
	return;
}
