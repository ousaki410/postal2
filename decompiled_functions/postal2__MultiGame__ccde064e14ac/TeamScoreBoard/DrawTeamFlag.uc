Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamScoreBoard.DrawTeamFlag'
function DrawTeamFlag()
{
	local @NULL Canvas;

	TI = MpTeamInfo(PlayerController(Owner).GameReplicationInfo.Teams[Team]);
	Canvas.Style = 5;
	Canvas.DrawColor = WhiteColor;
	Canvas.DrawColor.A = DrawAlpha;
	Scale = __NFUN_172__(H, float(TI.TeamTextureNoMips.VSize));
	LogoW = __NFUN_171__(Scale, float(TI.TeamTextureNoMips.USize));
	Canvas.SetPos(__NFUN_175__(X, __NFUN_172__(LogoW, float(2))), __NFUN_175__(Y, H));
	Canvas.DrawIcon(TI.TeamTextureNoMips, Scale);
	return;
}
