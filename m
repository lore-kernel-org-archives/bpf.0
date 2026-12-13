Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152385;
	b=NM4SO5kHAzg9cK6DfWiyp2cn51D//G7+q0d9D7pgy1S+eQgpt6M8ZAHcNzUZai/3TD6+
	 SKFebojGd5llkU1iUCCE+ZGrNUlbEOGa+X+6LZ7NaEJ2hFKgqvX7RWMPQp/RTfBa9Bs9z
	 qLK4WB6l9qeXZLtmgLFb8Nr8OmsivY57QPfs1wFhRNzYEt/ooHsBm+eJxSid88Xi7yXd/
	 8NRogJDmZrHOpkLkxAi9Y30INexmUXrro05BOQ9KmFwO5Exj9tvR+BU4eXsxt0HLzGrI5
	 4NP+Wh8JPezczcVHqjeCXK7KWkvp2/FqZzv/zP2z9V8X2QcpBCX8t+ni4ADEbeECahg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q4/YweZw42MskAUFdDaqBZbmCEGM3g5gx50O08IEDjE=;
	b=opilZ6uZaeLiEzTdNp/FvMxqSKkIWejaef8M4o+LqS+2lKyA0plDtfFGUUgR6iX2Hcxj
	 BHtPHseiaZBx7sLt7U6LxdUBjDjv5hcHc+54x2d+Q6D5ur0mFlE+h6kV2qcytqnsYse8n
	 lFhWRpe+bWFyytjEuaG4UYc5M4IuXW3NiNRCrcSoRflLiT8uAXf/fFnkuYT29ijvKqoj6
	 yC2vXsMAemf8Y4D8glLD85C0Wyj6Yxy3Cj4lNhoOXyuy9lu/5Xz2xzLiKAatMto1cPzXB
	 /lwkj5WFsh5Zo27GufSxKe3awX/kn9BSo7S4F3RXsN6xVvQPPbl1BpCnSd9soGLnGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOSNXGCC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A98E606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 08:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOSNXGCC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90D21F00936;
	Sun, 13 Dec 2026 08:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152385;
	bh=q4/YweZw42MskAUFdDaqBZbmCEGM3g5gx50O08IEDjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YOSNXGCC5/mPjQG7anFFr3aZciQmNVMBizjkH4Jy8zSh8YUlZGN/iOVh0758GZ7vp
	 T7sq8iFQZKLrdV5cayBsD8Ra/G3lFmLTzzKOHbvNATtmYW5dS4N1QyGF26EmYmltda
	 pwcyY61yRLNE1+gUYHfluWwHla5ATxGTu6ktzHaMGRVSiBBUAjYDhaD8h6/J37ka9P
	 BVI6tJ8xZ3/I7ksLezQJ4aCKMFxJV6Sz+R5ZwawVj390dN6r/CAQGHcnXTy9TBpFoa
	 u9PFQ4GnH4UPegFDkcKFgnTPeR9on40pam1OLi7Ts+b0RafR0yL8fUaNN35emYFXhB
	 SwGB0+nnbdMPg==
Message-ID: <sashiko-outbox-266507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] LoongArch: BPF: Fit the return value of a prog to the
 return type
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261213084828.176663-1-dongtai.guo@linux.dev>
References: <20261213084828.176663-1-dongtai.guo@linux.dev>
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
Date: Sun, 13 Dec 2026 08:59:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] LoongArch: BPF: emit_narrow_ret() corrupts non-JITed program
  return values
- [Low] LoongArch: BPF: emit_narrow_ret() duplicates sign_extend() on
  struct_ops exit
--

commit b1ef117350e8716fb585d3d6996834d428f2d165
Author: George Guo <guodongtai@kylinos.cn>

LoongArch: BPF: Fit the return value of a prog to the return type

This commit adds emit_narrow_ret() to normalize 1-byte and 2-byte BPF
program return values in a5 and a0 according to the LoongArch psABI
before saving them in the BPF trampoline.

> diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
> index 15af1abb5cb69..79c118b5d9a48 100644
> --- a/arch/loongarch/net/bpf_jit.c
> +++ b/arch/loongarch/net/bpf_jit.c
> @@ -1765,7 +1765,44 @@ static void restore_stk_args(struct jit_ctx *ctx, =
int nr_stk_args, int args_off,
>  	}
>  }
> =20
> +/*
> + * The epilogue of a prog sign-extends a5 from bit 31 into a0. For a boo=
l,
> + * char or short return type, extend a5 and a0 from bit 7 or bit 15 as t=
he
> + * ABI says, and make a bool 0 or 1
> + */
> +static void emit_narrow_ret(struct jit_ctx *ctx, const struct btf_func_m=
odel *m)
> +{
> +	enum loongarch_gpr r0 =3D regmap[BPF_REG_0];
> +
> +	switch (m->ret_size) {
> +	case 1:
> +		if (m->ret_flags & BTF_FMODEL_SIGNED_ARG) {
> +			emit_insn(ctx, extwb, r0, r0);
> +		} else {
> +			emit_insn(ctx, andi, r0, r0, 0xff);
> +			if (m->ret_flags & BTF_FMODEL_BOOL_RET) {
> +				/* the caller may assume that a bool is 0 or 1 */
> +				emit_insn(ctx, sltui, r0, r0, 1);
> +				emit_insn(ctx, xori, r0, r0, 1);
> +			}
> +		}
> +		break;
> +	case 2:
> +		if (m->ret_flags & BTF_FMODEL_SIGNED_ARG)
> +			emit_insn(ctx, extwh, r0, r0);
> +		else
> +			emit_insn(ctx, bstrpickd, r0, r0, 15, 0);
> +		break;
> +	default:
> +		/* keep a0 as the epilogue set it */
> +		return;
> +	}
> +
> +	move_reg(ctx, LOONGARCH_GPR_A0, r0);
> +}

[Severity: Medium]
Can emit_narrow_ret() corrupt the return value of a non-JITed BPF program?

invoke_bpf_prog() supports interpreted (!p->jited) programs, and
bpf_check_attach_target() only sets jit_required for BPF_MODIFY_RETURN
when ret_size =3D=3D 8, so 1-byte and 2-byte fmod_ret programs can run via
the C interpreter when JIT is disabled or falls back.

Under the LoongArch C ABI, the interpreter returns its result in a0 while
a5 (regmap[BPF_REG_0]) is a caller-saved register holding arbitrary state.
Narrowing a5 and copying it into a0 overwrites the valid return value
with garbage and breaks the fmod_ret skip check.

Since __build_epilogue() already sign-extends the low 32 bits of a5 into
a0 for JITed programs, narrowing a0 and copying it into a5 instead would
preserve interpreted return values as well.

[ ... ]

> @@ -1812,6 +1849,7 @@ static int invoke_bpf_prog(struct jit_ctx *ctx, str=
uct bpf_tramp_image *im,
>  		return ret;
> =20
>  	if (save_ret) {
> +		emit_narrow_ret(ctx, m);
>  		emit_insn(ctx, std, LOONGARCH_GPR_A0, LOONGARCH_GPR_FP, -retval_off);
>  		emit_insn(ctx, std, regmap[BPF_REG_0], LOONGARCH_GPR_FP, -(retval_off =
- 8));
>  	}

[Severity: Low]
Does this duplicate the return-value extension already done by
sign_extend() on the struct_ops exit path?

__arch_prepare_bpf_trampoline() is the only caller of sign_extend(), so
signed char and short struct_ops callbacks now emit extwb or extwh twice,
while sign_extend() silently relies on emit_narrow_ret() having already
zero-extended unsigned 1- and 2-byte values in a5.

Handling ret_size =3D=3D 8 in emit_narrow_ret() as well would leave
-retval_off with the ABI-compliant return value for all sizes and allow
sign_extend() and the is_struct_ops branch at trampoline exit to be
removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213084828.1766=
63-1-dongtai.guo@linux.dev?part=3D1
