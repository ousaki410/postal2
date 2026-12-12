Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GameObject.Held.BeginState'
function BeginState()
{
	bHeld = true;
	bCollideWorld = false;
	__NFUN_262__(false, false, false);
	__NFUN_267__(Holder.Location);
	Holder.HoldGameObject(self, GameObjBone);
	return;
}
