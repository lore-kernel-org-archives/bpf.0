Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792804;
	b=NFyo5K6pihKGpZQu0VrsfJNEwfiIXOVk/TicCgHse6QLds0bGoZH17Aj6cdV/qT9stY0
	 X/gRLvag7OridvSZYU8+bK8yrAZ0pB4DU9QQ4iyu4Zm+DTXjqNhXI7kYvSb9wkmJ5PRO+
	 rU0mxrpABdB/WESblf5n//y6/lg58WFXxetCrpPqRkjzILOWIr9niRuX4kq19zNDkus7a
	 D4MPdBJkAxOJEp8ZYz3Onbuc/IjjnTLmZaJ5pmaMC0YWMY5LBIodS5Py5q7XA+9tmoJTd
	 CQ1W4NzPgp4ucLBRcZp5Uw735/7d0Bk4sW+uWyETL4NdZQb+/4nPu0xPpqUcuSksMnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ljyRLHtZj0F1yaWaK6iZKQWpnIFuy8y0lakf3GkWjWg=;
	b=dGihJl5++XmyM0oc6krW/SNkutQ3mP+p0AjJ8dB9sxU2R7ViD/eTO7PkUAOPL9As+0AH
	 e6QTL4NPJpSrwFiIDobOd1aRUePCoO6UJP0/g6XptmdAHFyB+8g7VDbBHwwa52noeYkOY
	 XZDTBxQBg6Pnu978A4Qw1L7Gsz1JHFoERAL6I/e4h9TDj/BRTgrickn1TMMpJVsoV0wgV
	 vdNqu2WF4QLLQ/KtMABF1Q9gF0UldG7aavEvXHH1olepXvICQEgX3T0VSjER/TaHSWV9S
	 YXHFUT2J4Xs0rka4889pJHVYBfJquiptHMHBKLXe4rTC+ZU98Q4MReejTxd2JoFDfcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcEUghtz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59516606A32F
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 05:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcEUghtz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69381F0092B;
	Wed,  9 Dec 2026 05:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796792804;
	bh=ljyRLHtZj0F1yaWaK6iZKQWpnIFuy8y0lakf3GkWjWg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jcEUghtzr4FvbyXcTJC9DXrCejFa3W+armwwKyhNoLSInrVrtFklUNW+aDFVst4wP
	 owsj+/Yqj/DzXrjqwWGRV0abDaWc9depbZHoc4srzBER4GmNizqeeDJPS+px2x/6mT
	 Ig3iyliywdfr2HGRgHRPaADHhZRHQP8wKqWnuQpU5/VwuN7o4NKEHGucJrtvNCWpTZ
	 UYTfLdu0SdqPfDdP47JZ2I74UQaKz/GbZmPbefugpP0bBN+eY1YK42DyQ85AMceKtM
	 mfOIG6a2+pG8MNsmxYLEtDIrzTiIy6bIcVLDuS+mu6qUrb7Tc+AEZwXiHPSovAEus9
	 IV0+nwmRK5OFQ==
Message-ID: <sashiko-outbox-258058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/5] bpf: Let struct_ops programs take
 arguments
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261209044212.1251242-3-alexei.starovoitov@gmail.com>
References: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
 <20261209044212.1251242-3-alexei.starovoitov@gmail.com>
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
Date: Wed, 09 Dec 2026 05:06:43 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: direct_call bool epilogue overwrites gen_epilogue() and
  allows ctx hooks
- [Medium] bpf: missing NULL check for env->ops->is_valid_access in
  init_main_args()
- [Low] bpf: fix_main_arg() and init_main_args() zero-extend signed
  narrow enums
--

commit 339cfb1dd6a00f2e27e348193e2eedb68418287e
Author: Alexei Starovoitov <ast@kernel.org>

bpf: Let struct_ops programs take arguments

This commit adds a direct_call flag to struct bpf_struct_ops so struct_ops
programs can be called directly with the member's C arguments instead of a
ctx array from a trampoline.  The verifier initializes the argument
registers from the member's function model and emits fixups for narrow
integer arguments, arena pointers, and bool return values.

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> index 58238249fce49..0baa57e15d422 100644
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

__get_type_size() accepts packed or narrow enums, but
__get_type_fmodel_flags() in kernel/bpf/btf.c only checks
btf_type_is_signed_int() and leaves BTF_FMODEL_SIGNED_ARG unset for
signed BTF_KIND_ENUM.  For such an argument, fix_main_arg() masks it
with BPF_AND and init_main_args() sets unsigned bounds, turning negative
values like -1 into 255 or 65535 and breaking signed comparisons.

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
Does this silently discard the epilogue from ops->gen_epilogue() when a
direct_call struct_ops member returns bool?

Neither bpf_struct_ops_desc_init() nor check_struct_ops_btf_id() rejects
verifier_ops with gen_prologue or gen_epilogue (such as
bpf_qdisc_verifier_ops) on a direct_call struct_ops.  insert_prologue()
still runs those hooks, spilling R1 as ARG_PTR_TO_CTX and letting
gen_prologue() treat R1 as ctx or clobber R2-R5, and then the
BTF_FMODEL_BOOL_RET block here overwrites epilogue_buf and epilogue_cnt.

Should direct_call struct_ops reject gen_prologue and gen_epilogue, or
chain the bool mask before an existing epilogue's BPF_EXIT_INSN()?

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
> +			reg =3D get_func_arg_reg(state, state->regs, slot);
> +			mark_ctx_reg(env, reg, &info);
> +			/* See fix_main_arg() */
> +			if (size >=3D sizeof(u32))
> +				continue;
> +			if (m->arg_flags[arg] & BTF_FMODEL_SIGNED_ARG)
> +				reg_set_srange64(reg, -BIT(size * 8 - 1), BIT(size * 8 - 1) - 1);
> +			else
> +				reg_set_urange64(reg, 0, BIT(size * 8) - 1);
> +			reg_bounds_sync(reg);
> +		}
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can this trigger a NULL pointer dereference if a direct_call struct_ops
leaves verifier_ops->is_valid_access unset?

Other verifier callers such as __check_ctx_access() guard
env->ops->is_valid_access before calling it, and existing verifier_ops
like bpf_struct_ops_verifier_ops leave it NULL.  If a direct_call
struct_ops does the same for a member with at least one argument,
init_main_args() will oops during verification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209044212.1251=
242-1-alexei.starovoitov@gmail.com?part=3D2
