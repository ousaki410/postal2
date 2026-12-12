Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuReticle.ReticleGreenSliderChanged'
function ReticleGreenSliderChanged()
{
	local int iVal;

	iVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player ReticleGroup")));
	// End:0xD0
	if(__NFUN_130__(bUpdate, __NFUN_151__(iVal, 0)))
	{
		P2Player(GetPlayerOwner()).default.ReticleGreen = int(__NFUN_172__(__NFUN_171__(ReticleGreenSlider.GetValue(), 255.0000000), 15.0000000));
		P2Player(GetPlayerOwner()).ReticleGreen = int(__NFUN_172__(__NFUN_171__(ReticleGreenSlider.GetValue(), 255.0000000), 15.0000000));
		GetPlayerOwner().StaticSaveConfig();
	}
	UpdateReticleImage();
	return;
}
