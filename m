Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896066;
	b=hOxlEIx3QFJeKoGJgJrhZPcc+ppxMS5S6/AyNeOKV0NXHjJw6yzsEcrpamwWIs2MIjaA
	 bBSWXWEg4e0zW+640m2lKKOVQDHg8xaDo/7PyVnTNdzil4LzPU5f8pbAHwsf6N9OR/75c
	 +g8R89ZGywFGc3KMH+O9GJgyItkZMeR9FAMRrDPONeXmu3t/q4sNkutLyJaOdUpGzwg8w
	 9v1R6ddR8UxbMfSJ3t8Ot6o2wmWsjjC+GoBcNVwm0aRXo6O70Euj52MofCXGP4VCYeYtW
	 /E6pyr8KrX0+f6ev2VzQWj/w5vC6tavZX7rS0ehESL+j/tC2OPeBTm5PzvhLBADoEsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y3MThJoQEoHcn5o1NISeIvdZ4H12MVzbNqddcy4rD3o=;
	b=5tDK9VcKr6Ui9dXvWSlE2SAqAThBEyhGiLooMfT5ZGX8IL4Sj/Hp4OA2M/QHeCdfs72x
	 MtaR/AwY+GRtS25xSXWoNu/AmdSkj2okzbJjuWQQGWf+0PN848ukyHB8e7jl+r8VtOz8n
	 Dc4ZqEsA/btcyUh7g9dvRUD7Ie1CKy+GsNhj88IzEmUSavUmyoUHjtpYu7uRH+c+8g2AB
	 pV+Nwb7CJGV2C+6v5ATgwHR5A6ihzWnld61orTd05T0Ia+Gs5MbGPji/RvgqaHAdalx8L
	 8BhdIrdEIVZtm12MWEmtn+ilmYmryAFF9owd4vdSeIupODU0JrR8rqd/1qOIC3rsNMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MaYvuy50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635CD606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MaYvuy50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7831F000C4;
	Sat,  2 Jan 2027 13:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798896066;
	bh=Y3MThJoQEoHcn5o1NISeIvdZ4H12MVzbNqddcy4rD3o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MaYvuy50QyU/gz/48KtrE7PCyt9DfkGH0ej53vXtJk3Xu+osxee1R083XOUGexX3+
	 JEb1wPJKNzdBb/Wrjn/O7rIykYZsixJM+wmXUEg2mISmr8i/MmQ6WYYLCeMx0ABcqS
	 68x3vzoCp/YqHA1eLcU6YTjKAsZ0GO/rVsqT8SOBt5d3+aYHCUAj1OFCJNtCCi8v0q
	 NVL1+BB2hBG8TR3JY+qfTUAHX9sualtyLLz0y7EVMh49onaUybIYTX3nhw2FxAOxUU
	 NQajj2vZNSKlhCWH6MJrm4HoIw23+nK/5CYGAhpyM50y+W1DurAfR46s2JZegAYLO4
	 zbPCcNkWO5OHw==
Message-ID: <sashiko-outbox-295449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 6/7] resolve_btfids: Add LoongArch64
 instruction decoder
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>
Cc: bpf@vger.kernel.org
In-Reply-To: <20270102130601.362621-7-dongtai.guo@linux.dev>
References: <20270102130601.362621-1-dongtai.guo@linux.dev>
 <20270102130601.362621-7-dongtai.guo@linux.dev>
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
Date: Sat, 02 Jan 2027 13:21:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] resolve_btfids: LoongArch64 never populates cmp_errnos for
  errno pruning
- [Medium] resolve_btfids: LoongArch64 IS_ERR() branches break
  trap/retry pruning
- [Medium] resolve_btfids: LoongArch64 masked selects drop retval
  tracking
- [Low] bpf: missing EM_LOONGARCH fallback in text_mc_loongarch.c
--

commit c21e9f33b49e17b879616b152c8ad1d2a75419cc
Author: George Guo <guodongtai@kylinos.cn>

resolve_btfids: Add LoongArch64 instruction decoder

This commit adds a LoongArch64 instruction decoder table and unit tests for
resolve_btfids, and enables the LoongArch target in llvm-mc.sh.

> diff --git a/tools/bpf/resolve_btfids/text_mc_loongarch.c b/tools/bpf/res=
olve_btfids/text_mc_loongarch.c
> new file mode 100644
> index 0000000000000..a831b75226e8a
> --- /dev/null
> +++ b/tools/bpf/resolve_btfids/text_mc_loongarch.c

[ ... ]

> +	/* A masked value, or two complementary masks combined by OR */
> +	{ "MASKEQZ",	TEXT_MASK_EQZ, .src =3D 1, .src2 =3D 2 },
> +	{ "MASKNEZ",	TEXT_MASK_NEZ, .src =3D 1, .src2 =3D 2 },
> +	{ "OR",		TEXT_OR_REG, .src =3D 1, .src2 =3D 2 },

[Severity: Medium]
Will branchless masked selects drop return-value tracking on LoongArch64?

In fmodret_scan.c:analyze_func(), collect_call_sites() calls
text_flow_track_retval() before text_flow_solve() rewrites complementary
TEXT_OR_REG sequences into TEXT_SELECT via masked_select().  Because
text_retval.c:simulate_insn() has no cases for TEXT_MASK_EQZ, TEXT_MASK_NEZ,
or TEXT_OR_REG, it clears the destination register from s->retval_regs.

When a caller propagates a callee's error return through maskeqz/masknez/or,
call->retval.returned stays false, which stops transitive pruning in
fmodret_calls.c:prune_callee() and leaves unsafe callees tagged with
bpf_fmodret_retval BTF decl tags.

> +	/* The compares of IS_ERR(): with a register which holds -MAX_ERRNO or =
one less */
> +	{ "SLTU",	TEXT_CMP, .src =3D 1, .src2 =3D 2 },
> +	{ "BLTU",	TEXT_COND_BRANCH, .src =3D 0, .src2 =3D 1 },
> +	{ "BGEU",	TEXT_COND_BRANCH, .src =3D 0, .src2 =3D 1 },

[Severity: Medium]
Can IS_ERR() branches on LoongArch64 still set trap_or_retry and
trap_on_error during return-value tracking?

collect_call_sites() runs text_flow_track_retval() before text_flow_fold()
folds register-constant comparisons.  In text_retval.c:walk_path(), BLTU and
BGEU have insn->cond =3D=3D 0, so both branch directions stay feasible on t=
he
error and RETVAL_ZERO walks.

For SLTU followed by bnez/beqz, simulate_insn() does not handle TEXT_CMP and
clears the destination from s->retval_regs, leaving the branch with
FLAGS_UNKNOWN.  As a result, IS_ERR()-guarded BUG_ON(), WARN_ON(), and retry
loops fail to prune their callees' bpf_fmodret_retval tags.

> +	/* andi $zero, $zero, 0 */
> +	{ "ANDI",	TEXT_OTHER, .nop =3D true, .predicates =3D { ZERO_REG(0) } },
> +	/* beqz, bnez, and blt and bge with the zero register: bltz and bgez */
> +	{ "BEQZ", .cond =3D true, VALUE(EQ) }, { "BNEZ", .cond =3D true, VALUE(=
NE) },
> +	{ "BLT", .cond =3D true, VALUE(LT), .predicates =3D { ZERO_REG(1) } },
> +	{ "BGE", .cond =3D true, VALUE(GE), .predicates =3D { ZERO_REG(1) } },

[Severity: Medium]
Is call->retval.cmp_errnos ever populated on LoongArch64?

text_retval.c:eval_cmp() only records tested errnos from simulate_insn()'s
TEXT_CMP_IMM case, but loongarch_patterns[] has no pattern emitting
TEXT_CMP_IMM or modeling BEQ/BNE or non-zero-immediate ADDI_W/ADDI_D
comparisons, and collect_call_sites() runs before text_flow_fold().

This leaves cmp_errnos empty for every call site, disabling status-errno
pruning in fmodret_calls.c:check_call_site() and breaking the
bpf_testmod_retval_compared selftest where -ENOENT is expected to be pruned.

[ ... ]

> +const struct mc_arch mc_arch =3D {
> +	.arch =3D {
> +		.retval =3D A0,
> +		.args =3D { A0, A1, A2, A3, A4, A5, A6, A7 },
> +		.nr_args =3D 8,
> +		/* LP64: $ra, $a0 to $a7 and $t0 to $t8. $r21 is the percpu base of th=
e kernel */
> +		.caller_saved =3D BIT(RA) | GENMASK(T8, A0),
> +		.stack_pointer =3D BIT(SP),
> +	},
> +	.machine =3D EM_LOONGARCH,

[Severity: Low]
Will this fail to compile on older build hosts whose <elf.h> lacks
EM_LOONGARCH?

EM_LOONGARCH (258) was added in glibc 2.36 and musl 1.2.4, so cross-building
with CONFIG_BPF_FMODRET_SCAN=3Dy on hosts like Ubuntu 22.04 or RHEL 9 fails
with an undeclared identifier error.  Adding an #ifndef EM_LOONGARCH
fallback like tools/objtool/arch/loongarch/include/arch/elf.h avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102130601.3626=
21-1-dongtai.guo@linux.dev?part=3D6
