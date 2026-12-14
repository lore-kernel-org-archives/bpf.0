Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263115;
	b=GyKMB2E8cipJPhaAIhx2MviV9GIql9ggDV7PvpvPh+FcLwb/hdLE7yjVXDxgt13vSqYO
	 DZby/d7t75vfkIaoUegq9I1vxWd6jauTNfRmRlhECd1zTN7QfQDtnpVRhBfvkJeC0lZ5s
	 hyN/hkHBOLhwsBcJBvwzViTyjFFlKI7N9hJgbDdYbjJEfIz4KcelfKwS4ifCCi9/qZfHA
	 xHwurY0pncC886Ixj7hyOWpqwS8RmvJovB8f2dGKWZi29N8BETVDnIApcsFWwSMRLzu4u
	 JuxbkTmpfA5LVmjiLl6ZG12GLV60lqJzgYNyV90B8GxS5+zQxNVmTwTzdu5UAXamMNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263115;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=2h4cGhzyNEwzzUMW5GHVCLXerYs0z/SfADej3KsD0Fs=;
	b=haDoduClsp/IHaIwVjoBwGkOVJsi8enRApNrnHPu3cF1XJqof1pBVw+bgfwSmsQl/f8x
	 d/9sflw9diMaV+m9jOzafm+F4QSTqz3nnk1QDabyHruEKxSyJd+C9x/zufac14D9i+CbE
	 GbSKtw5X1RVF87C5jxXC9EAEMbZurcOLhWsi986KwL9PwbI2rFuLpyq4NyT+Uw2D1YAFK
	 D9qoSeFI/WsBtuF3/oIj9xFLLG+G/A1XUpYofx4RL4YMw8kcARHsnhkUcTFFCd0DI2YS6
	 vPbrbMpEOQZKIE9V8b6vTTvNAkpfvJ5kpvgrko9dm3/6dDBSzXm6wOVhDAX4PMglXKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ues0YjZk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC25606A31D;
	Mon, 14 Dec 2026 15:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ues0YjZk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADA701F00936;
	Mon, 14 Dec 2026 15:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263115;
	bh=2h4cGhzyNEwzzUMW5GHVCLXerYs0z/SfADej3KsD0Fs=;
	h=Date:From:To:Cc:Subject;
	b=Ues0YjZkTnsyiv5hlmTPmGshHvKpgZ5WtXrv3cxwVzj2cfScfzPWSVcLmyQwF9RVT
	 aD0OS3Iviu0wzbxHJBPSXB/eueNJQ1H3wUDjycckrVAWXZ5MZxPtTrrcZfYJA9Ajef
	 LJnMn7pccjZ2aqiUgca6GwYsAi+j3U5zT5811qAz/mggxDJKcorHjRyGEiKh//nrto
	 12LcSXZiSWWb+yZIvCRczYPGTKLqHyXcXM33yQxP62tIb1kuXKoRBr2ontm7lRgZJ2
	 kYutCDc3T+yN5YrWhre4Hwe2p8vj/t7g+9YfCcCjQM+a5o9V9qlqxQgzT2MkJGMt0A
	 NrMoYHdJzpAcA==
Date: Mon, 14 Dec 2026 15:45:10 +0000
From: Mark Brown <broonie@kernel.org>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>, bpf <bpf@vger.kernel.org>,
	Networking <netdev@vger.kernel.org>
Cc: Ada Couprie Diaz <ada.coupriediaz@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Will Deacon <will@kernel.org>
Subject: linux-next: manual merge of the bpf-next tree with the arm64 tree
Message-ID: <ayAPBqgTKrRA8nLB@sirena.org.uk>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="RpwjCUMvyWm6bZKx"
Content-Disposition: inline


--RpwjCUMvyWm6bZKx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the bpf-next tree got a conflict in:

  arch/arm64/include/asm/insn.h

between commit:

  91df52e0ba0a9 ("arm64: insn: clean-up memory barrier types")

=66rom the arm64 tree and commit:

  5e78ba604d50e ("arm64, insn: Drop the unused outer shareable barrier type=
s")

=66rom the bpf-next tree.  This kept Ada's version of _MB_OSH, there was a=
=20
case statement referencing it and they're both cleanups so it seemed the
better side to err on.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined arch/arm64/include/asm/insn.h
index 32e3f842b258d,b14979eea9220..0000000000000
--- a/arch/arm64/include/asm/insn.h
+++ b/arch/arm64/include/asm/insn.h
@@@ -7,12 -7,10 +7,12 @@@
   */
  #ifndef	__ASM_INSN_H
  #define	__ASM_INSN_H
 +#include <linux/bits.h>
  #include <linux/build_bug.h>
  #include <linux/types.h>
 =20
  #include <asm/insn-def.h>
 +#include <asm/sysreg.h>
 =20
  #ifndef __ASSEMBLER__
 =20
@@@ -114,22 -112,34 +114,22 @@@ enum aarch64_insn_register=20
  	AARCH64_INSN_REG_SP =3D 31  /* Stack pointer: as load/store base reg */
  };
 =20
 -enum aarch64_insn_special_register {
 -	AARCH64_INSN_SPCLREG_SPSR_EL1	=3D 0xC200,
 -	AARCH64_INSN_SPCLREG_ELR_EL1	=3D 0xC201,
 -	AARCH64_INSN_SPCLREG_SP_EL0	=3D 0xC208,
 -	AARCH64_INSN_SPCLREG_SPSEL	=3D 0xC210,
 -	AARCH64_INSN_SPCLREG_CURRENTEL	=3D 0xC212,
 -	AARCH64_INSN_SPCLREG_DAIF	=3D 0xDA11,
 -	AARCH64_INSN_SPCLREG_NZCV	=3D 0xDA10,
 -	AARCH64_INSN_SPCLREG_FPCR	=3D 0xDA20,
 -	AARCH64_INSN_SPCLREG_DSPSR_EL0	=3D 0xDA28,
 -	AARCH64_INSN_SPCLREG_DLR_EL0	=3D 0xDA29,
 -	AARCH64_INSN_SPCLREG_SPSR_EL2	=3D 0xE200,
 -	AARCH64_INSN_SPCLREG_ELR_EL2	=3D 0xE201,
 -	AARCH64_INSN_SPCLREG_SP_EL1	=3D 0xE208,
 -	AARCH64_INSN_SPCLREG_SPSR_INQ	=3D 0xE218,
 -	AARCH64_INSN_SPCLREG_SPSR_ABT	=3D 0xE219,
 -	AARCH64_INSN_SPCLREG_SPSR_UND	=3D 0xE21A,
 -	AARCH64_INSN_SPCLREG_SPSR_FIQ	=3D 0xE21B,
 -	AARCH64_INSN_SPCLREG_SPSR_EL3	=3D 0xF200,
 -	AARCH64_INSN_SPCLREG_ELR_EL3	=3D 0xF201,
 -	AARCH64_INSN_SPCLREG_SP_EL2	=3D 0xF210
 +/* System register encoding for MRS/MSR (register) instructions. */
 +#define AARCH64_INSN_SYSREG_OFFSET	5
 +#define AARCH64_INSN_SYSREG_MASK	GENMASK(20, AARCH64_INSN_SYSREG_OFFSET)
 +#define __AARCH64_INSN_SYSREG_FROM_DEF(sysreg) \
 +	AARCH64_INSN_SYSREG_##sysreg =3D SYS_##sysreg
 +
 +
 +/* Do not duplicate encodings: we already define them in <asm/sysreg.h> */
 +enum aarch64_insn_system_register {
 +	__AARCH64_INSN_SYSREG_FROM_DEF(SP_EL0),
 +	__AARCH64_INSN_SYSREG_FROM_DEF(TPIDR_EL1),
 +	__AARCH64_INSN_SYSREG_FROM_DEF(DAIF),
 +	__AARCH64_INSN_SYSREG_FROM_DEF(TPIDR_EL2),
  };
 =20
 -enum aarch64_insn_system_register {
 -	AARCH64_INSN_SYSREG_TPIDR_EL1	=3D 0x4684,
 -	AARCH64_INSN_SYSREG_TPIDR_EL2	=3D 0x6682,
 -	AARCH64_INSN_SYSREG_SP_EL0	=3D 0x4208,
 -};
 +#undef __AARCH64_INSN_SYSREG_FROM_DEF
 =20
  enum aarch64_insn_variant {
  	AARCH64_INSN_VARIANT_32BIT,
@@@ -160,6 -170,8 +160,8 @@@ enum aarch64_insn_branch_type=20
  	AARCH64_INSN_BRANCH_RETURN,
  	AARCH64_INSN_BRANCH_COMP_ZERO,
  	AARCH64_INSN_BRANCH_COMP_NONZERO,
+ 	AARCH64_INSN_BRANCH_TEST_ZERO,
+ 	AARCH64_INSN_BRANCH_TEST_NONZERO,
  };
 =20
  enum aarch64_insn_size_type {
@@@ -178,6 -190,8 +180,8 @@@ enum aarch64_insn_ldst_type=20
  	AARCH64_INSN_LDST_STORE_PAIR_PRE_INDEX,
  	AARCH64_INSN_LDST_LOAD_PAIR_POST_INDEX,
  	AARCH64_INSN_LDST_STORE_PAIR_POST_INDEX,
+ 	AARCH64_INSN_LDST_LOAD_PAIR_OFFSET,
+ 	AARCH64_INSN_LDST_STORE_PAIR_OFFSET,
  	AARCH64_INSN_LDST_LOAD_ACQ,
  	AARCH64_INSN_LDST_LOAD_EX,
  	AARCH64_INSN_LDST_LOAD_ACQ_EX,
@@@ -186,6 -200,9 +190,9 @@@
  	AARCH64_INSN_LDST_STORE_REL_EX,
  	AARCH64_INSN_LDST_SIGNED_LOAD_IMM_OFFSET,
  	AARCH64_INSN_LDST_SIGNED_LOAD_REG_OFFSET,
+ 	AARCH64_INSN_LDST_LOAD_UNSCALED_IMM_OFFSET,
+ 	AARCH64_INSN_LDST_STORE_UNSCALED_IMM_OFFSET,
+ 	AARCH64_INSN_LDST_SIGNED_LOAD_UNSCALED_IMM_OFFSET,
  };
 =20
  enum aarch64_insn_adsb_type {
@@@ -195,7 -212,7 +202,7 @@@
  	AARCH64_INSN_ADSB_SUB_SETFLAGS
  };
 =20
- /* option field of add/sub (extended register) */
+ /* option field of add/sub (extended register) and load/store (register) =
*/
  enum aarch64_insn_extend_type {
  	AARCH64_INSN_EXTEND_UXTB,
  	AARCH64_INSN_EXTEND_UXTH,
@@@ -237,6 -254,8 +244,8 @@@ enum aarch64_insn_data2_type=20
  enum aarch64_insn_data3_type {
  	AARCH64_INSN_DATA3_MADD,
  	AARCH64_INSN_DATA3_MSUB,
+ 	AARCH64_INSN_DATA3_SMULH,
+ 	AARCH64_INSN_DATA3_UMULH,
  };
 =20
  enum aarch64_insn_logic_type {
@@@ -287,16 -306,16 +296,16 @@@ enum aarch64_insn_mem_order_type=20
  	AARCH64_INSN_MEM_ORDER_ACQREL,
  };
 =20
 +#define AARCH64_INSN_MB_TYPE_OFFSET 8
 +#define AARCH64_INSN_MB_TYPE_MASK GENMASK(11, AARCH64_INSN_MB_TYPE_OFFSET)
 +
  enum aarch64_insn_mb_type {
 -	AARCH64_INSN_MB_SY,
 -	AARCH64_INSN_MB_ST,
 -	AARCH64_INSN_MB_LD,
 -	AARCH64_INSN_MB_ISH,
 -	AARCH64_INSN_MB_ISHST,
 -	AARCH64_INSN_MB_ISHLD,
 -	AARCH64_INSN_MB_NSH,
 -	AARCH64_INSN_MB_NSHST,
 -	AARCH64_INSN_MB_NSHLD,
 +	AARCH64_INSN_MB_OSH	=3D 0b0011 << AARCH64_INSN_MB_TYPE_OFFSET,
 +	AARCH64_INSN_MB_NSH	=3D 0b0111 << AARCH64_INSN_MB_TYPE_OFFSET,
 +	AARCH64_INSN_MB_ISH	=3D 0b1011 << AARCH64_INSN_MB_TYPE_OFFSET,
 +	AARCH64_INSN_MB_LD	=3D 0b1101 << AARCH64_INSN_MB_TYPE_OFFSET,
 +	AARCH64_INSN_MB_ST	=3D 0b1110 << AARCH64_INSN_MB_TYPE_OFFSET,
 +	AARCH64_INSN_MB_SY	=3D 0b1111 << AARCH64_INSN_MB_TYPE_OFFSET,
  };
 =20
  #define	__AARCH64_INSN_FUNCS(abbr, mask, val)				\
@@@ -340,6 -359,9 +349,9 @@@ __AARCH64_INSN_FUNCS(store_post,	0x3FE0
  __AARCH64_INSN_FUNCS(load_post,	0x3FE00C00, 0x38400400)
  __AARCH64_INSN_FUNCS(str_reg,	0x3FE0EC00, 0x38206800)
  __AARCH64_INSN_FUNCS(str_imm,	0x3FC00000, 0x39000000)
+ __AARCH64_INSN_FUNCS(stur,	0x3FE00C00, 0x38000000)
+ __AARCH64_INSN_FUNCS(ldur,	0x3FE00C00, 0x38400000)
+ __AARCH64_INSN_FUNCS(signed_ldur, 0x3FE00C00, 0x38800000)
  __AARCH64_INSN_FUNCS(ldadd,	0x3F20FC00, 0x38200000)
  __AARCH64_INSN_FUNCS(ldclr,	0x3F20FC00, 0x38201000)
  __AARCH64_INSN_FUNCS(ldeor,	0x3F20FC00, 0x38202000)
@@@ -383,6 -405,8 +395,8 @@@ __AARCH64_INSN_FUNCS(sub_ext,	0x7FE0000
  __AARCH64_INSN_FUNCS(subs_ext,	0x7FE00000, 0x6B200000)
  __AARCH64_INSN_FUNCS(madd,	0x7FE08000, 0x1B000000)
  __AARCH64_INSN_FUNCS(msub,	0x7FE08000, 0x1B008000)
+ __AARCH64_INSN_FUNCS(smulh,	0x7FE0FC00, 0x1B407C00)
+ __AARCH64_INSN_FUNCS(umulh,	0x7FE0FC00, 0x1BC07C00)
  __AARCH64_INSN_FUNCS(udiv,	0x7FE0FC00, 0x1AC00800)
  __AARCH64_INSN_FUNCS(sdiv,	0x7FE0FC00, 0x1AC00C00)
  __AARCH64_INSN_FUNCS(lslv,	0x7FE0FC00, 0x1AC02000)
@@@ -569,6 -593,10 +583,10 @@@ u32 aarch64_insn_gen_comp_branch_imm(un
  				     enum aarch64_insn_register reg,
  				     enum aarch64_insn_variant variant,
  				     enum aarch64_insn_branch_type type);
+ u32 aarch64_insn_gen_test_branch_imm(unsigned long pc, unsigned long addr,
+ 				     enum aarch64_insn_register reg,
+ 				     int bit,
+ 				     enum aarch64_insn_branch_type type);
  u32 aarch64_insn_gen_cond_branch_imm(unsigned long pc, unsigned long addr,
  				     enum aarch64_insn_condition cond);
 =20
@@@ -593,6 -621,8 +611,8 @@@ u32 aarch64_insn_gen_branch_reg(enum aa
  u32 aarch64_insn_gen_load_store_reg(enum aarch64_insn_register reg,
  				    enum aarch64_insn_register base,
  				    enum aarch64_insn_register offset,
+ 				    enum aarch64_insn_extend_type extend,
+ 				    int shift,
  				    enum aarch64_insn_size_type size,
  				    enum aarch64_insn_ldst_type type);
  u32 aarch64_insn_gen_load_store_imm(enum aarch64_insn_register reg,
@@@ -600,6 -630,11 +620,11 @@@
  				    unsigned int imm,
  				    enum aarch64_insn_size_type size,
  				    enum aarch64_insn_ldst_type type);
+ u32 aarch64_insn_gen_load_store_unscaled(enum aarch64_insn_register reg,
+ 					 enum aarch64_insn_register base,
+ 					 int imm,
+ 					 enum aarch64_insn_size_type size,
+ 					 enum aarch64_insn_ldst_type type);
  u32 aarch64_insn_gen_load_literal(unsigned long pc, unsigned long addr,
  				  enum aarch64_insn_register reg,
  				  bool is64bit);
@@@ -692,58 -727,16 +717,58 @@@ u32 aarch64_insn_gen_cas(enum aarch64_i
  			 enum aarch64_insn_register value,
  			 enum aarch64_insn_size_type size,
  			 enum aarch64_insn_mem_order_type order);
 -u32 aarch64_insn_gen_dmb(enum aarch64_insn_mb_type type);
 -u32 aarch64_insn_gen_dsb(enum aarch64_insn_mb_type type);
 +
 +static __always_inline u32 aarch64_insn_gen_dmb(enum aarch64_insn_mb_type=
 type)
 +{
 +	u32 insn;
 +
 +	switch (type) {
 +	case AARCH64_INSN_MB_LD:
 +	case AARCH64_INSN_MB_ST:
 +	case AARCH64_INSN_MB_SY:
 +		break;
 +	default:
 +		BUILD_BUG_ON_MSG(1, "invalid dmb type");
 +	}
 +
 +	insn =3D aarch64_insn_get_dmb_value();
 +	insn &=3D ~AARCH64_INSN_MB_TYPE_MASK;
 +	insn |=3D type;
 +
 +	return insn;
 +}
 +
 +static __always_inline u32 aarch64_insn_gen_dsb(enum aarch64_insn_mb_type=
 type)
 +{
 +	u32 insn;
 +
 +	switch (type) {
 +	case AARCH64_INSN_MB_OSH:
 +	case AARCH64_INSN_MB_NSH:
 +	case AARCH64_INSN_MB_ISH:
 +	case AARCH64_INSN_MB_LD:
 +	case AARCH64_INSN_MB_ST:
 +	case AARCH64_INSN_MB_SY:
 +		break;
 +	default:
 +		BUILD_BUG_ON_MSG(1, "invalid dsb type");
 +	}
 +
 +	insn =3D aarch64_insn_get_dsb_base_value();
 +	insn &=3D ~AARCH64_INSN_MB_TYPE_MASK;
 +	insn |=3D type;
 +
 +	return insn;
 +}
 +
  u32 aarch64_insn_gen_mrs(enum aarch64_insn_register result,
  			 enum aarch64_insn_system_register sysreg);
 =20
  s32 aarch64_get_branch_offset(u32 insn);
- u32 aarch64_set_branch_offset(u32 insn, s32 offset);
+ u32 aarch64_set_branch_offset(u32 insn, s64 offset);
 =20
- s32 aarch64_insn_adrp_get_offset(u32 insn);
- u32 aarch64_insn_adrp_set_offset(u32 insn, s32 offset);
+ s64 aarch64_insn_adrp_get_offset(u32 insn);
+ u32 aarch64_insn_adrp_set_offset(u32 insn, s64 offset);
 =20
  bool aarch32_insn_is_wide(u32 insn);
 =20

--RpwjCUMvyWm6bZKx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgDwUACgkQJNaLcl1U
h9Ci9wf+JVN4ugcWOo2MCqOeTABXELRoqBDm/0jtp4GiMKkSRkcZInw1AxVwET1m
QGRFLvVUNOkFmLa8y5mMzRZF3GCGPmeno3hz2QzzzCZQ3SAUvuuAoMaHlA5QbMt9
ORjqnM6i+ie0cMKUOZXFRXeZQlOqpQ9eiJUeLg14zfvORI4JaSX8PNc2EVEyz8QU
lv3gViChjA7Dwbj1y6PzbqoG6PO11HLmZzi6oap8u46u4SD+ZToDwriZVwAqavx+
nUh22yneiO8CrukKQOQSJsnaNkwEHtDhqtO1oQHd7480/4xMy7uY6SERbAwBtTvk
nOLNAOsq5dOQ0vyYms3sIL9jyyvcoQ==
=q5mB
-----END PGP SIGNATURE-----

--RpwjCUMvyWm6bZKx--
