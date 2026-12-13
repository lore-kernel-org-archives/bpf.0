Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201896;
	b=s+r1zC+/rZByT1FIQPbfHaA2qPKp7LmXHjiVFRt5Zn9TW2Cf2Dh6YHVmR5w+FqCX2cW8
	 st4iuIk2A6V+M7jepTqRQR7GFKeZ9VD7jEkQrZkGeY44f0P8vjW1dqoyGJCXH3u+u9O7l
	 4q70kr2r6SSTR1jF9VK6UobECm8TaAKQOcIEuC7TqwRdNgGlin7Tvnv4eX/X28y4baNBK
	 z8KFf7YcEynE04A+RvaUDfoTHL7hTwfSMbFQnb12RkVrwrKrMkj7oS7hWRwvhXO7rUpaj
	 jxaWcp1C9D6v1/LZMKFv9Q51scSsIUwtCQR90NoqRynBCrAkS7V2pqYuN603h+7XtQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lRheWA6RMkCfFSP6KzU+83Z1+A8nVYJ+KoBjiEmYUrY=;
	b=sseUbGrDUg7QY9hKnwae2PxYRB/K0P5z0EYvJHP6HSbNa69JG8rC1MkE03RsCiU4iSjE
	 jOf1gFnz66rpMo6spJZMrZvc5V4n/OwtDRMxZwj7+gOblTTB/hPKzFsWVXHovvExtxKwe
	 NXwghj/4TZKkun6HmY+3/ezG4cycnZ/P+tCTZy5sQsJayHY+x8xcNFYRVj0DqBLEBjOFg
	 OLgZJn5/8fqdyAg98Xkd8V9D976VfIjM/RdwLtm2taKADc/njE0dgPaCCzHXKNzvLPKvm
	 pZrHrCEr666tRDbp30WRZdxxmpHXI54xxugCkEmlB4Hr5Tv/NWz7gLduLT9mdSVkFRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AsUOJXe/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473C9606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsUOJXe/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2D71F00936;
	Sun, 13 Dec 2026 22:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797201896;
	bh=lRheWA6RMkCfFSP6KzU+83Z1+A8nVYJ+KoBjiEmYUrY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AsUOJXe/OqBeiCO2F7ejTvEBtUzIsnuLt/krwjSj8ZXtZQu3kcLmiSLtd1DMsq+E1
	 QNXb731mkSOBR3t0FoWrVIz/QKuBiQVWWgfIQODa0oGH/cGH73dSTI6iB1nrZEzxwK
	 kxrGUl5VcSqrFVD6hQ3FI2KGelz2plANR/BnOGOuxcnIqIpYN8z01MaA1fbPd1LXiQ
	 jw7fN1QAF/Rc5YjSy+LX03aR3mL0yXqOmK8gT2mJjlJiTRi14dAYZAyobBn1x8hbTu
	 3xsAXpPI35gyXSISN/Pkf2mIjrimT8KTy+PFbIXhLC5v/mQcM4+i/2JHJOXAM/ur8R
	 /TJOIjUwcU3YA==
Message-ID: <sashiko-outbox-267365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 08/22] resolve_btfids: Follow an errno through
 a spill
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-9-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-9-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:44:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: x86 MEM() ignores index and segment causing false taint
  and aliasing
- [Medium] bpf: simulate_insn() fails to invalidate MEM_SLOT on base reg
  write
- [Medium] bpf: merge_state() ignores last_store and prunes distinct
  spill paths
--

commit ab3a79a87777ea157cea45dcc827ec142e496ddb
Author: Alexei Starovoitov <ast@kernel.org>

resolve_btfids: Follow an errno through a spill

This commit extends the resolve_btfids instruction decoder to record base
register and offset information for common x86-64 and arm64 loads and
stores, and tracks the last memory address where a failed call's return
value was stored in text_retval.c using a MEM_SLOT pseudo-register.

> diff --git a/tools/bpf/resolve_btfids/text_mc_x86.c b/tools/bpf/resolve_b=
tfids/text_mc_x86.c
> index 0d50f4adbe63f..8852f5c68acad 100644
> --- a/tools/bpf/resolve_btfids/text_mc_x86.c
> +++ b/tools/bpf/resolve_btfids/text_mc_x86.c
> @@ -9,6 +9,8 @@
>  enum { RAX, RCX, RDX, RBX, RSP, RBP, RSI, RDI, R8, R9, R10, R11 };
> =20
>  #define I	MC_IMPLICIT
> +/* From operand N on: base, scale, index, displacement. The index and th=
e segment are ignored */
> +#define MEM(n)	ADDRESS(n, n + 3, 1)
> =20
>  static const struct mc_pattern x86_patterns[] =3D {
>  	/* A 64-bit immediate, MOV64ri, may be a runtime constant, which the ke=
rnel patches */
> @@ -45,6 +47,9 @@ static const struct mc_pattern x86_patterns[] =3D {
>  	{ "TEST64rr",		TEXT_CMP_IMM, VALUE(0), .predicates =3D { SAME_REG(0, 1)=
 } },
>  	{ "JCC_1", COND(1) }, { "JCC_4", COND(1) },
>  	{ "CMOV32rr", COND(3) }, { "CMOV64rr", COND(3) },
> +	{ "MOV32rm", MEM(1) }, { "MOV64rm", MEM(1) }, { "MOVSX64rm32", MEM(1) },
> +	{ "MOV32mr", MEM(0) }, { "MOV64mr", MEM(0) },
> +	{ "MOV32mi", MEM(0) }, { "MOV64mi32", MEM(0) },
>  	{ "LOCK_PREFIX",	TEXT_OTHER },
>  	{ "NOOPL",		TEXT_OTHER, .nop =3D true },
>  	{ "NOOPW",		TEXT_OTHER, .nop =3D true },

[Severity: Medium]
Can ignoring the SIB index and segment operands in MEM() cause false taint
and aliasing?

Because uses_of() includes the SIB index register in insn->uses and
simulate_insn() treats uses & ~insn->base as the stored value, an indexed
store like movl $0, (%rbx,%rax,4) when %rax holds the return value sets
s->last_store to (%rbx, 0) and taints MEM_SLOT even though $0 was stored.
A later load from 0(%rbx) then falsely inherits the return value.

Similarly, an indexed store such as mov %edx, 12(%rsp,%rcx,8) or a %gs:
per-CPU store sharing the same (base, off) as a real spill matches
s->last_store and clears MEM_SLOT, losing the spilled errno, while a
matching indexed or segmented load falsely taints its destination.  This
causes resolve_btfids to mis-prune valid bpf_fmodret_retval tags or miss
unsafe ones.  Checking that the index and segment operands are absent in
MEM() would avoid both.

[ ... ]

> diff --git a/tools/bpf/resolve_btfids/text_retval.c b/tools/bpf/resolve_b=
tfids/text_retval.c
> index 89513c8846217..419e546783e51 100644
> --- a/tools/bpf/resolve_btfids/text_retval.c
> +++ b/tools/bpf/resolve_btfids/text_retval.c
> @@ -9,11 +9,14 @@
>  #include "text_flow.h"
> =20
>  #define FLAGS_UNKNOWN	0xff
> +/* Pseudo register: the memory location where the error was last stored =
*/
> +#define MEM_SLOT	BIT_ULL(TEXT_MAX_REGS)
> =20
>  struct path_state {
>  	u64 retval_regs;	/* the registers which hold the return value */
>  	u8 flags;		/* possible results of the last compare */
>  	bool err_branch;	/* the error determined the last conditional branch */
> +	const struct text_insn *last_store;	/* to MEM_SLOT */
>  };
> =20
>  struct walk_ctx {

[Severity: Medium]
Does merge_state() drop paths when two branches spill to different
addresses?

walk_path() gates traversal on merge_state(), which only checks and merges
retval_regs, flags, and err_branch while ignoring last_store.  If one path
reaches a join point with MEM_SLOT set for 12(%rsp), a second path reaching
the same instruction with MEM_SLOT set for 16(%rsp) and identical flags and
err_branch sees no new bits in visited->retval_regs and is pruned before
its fill is simulated.

Missing that fill can drop a downstream return or use of the errno and
leave an unsafe bpf_fmodret_retval tag unpruned.

[ ... ]

> @@ -89,6 +92,13 @@ static void simulate_insn(struct walk_ctx *w, struct p=
ath_state *s, const struct
>  	}
>  	if (s->retval_regs & uses)
>  		w->use->used =3D true;
> +	if (insn->store && insn->base && s->retval_regs & uses & ~insn->base)
> +		s->last_store =3D insn;
> +	if (s->last_store && insn->base =3D=3D s->last_store->base &&
> +	    insn->off =3D=3D s->last_store->off) {
> +		src_regs =3D insn->load ? MEM_SLOT : uses & ~insn->base;
> +		dst_regs =3D insn->store ? MEM_SLOT : dst_regs;
> +	}
>  	s->retval_regs =3D s->retval_regs & src_regs ? s->retval_regs | dst_reg=
s :
>  						     s->retval_regs & ~dst_regs;
>  }

[Severity: Medium]
Should simulate_insn() invalidate s->last_store and MEM_SLOT when the base
register is overwritten?

dst_regs from text_flow_defs() only covers the 32 architectural registers,
so overwriting s->last_store->base leaves MEM_SLOT set in s->retval_regs
and s->last_store active.  For example, storing the return value via a
caller-saved pointer such as mov %eax, 8(%rdi) followed by a call and a
reload of %rdi with another pointer leaves (RDI, 8) tracked, so a later
mov 8(%rdi), %eax falsely inherits MEM_SLOT.

Stack pointer adjustments (push, pop, sub, or add on RSP/SP) have the same
problem: while the stack pointer is shifted, an unrelated store to 12(%rsp)
clears MEM_SLOT and loses the live spill, or a load falsely taints its
destination.  This can either mis-prune valid bpf_fmodret_retval tags or
leave unsafe ones unpruned.  Clearing MEM_SLOT and resetting s->last_store
to NULL whenever dst_regs overlaps s->last_store->base (after any matching
load reads MEM_SLOT) would prevent stale tracking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D8
