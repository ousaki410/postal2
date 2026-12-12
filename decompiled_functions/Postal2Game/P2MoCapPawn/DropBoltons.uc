Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.DropBoltons'
function DropBoltons()
{
	local @NULL Momentum;

	// End:0x0B
	if(bDroppedBoltons)
	{
		return;
	}
	bDroppedBoltons = true;
	bNoExtendedAnims = false;
	bValentine = false;
	// End:0x4A
	if(__NFUN_153__(HoldingVase, 0))
	{
		HoldingVase = -1;
		SpecialHoldWalkAnim = 'None';
		SetAnimWalking();
	}
	// End:0x71
	if(__NFUN_153__(HoldingCigarette, 0))
	{
		HoldingCigarette = -1;
		SpecialHoldWalkAnim = 'None';
		SetAnimWalking();
	}
	// End:0x9C
	if(__NFUN_255__(SpecialHoldWalkAnim, 'None'))
	{
		SpecialHoldWalkAnim = 'None';
		SpecialHoldStandAnim = 'None';
		SetAnimWalking();
	}
	i = 0;
	J0xA3:

	// End:0x181 [Loop If]
	if(__NFUN_150__(i, 8))
	{
		// End:0x177
		if(__NFUN_130__(__NFUN_119__(Boltons[i].part, none), Boltons[i].bCanDrop))
		{
			// End:0x111
			if(Boltons[i].bAttachToHead)
			{
				myHead.DetachFromBone(Boltons[i].part);				
			}
			else
			{
				DetachFromBone(Boltons[i].part);
			}
			Boltons[i].part.GiveMomentum(Momentum);
			Boltons[i].part.LifeSpan = 1.0000000;
			Boltons[i].part = none;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xA3;
	}
	// End:0x209
	if(__NFUN_119__(TempBolton.part, none))
	{
		// End:0x1BB
		if(TempBolton.bAttachToHead)
		{
			myHead.DetachFromBone(TempBolton.part);			
		}
		else
		{
			DetachFromBone(TempBolton.part);
		}
		TempBolton.part.GiveMomentum(Momentum);
		TempBolton.part.LifeSpan = 1.0000000;
		TempBolton.part = none;
	}
	return;
}
