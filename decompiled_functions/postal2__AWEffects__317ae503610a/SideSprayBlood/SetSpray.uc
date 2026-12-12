Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:419 Names Offset:64 Exports Count:241 Exports Offset:71915 Imports Count:134 Imports Offset:70757
GUID:9D588C1345378DD43ECD38BEEB3320DA
Generations Count:1
Performing command: 'obj decompile AWEffects.SideSprayBlood.SetSpray'
function SetSpray()
{
	local @NULL Dir;

	umax = __NFUN_213__(float(__NFUN_146__(400, __NFUN_167__(80))), Dir);
	umin = __NFUN_213__(float(400), Dir);
	Emitters[0].StartVelocityRange.X.Max = umax.X;
	Emitters[0].StartVelocityRange.Y.Max = umax.Y;
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Max, umax.Z);
	Emitters[0].StartVelocityRange.X.Min = umin.X;
	Emitters[0].StartVelocityRange.Y.Min = umin.Y;
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Min, umin.Z);
	SuperSpriteEmitter(Emitters[0]).LineStart = __NFUN_216__(Location, __NFUN_213__(float(50), Dir));
	SuperSpriteEmitter(Emitters[0]).LineEnd = __NFUN_215__(Location, __NFUN_213__(float(50), Dir));
	return;
}
