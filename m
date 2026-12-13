Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202124;
	b=lTtI6L4mJy+bZTEpJX9GwP2BQGdhn98+6PlBD4x/Zz524ZBNbTAh+wikTnckANBy9On7
	 dXRHwRAc+PJt5hZV7oOGjLiXXNl0vIH6qvDbMpwwNWBcs4e0dh05NN28j3wyt6GrJMfHz
	 CGjV49lYFmkyo9h5+oy4BMAp3tJFZMabu+YtcVxFGOv+c3m6PUqdJt/8T5H4IXFAswdxe
	 s4fbfWPJFX/qk0tHUbxFnSqrN/H7yJEPXwrXQF9473wZaTQKHSzPIWxGdN2Bn7IkA+EDj
	 vXtzD7u5jsvEiwLhEtLvwAWmoJ+laL2ZbrGNyJfWbD9fSa8aZhel+UafY69FApqsErQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cxrpK1RJnNKJbvZ/gxVaD12mL2jo0GGio+NlKatZyuo=;
	b=cddhTVzHbnetRW00ydZLGVjYwJZjMkyOrAT8cgWR4RoVkpGr7oIAuVd++xK5m8uWRaAl
	 JpDVRHM3lFcdnBxYbKQeQw/FDH52t07XGwc7Wb34CpiXkqup9Gdzu7F4TpItFQavrQLoN
	 MODN/dlWEMiCbslnGWd2yQ2h+nUaStH5lMxMJ+eX0Sjk22bzTpNjGVXgEMoP9cFoQCT+i
	 eNLpUq+YUgDnmHKMpM4WLEXeFkX/YkxcJ/3934pikN1IUWakPro5gSbh7K3CPDVUkU9Qm
	 pAvRX+1LMV1xHdvEZ461NBDZQLT7PkeFaunwnqaclyvFKQ7b7bcE710G+y/xpGkFh6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/sU/OkS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B0F606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/sU/OkS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF9B1F00936;
	Sun, 13 Dec 2026 22:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202124;
	bh=cxrpK1RJnNKJbvZ/gxVaD12mL2jo0GGio+NlKatZyuo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=f/sU/OkSZo8a1wBFeolRHmajXNyrxylei4HJ6h8ZUtBabt39L2hW1xHK4fUoDpgGu
	 /MnurofhRIDFek08BpoQR0VXzA5fF4yRh4R74MJE2OROsOAQaUzJRoEYvXWCTOlQ9N
	 U99bKG9NpDJRODMpzjqkhDMixxLtJqMEx45FTLM4oS19StC9TqAzEHsx/LrUlry2Cq
	 YT83rnyo4rDODIENm9WdrFu3HyPbzg/bg9M5zO2ohLq0uxcdz19jKvTUKJVUh/Gejs
	 IxDmKRbqpVVp/SAE8UMb2H0/4X8m2bq2Ise0M8TGDbdENf0IikV6GfSo253oGv6jdy
	 2Idz5dzrko7kg==
Message-ID: <sashiko-outbox-267375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 10/22] resolve_btfids: Check indirect call
 sites
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-11-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-11-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:48:44 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] bpf: resolve_btfids backtrack_reg_type() treats CALL64m as a
  memory load
- [Medium] bpf: pointee_type() mishandles unions, bitfields, and
  non-zero ptr offsets
- [Medium] bpf: decode() sets insn->uses on conditional thunk jumps,
  breaking walk_path()
- [Medium] resolve_btfids: x86 MEM() drops index/segment regs in
  backtrack_reg_type()
- [Medium] resolve_btfids: simulate_insn() mishandles CALL64m and LEA64r
  spill matching
- [Low] bpf: prev_insn() linear scan and late f->pointers check hurt
  backtrack scaling
- [Low] resolve_btfids: scan_open() rescans local ELF symbols 15x on
  thunk misses
--

commit cda92199a284703f0ec2f3625e0d8494e7a0b2f2
Author: Alexei Starovoitov <ast@kernel.org>

resolve_btfids: Check indirect call sites

This commit extends resolve_btfids to resolve indirect call targets by
backtracking parameter BTF types and matching callback prototypes and table
offsets, so that callbacks whose return values are ignored or lead to a trap
or retry are also untagged.

> diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve=
_btfids/fmodret_calls.c
> index 109f745383d46..cd21cf37a3f08 100644
> --- a/tools/bpf/resolve_btfids/fmodret_calls.c
> +++ b/tools/bpf/resolve_btfids/fmodret_calls.c

[ ... ]

> +static const struct btf_type *pointee_type(const struct btf *btf, const =
struct btf_type *t, u32 off,
> +					   u32 *inner_off)
> +{
> +	unsigned int i;
> +
> +	if (t && btf_is_struct(t) && t->name_off)
> +		*inner_off =3D off;
> +	for (i =3D 0; t && btf_is_composite(t) && i < btf_vlen(t); i++) {
> +		u32 type =3D btf_members(t)[i].type;
> +		u32 rel_off =3D off - btf_member_bit_offset(t, i) / 8;
> +
> +		if (rel_off < btf__resolve_size(btf, type))
> +			return pointee_type(btf, resolve_type(btf, type), rel_off, inner_off);
> +	}
> +	return t && btf_is_ptr(t) ? resolve_type(btf, t->type) : NULL;
> +}

[Severity: Medium]
Does pointee_type() abort too early on unions?

Every member of a BTF_KIND_UNION starts at offset 0, so the unconditional
return on the first arm whose size covers off stops the loop even when that
arm returns NULL, missing ops or callback pointers in later union arms and
leaving their unsafe tags unpruned.  Continuing across union arms would also
need to save and restore *inner_off so a failed named-struct arm does not
overwrite it.

For a bitfield member in a struct, btf__resolve_size() returns the size of
the underlying integer type rather than the bitfield width, so a subsequent
field within that storage unit (such as a function pointer after a u64
bitfield) matches the bitfield and returns NULL.  Finally, the final
btf_is_ptr(t) check does not require off =3D=3D 0, so a non-zero interior o=
ffset
into a pointer field is still resolved as that pointer.

> +/* Return an instruction before I from which the code goes to I */
> +static u32 prev_insn(const struct text_flow *flow, u32 i)
> +{
> +	u32 n;
> +
> +	/* An unknown instruction may not fall through: the ud2 of BUG(), the i=
nt3 behind a ret */
> +	for (n =3D i; n--; )
> +		if (flow->insns[n].target =3D=3D i ||
> +		    (text_flow_fallthrough(flow, n) =3D=3D i && flow->insns[n].defs !=
=3D TEXT_ALL_REGS))
> +			return n;
> +	/* Take it for the body of a loop, behind the jump to its test */
> +	return i - 1;
> +}

[Severity: Low]
Can prev_insn() cause quadratic or cubic backtracking on large functions?

Whenever flow->insns[i - 1] does not fall through to i (such as a jump-table
case label) or has defs =3D=3D TEXT_ALL_REGS (such as endbr64 under IBT or =
ud2),
and no earlier direct branch targets i, prev_insn() scans all the way back =
to
index 0 before falling back to i - 1.  Because find_callee() backtracks eve=
ry
indirect branch (including switch jump tables) and backtrack_reg_type() only
checks f->pointers after walking back to f->addr, large functions can spend
excessive build time rescanning instructions.

Precomputing a predecessor branch index in a single pass and returning NULL
up front when !f->pointers would avoid this cost.

[ ... ]

> +static const struct btf_type *backtrack_reg_type(const struct scan *s, c=
onst struct func *f,
> +						 u32 i, u32 reg, u32 *off, u64 *fptr_mask)
> +{
> +	const struct text_insn *insn =3D &s->flow.insns[i];
> +	u32 inner_off;
> +
> +	while (reg && i && insn->addr !=3D f->addr) {
> +		i =3D prev_insn(&s->flow, i);
> +		insn =3D &s->flow.insns[i];
> +		if (!(text_flow_defs(&s->flow, insn) & reg))
> +			continue;
> +		reg =3D insn->kind =3D=3D TEXT_MOV ? BIT(insn->src) : insn->load ? 0 :=
 insn->base;
> +		if (reg)
> +			*off +=3D insn->off;
> +	}
> +	if (!reg && insn->base) {

[Severity: Medium]
Could backtrack_reg_type() mistake an earlier CALL64m for a memory load into
reg?

With CALL64m now given MEM(0) in text_mc_x86.c, it has insn->kind =3D=3D
TEXT_CALL, insn->load =3D=3D true, and insn->base set.  When backtracking a
caller-saved register (such as RAX in fn =3D dev->ops->get_fn(dev); fn(dev)=
;),
text_flow_defs() matches CALL64m via caller_saved, the loop sets reg =3D 0
because insn->load is true, and the code falls into if (!reg && insn->base)
to resolve CALL64m's memory operand as if it had loaded a pointer into reg.

That attaches the earlier CALL64m target's prototype and fptr_mask to the
later indirect call site, causing prune_errnos() to untag unrelated
callbacks.  Returning NULL when the defining instruction is TEXT_CALL avoids
this.

[ ... ]

> diff --git a/tools/bpf/resolve_btfids/fmodret_scan.c b/tools/bpf/resolve_=
btfids/fmodret_scan.c
> index 470102f427a22..7dccd23126677 100644
> --- a/tools/bpf/resolve_btfids/fmodret_scan.c
> +++ b/tools/bpf/resolve_btfids/fmodret_scan.c

[ ... ]

> @@ -109,6 +110,12 @@ static int decode(struct scan *s, uint64_t addr, uin=
t64_t size)
>  			insn->kind =3D TEXT_OTHER;
>  			insn->nop =3D true;
>  		}
> +		for (r =3D 0; r < TEXT_MAX_REGS && insn->imm; r++) {
> +			if (insn->imm =3D=3D s->indirect_thunks[r]) {
> +				insn->imm =3D 0;
> +				insn->uses =3D BIT(r);
> +			}
> +		}
>  		insn->trap =3D insn->imm && insn->imm =3D=3D s->warn_thunk;

[Severity: Medium]
Will setting insn->uses here break condition-flag tracking for conditional
jumps to retpoline thunks?

On x86-64 Clang retpoline builds, conditional tail calls can emit Jcc
__x86_indirect_thunk_<reg>, which decodes as TEXT_COND_BRANCH.  In
text_retval.c:walk_path(), any TEXT_COND_BRANCH with non-zero insn->uses is
treated as comparing that register with 0:

tools/bpf/resolve_btfids/text_retval.c:walk_path() {
    ...
	bool cond_branch =3D insn->kind =3D=3D TEXT_COND_BRANCH;
	u8 flags =3D cond_branch && insn->uses ? eval_cmp(w, &s, insn->uses, 0) : =
s.flags;
    ...
}

Setting insn->uses =3D BIT(r) on a conditional thunk branch discards s.flags
from the preceding compare, corrupting return-value usage and trap_or_retry
detection on the function.

[ ... ]

> diff --git a/tools/bpf/resolve_btfids/image.c b/tools/bpf/resolve_btfids/=
image.c
> index 8e0b7e7211bf2..958fe2939117f 100644
> --- a/tools/bpf/resolve_btfids/image.c
> +++ b/tools/bpf/resolve_btfids/image.c
> @@ -26,7 +26,8 @@ uint64_t image_symbol(const struct image *img, const ch=
ar *name)
>  {
>  	size_t i;
> =20
> -	for (i =3D 1; i < img->nr_symbols; i++) {
> +	/* The global ones are at the end */
> +	for (i =3D img->nr_symbols; i--; ) {
>  		const char *s;
>  		GElf_Sym sym;

[Severity: Low]
Should image_symbol() stop at the first global symbol instead of scanning
down to index 0?

scan_open() now calls image_symbol() 15 more times on x86-64 to look up
__x86_indirect_thunk_* symbols, and every miss (all 15 on non-retpoline
vmlinux, or most of them in modules) still walks the entire STB_LOCAL prefix
single-threaded.  Saving shdr.sh_info from SHT_SYMTAB in image_open() and
stopping the backward scan there would avoid rescanning local symbols.

[ ... ]

> diff --git a/tools/bpf/resolve_btfids/text_mc_x86.c b/tools/bpf/resolve_b=
tfids/text_mc_x86.c
> index 208d51ff0db2a..dda35df5ca193 100644
> --- a/tools/bpf/resolve_btfids/text_mc_x86.c
> +++ b/tools/bpf/resolve_btfids/text_mc_x86.c
> @@ -51,6 +51,8 @@ static const struct mc_pattern x86_patterns[] =3D {
>  	{ "MOV32mr", MEM(0) }, { "MOV64mr", MEM(0) },
>  	{ "MOV32mi", MEM(0) }, { "MOV64mi32", MEM(0) },
>  	{ "MOV8mr", MEM(0) }, { "MOV16mr", MEM(0) }, { "MOV8mi", MEM(0) }, { "M=
OV16mi", MEM(0) },
> +	{ "CALL64m", MEM(0) }, { "JMP64m", MEM(0) }, { "LEA64r", MEM(1) },
> +	{ "ADD64ri8", ADDRESS(1, 2, 1) }, { "ADD64ri32", ADDRESS(1, 2, 1) },

[Severity: Medium]
Does MEM() silently drop index and segment registers on LEA64r, CALL64m, and
JMP64m?

MEM(n) only extracts BaseReg and Disp without checking that IndexReg and
SegmentReg are absent.  For indexed instructions like
lea 0x10(%rdi, %rcx, 8), %rax or call *0x10(%rdi, %rax, 8),
backtrack_reg_type() treats insn->off as an exact struct byte offset,
causing pointee_type() to miss the real indirect call target or resolve an
unrelated function pointer field.

[Severity: Medium]
Can populating insn->base and insn->off on CALL64m and LEA64r corrupt spill
tracking in text_retval.c:simulate_insn()?

simulate_insn() assumes any instruction matching s->last_store->base and
s->last_store->off is a plain spill load or store:

tools/bpf/resolve_btfids/text_retval.c:simulate_insn() {
    ...
	if (s->last_store && insn->base =3D=3D s->last_store->base &&
	    insn->off =3D=3D s->last_store->off) {
		src_regs =3D insn->load ? MEM_SLOT : uses & ~insn->base;
		dst_regs =3D insn->store ? MEM_SLOT : dst_regs;
	}
	s->retval_regs =3D s->retval_regs & src_regs ? s->retval_regs | dst_regs :
						     s->retval_regs & ~dst_regs;
}

When a CALL64m matches s->last_store, insn->load is true and dst_regs is
caller_saved | BIT(RSP), so simulate_insn() sets s->retval_regs |=3D
caller_saved | BIT(RSP) instead of clearing caller-saved registers, falsely
attributing the second call's RAX return value to the earlier call.
Similarly, an indexed LEA64r matching s->last_store while its index register
is in s->retval_regs propagates s->retval_regs into the destination
register.

Guarding the s->last_store check with insn->kind =3D=3D TEXT_OTHER &&
(insn->load || insn->store) fixes both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D10
