Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuMain.RemoveSocialIcons'
function RemoveSocialIcons()
{
	// End:0x1A
	if(__NFUN_119__(FacebookIcon, none))
	{
		FacebookIcon.Close();
	}
	// End:0x34
	if(__NFUN_119__(TwitterIcon, none))
	{
		TwitterIcon.Close();
	}
	// End:0x4E
	if(__NFUN_119__(WebsiteIcon, none))
	{
		WebsiteIcon.Close();
	}
	// End:0x68
	if(__NFUN_119__(ParadiseLostIcon, none))
	{
		ParadiseLostIcon.Close();
	}
	// End:0x82
	if(__NFUN_119__(Postal4Icon, none))
	{
		Postal4Icon.Close();
	}
	return;
}
