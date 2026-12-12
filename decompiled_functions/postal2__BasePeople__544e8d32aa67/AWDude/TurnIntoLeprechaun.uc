Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWDude.TurnIntoLeprechaun'
function TurnIntoLeprechaun()
{
	local @NULL Bolton;

	VoicePitch = LeprechaunVoicePitch;
	__NFUN_182__(BaseEyeHeight, LeprechaunDrawScale);
	__NFUN_182__(CrouchHeight, LeprechaunDrawScale);
	__NFUN_182__(BaseMovementRate, LeprechaunDrawScale);
	__NFUN_182__(CrouchRadius, LeprechaunDrawScale);
	__NFUN_182__(CrouchHeight, LeprechaunDrawScale);
	SetDrawScale(LeprechaunDrawScale);
	__NFUN_283__(__NFUN_171__(default.CollisionRadius, LeprechaunDrawScale), __NFUN_171__(default.CollisionHeight, LeprechaunDrawScale));
	Bolton = __NFUN_278__(Class'Postal2Game.BoltonPart');
	// End:0xEC
	if(__NFUN_119__(Bolton, none))
	{
		Bolton.SetStaticMesh(LeprechaunHatBolton);
		Bolton.SetDrawType(8);
		Bolton.SetDrawScale(LeprechaunHatScale);
		Bolton.PrePivot = LeprechaunHatPivot;
		myHead.AttachToBone(Bolton, 'NODE_Parent');
	}
	Bolton = __NFUN_278__(Class'Postal2Game.BoltonPart');
	// End:0x16B
	if(__NFUN_119__(Bolton, none))
	{
		Bolton.SetStaticMesh(LeprechaunBeardBolton);
		Bolton.SetDrawType(8);
		Bolton.SetDrawScale(LeprechaunBeardScale);
		Bolton.PrePivot = LeprechaunBeardPivot;
		myHead.AttachToBone(Bolton, 'NODE_Parent');
	}
	return;
}
