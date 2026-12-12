Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamIntro.DrawGrudgeMatch'
function DrawGrudgeMatch()
{
	local @NULL Canvas;

	Canvas.Style = 5;
	Canvas.DrawColor = WhiteColor;
	W = __NFUN_171__(GrudgeMatchPW, Canvas.ClipX);
	Scale = __NFUN_172__(W, float(GrudgeMatchTexture.USize));
	H = __NFUN_171__(float(GrudgeMatchTexture.VSize), Scale);
	Canvas.SetPos(__NFUN_172__(__NFUN_175__(Canvas.ClipX, W), float(2)), Y);
	Canvas.DrawIcon(GrudgeMatchTexture, Scale);
	return __NFUN_171__(H, 1.1000000);
	return;
}
