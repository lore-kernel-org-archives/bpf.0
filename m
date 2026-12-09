Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858408;
	b=r58fp+c/g0VBsjz0AzQqJd1vFhaUtEra62OKpUep+Z4uKtgfYAhBXgn0Nid6v9yyM5u6
	 pgbUDHiRVnSwgxB/0K6HxR1c/zA8BDSKetHbSRvUKKDQcNhsrm3AibZSyC3TOiG1majQH
	 tzLYgfonSrQha4CrlrMmwWPBVzdaW5cDZToC8kmNIbyU6Hp1QQ32mX/8mDM9izVt/vlLF
	 MK1/6+hVNcxZMtA35Cy5R2rxQFPhAuD/UqlW14VL0CL2O/76WsFgpFsa4A/7+N4z+IHL0
	 RwllRmsY4xNeoHf7/bn7iJ9c4z6zDEvBAHRMeSWkAKyEI3BzcjHKd+2jdbW9AQCWxhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DmD5lNxjbX86NHMbuyQ0qnakntpb7/lM9ga55MF7hAU=;
	b=NrIZm8ZcK8heVr43jLw1A/q0XA2jKHPjezqgMLzsIvk4drFqxQDTw0lw8k7q8uwudQW6
	 ffpVxLh36kjWqmLelHDXmGUov0En1pS4HyksVrJ326fpy0aUa5CeNvIowC3MIJrXJme7Z
	 2MM2SQSaqpCHFuwAmJp9jDv0LQGAs9Ndc4zoA0K8nEvVPQ4bDixe9Kf4AoTWxszzE8gKs
	 fUh7Mc3YoDqBI3KapC0YsdJv15+Nv1nVZYoqiUdm4m0RyI9TK8lMLV+OaRisSHJ292P66
	 JC6ChXBmIKYZeR/6TprJIDh6dHa7BP2maDq4Lnr7rX5IYzfUCBjZ9Xi7s+TzHL8r7Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8j6xp46;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011A7606A32E
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8j6xp46
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 866631F00A04;
	Wed,  9 Dec 2026 23:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858407;
	bh=DmD5lNxjbX86NHMbuyQ0qnakntpb7/lM9ga55MF7hAU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=h8j6xp46chzbqGO4/+S4z4qD4a93RLt8AToMNhtqUfVGHuLhrF2h58ck6WemXEOyu
	 ZU8edqoRlfp1hk2UC3d3TPzAlvS4kwTYMg9sy06Innm4InOHLkzyx/xXhKmq34RhYu
	 BRCZBo/I4bZiukqn9DKo4x6r0NkS7run664kFsUy4qcz9y6sokqVJZlA2MXnQmDp68
	 LhZ/1EybQ03+bMQ2ai8RNV47VL7EwQ+K3rHwRvJBXxCem6jqCEXpnjZj/aTqGv0/Dj
	 Y/Si7f7tR3ocDp1f1o4c9j0pEHIxseSGHVxxM1bEfCAVJhDjPSDA11UlSq4F98jsKb
	 flGnCJgG46vkQ==
Message-ID: <sashiko-outbox-259862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 2/5] bpf: Let struct_ops programs take
 arguments
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261209225807.3515667-3-alexei.starovoitov@gmail.com>
References: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
 <20261209225807.3515667-3-alexei.starovoitov@gmail.com>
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
Date: Wed, 09 Dec 2026 23:20:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: direct_call bool epilogue overwrites gen_epilogue() and
  allows ctx hooks
- [Medium] bpf: missing NULL check for env->ops->is_valid_access in
  init_main_args()
- [Low] bpf: fix_main_arg() and init_main_args() zero-extend signed
  narrow enums
--

commit 30b972465c08f2f789e6d5a473bc289519a6569c
Author: Alexei Starovoitov <ast@kernel.org>

bpf: Let struct_ops programs take arguments

This commit adds a direct_call flag to struct bpf_struct_ops so that
struct_ops programs can receive member arguments directly as C functions
instead of through a trampoline ctx array, updating the verifier and
fixups to initialize, extend, and mask those arguments and bool return
values.

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> index 29942f0fc6a2d..82eb9185c3a8e 100644
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

> @@ -1774,6 +1774,37 @@ static int arena_member_fixup(struct bpf_verifier_=
env *env, int idx, struct bpf_
>  	return cnt;
>  }
> =20
> +/*
> + * What @reg gets in argument slot @slot of main @prog comes from C code=
, which can leave
> + * garbage above a narrow integer and passes the kernel address of arena=
 memory.
> + */
> +static int fix_main_arg(const struct bpf_prog *prog, u32 slot, u8 reg, s=
truct bpf_insn *buf)
> +{
> +	const struct btf_func_model *m =3D bpf_prog_args(prog);
> +	u32 arg, size;
> +	u8 flags;
> +	int cnt =3D 0;
> +
> +	for (arg =3D 0; arg < m->nr_args && slot >=3D btf_func_model_arg_slots(=
m, arg); arg++)
> +		slot -=3D btf_func_model_arg_slots(m, arg);
> +	if (arg =3D=3D m->nr_args)
> +		return 0;
> +	size =3D m->arg_size[arg];
> +	flags =3D m->arg_flags[arg];
> +
> +	if (flags & BTF_FMODEL_ARENA_ARG) {
> +		if (flags & BTF_FMODEL_NULLABLE_ARG)
> +			buf[cnt++] =3D BPF_JMP_IMM(BPF_JEQ, reg, 0, 1);
> +		buf[cnt++] =3D BPF_ALU32_IMM(BPF_SUB, reg,
> +					   (s32)bpf_arena_get_kern_vm_start(prog->aux->arena));
> +	} else if (size < sizeof(u32)) {
> +		buf[cnt++] =3D flags & BTF_FMODEL_SIGNED_ARG ?
> +			     BPF_MOVSX64_REG(reg, reg, size * 8) :
> +			     BPF_ALU32_IMM(BPF_AND, reg, BIT(size * 8) - 1);
> +	}
> +	return cnt;
> +}

[Severity: Low]
Can this zero-extend a signed 1- or 2-byte enum argument instead of
sign-extending it?

__get_type_fmodel_flags() in kernel/bpf/btf.c only sets
BTF_FMODEL_SIGNED_ARG for btf_type_is_signed_int(t), leaving it unset
for signed BTF_KIND_ENUM types (where btf_type_kflag(t) is set).

For a packed or narrow signed enum, fix_main_arg() masks the register
with 0xff or 0xffff at runtime (turning -1 into 255 or 65535), and
init_main_args() gives it unsigned bounds instead of signed ones.

[ ... ]

> @@ -1878,6 +1921,14 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_e=
nv *env)
>  				epilogue_cnt =3D ops->gen_epilogue(epilogue_buf,
>  						bpf_subprog_main_prog(env, s),
>  						-subprogs[s].stack_depth);
> +			main =3D subprogs[s].main && bpf_prog_has_args(env->prog) ?
> +			       bpf_subprog_main_prog(env, s) : NULL;
> +			/* of a bool the compiler sets only the lowest bit */
> +			if (main && bpf_prog_args(main)->ret_flags & BTF_FMODEL_BOOL_RET) {
> +				epilogue_buf[0] =3D BPF_ALU32_IMM(BPF_AND, BPF_REG_0, 1);
> +				epilogue_buf[1] =3D BPF_EXIT_INSN();
> +				epilogue_cnt =3D 2;
> +			}
>  			s++;
>  		}

[Severity: Medium]
Does this silently overwrite the epilogue generated by
ops->gen_epilogue() when a direct_call member returns bool?

Neither bpf_struct_ops_desc_init() nor check_struct_ops_btf_id() rejects
direct_call struct_ops whose verifier_ops define gen_prologue or
gen_epilogue (such as bpf_qdisc_verifier_ops).

If one is registered, insert_prologue() still runs those ctx-based hooks
(spilling R1 as ARG_PTR_TO_CTX, growing stack_depth, and registering
epilogue kfuncs), and this block then overwrites epilogue_buf and
epilogue_cnt, dropping the hook's cleanup instructions.

Should direct_call reject verifier_ops with gen_prologue or
gen_epilogue, or insert the bool mask before an existing epilogue's
BPF_EXIT_INSN()?

[ ... ]

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 7aaa40917ede9..6f25a6bb97802 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -24559,6 +24561,45 @@ static u64 func_failing_path_budget(struct bpf_v=
erifier_env *env)
>  	return env->failing_path_budget / 2;
>  }
> =20
> +/*
> + * The arguments of a main prog that is called without a trampoline. The=
ir types are
> + * those of loads from the ctx that a trampoline would make of them.
> + */
> +static int init_main_args(struct bpf_verifier_env *env, struct bpf_func_=
state *state)
> +{
> +	const struct btf_func_model *m =3D bpf_prog_args(env->prog);
> +	u32 arg, n, size, slot =3D 0;
> +	struct bpf_reg_state *reg;
> +	int err;
> +
> +	n =3D bpf_in_stack_arg_cnt(subprog_info(env, state->subprogno));
> +	err =3D grow_stack_arg_slots(env, state, n);
> +	if (err)
> +		return err;
> +	for (arg =3D 0; arg < m->nr_args; arg++) {
> +		size =3D m->arg_size[arg];
> +		for (n =3D btf_func_model_arg_slots(m, arg); n; n--, slot++) {
> +			struct bpf_insn_access_aux info =3D { .reg_type =3D SCALAR_VALUE };
> +
> +			if (slot >=3D MAX_BPF_FUNC_REG_ARGS + state->out_stack_arg_cnt ||
> +			    !env->ops->is_valid_access(slot * BPF_REG_SIZE, BPF_REG_SIZE, BPF=
_READ,
> +						       env->prog, &info))
> +				continue;

[Severity: Medium]
Can this cause a NULL pointer dereference if a direct_call struct_ops
leaves verifier_ops->is_valid_access unset?

is_valid_access is optional (for example, bpf_struct_ops_verifier_ops
and dummy_verifier_ops in bpf_test_no_cfi.c leave it NULL), and other
call sites like __check_ctx_access() check env->ops->is_valid_access
before calling it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209225807.3515=
667-1-alexei.starovoitov@gmail.com?part=3D2
