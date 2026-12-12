Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.EnemyHealthBarInteraction.GetXDrawPosition'
simulated function GetXDrawPosition()
{
	local float ratio;

	return __NFUN_175__(__NFUN_174__(__NFUN_172__(PlayerCanvas.ClipX, float(2)), __NFUN_171__(__NFUN_172__(PlayerCanvas.ClipX, float(2)), ratio)), __NFUN_171__(__NFUN_171__(float(__NFUN_145__(TextureSize, 2)), GetScale()), TextureScale));
	return;
}
