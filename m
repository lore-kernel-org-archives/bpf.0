Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119909;
	b=1nQDb7KwlAJDbjMWtV53OBs7nnkr8W+LwJxwCWTRK9yUUuu3g9YFmDTPTEzWzkqYiVlC
	 GrADmRBbSoHSzoCoPolhFbFMvKcC1pWH7K4fh3H1D2YrlrvQiKriUQH787nHhzMZmT6II
	 7HVjO6HL5HGYBDAxURfzqXSzOoL71lbot56Bl9DB2thV0jY8KjKr4u6fMDDQ8liSir2uV
	 CrQ2wJdfqt7fdHghdecZRyCpWR+qtby25oBcl1wvFKPaWpKVcAAF0IzfIEY1iGnKurnfd
	 j0NUb/FCE9snhOxiujLzz38/9jjieBav24abK+vHhFjlGAK9G09Q3B9vrns8MFrpSxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2c5QVdmSToqfOeFyZ5hczdxInFOMye7jx1xZh042Sss=;
	b=LI+YETh5xNtIFGdP9d/02PnTtWSCFUE2wCb+sO/KEBzeHZFY6EEjKBJwhgJzv/IjCgxl
	 aFpLqGiRx3UvuyxDoHHyN58zNb1VFMaYJ6PmrOZndRLlbthUD7LwSiRrzA5IrniRdvjb+
	 G3w9eso5SVw8EV8oojGDqaHDoXdQMId0fRdG9l4OabNkOQ2U6G1uBtoX6jFhaAhlhF7jK
	 rB9TA8Bvfj8jZ/zBhwaC9MTVc31tHr89ue0kXNnRg/kqcYpGUYz7DneCiBNaKJ1XOC69O
	 /4bsEBZwJYHWmSf4I/PcddHHYVX82rfjcDt+KSlcAxlcg2V3hx5aZm0x8hThGKXhZuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcXhCoSf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D484F606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 10:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcXhCoSf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086621F00899;
	Tue,  1 Dec 2026 10:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119909;
	bh=2c5QVdmSToqfOeFyZ5hczdxInFOMye7jx1xZh042Sss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dcXhCoSfJ7YVN/A7+XbL8lTMXWaCbJKZ/LbkNDp0U3Dnjd6npiHUIcqqijm7xUrxA
	 quMnDHIseU+7Nr2u79JkPLKtqCFz2KQZA79keOxgAQp/lazXCQ8UPEzOUBLfesuwrq
	 3xxGrk9Kzo3ToYQ6OQ7A4F1W6wJf8ejTA3pFg4AhsmC47Ke6eIWUqyVKBlopU6AEe3
	 kC7yX1spcu2oPCBzAD2MtVaJO6np7pfrZe3dTZsGsLU0uFMAAHm2mE4SBmFZqULXDo
	 vF0EjWDMh7EqvUsxaLIDYjc+IUjxniWKio5ujJi0wvrnTy+s0dc8ykk0fnrp983y78
	 /qWKdm6wtsHQg==
Message-ID: <sashiko-outbox-243049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/6] LoongArch: BPF: Add support for arena atomics
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261201095106.468000-7-dongtai.guo@linux.dev>
References: <20261201095106.468000-1-dongtai.guo@linux.dev>
 <20261201095106.468000-7-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 10:11:48 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] loongarch: bpf: unhandled ALE fault on unaligned
  BPF_PROBE_ATOMIC in do_ale()
--

commit 816bae6b80f89e3bbb5bce679c6317c6a3a89d2d
Author: George Guo <guodongtai@kylinos.cn>

LoongArch: BPF: Add support for arena atomics

This commit adds LoongArch BPF JIT support for atomic instructions on arena
pointers (BPF_PROBE_ATOMIC), including exception table registration and
amcas.{w/d} emission for arena cmpxchg.

> diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
> index b78d38559598d..abf96ed6cd649 100644
> --- a/arch/loongarch/net/bpf_jit.c
> +++ b/arch/loongarch/net/bpf_jit.c
[ ... ]
> @@ -613,8 +645,23 @@ static int emit_atomic_rmw(const struct bpf_insn *in=
sn, struct jit_ctx *ctx)
>  		return -EINVAL;
>  	}
> =20
> +	/*
> +	 * On arena, the memory access is the last instruction emitted so far.
> +	 * If it faults, clear the register it loads into, as the verifier
> +	 * expects, and resume at the next instruction: zero-extending the
> +	 * cleared register keeps it zero.
> +	 */
> +	if (arena) {
> +		int load_reg =3D bpf_atomic_load_reg(insn);
> +
> +		ret =3D add_exception_handler(insn, ctx, load_reg < 0 ?
> +					    REG_DONT_CLEAR_MARKER : regmap[load_reg]);
> +		if (ret)
> +			return ret;
> +	}

[Severity: High]
Can an unaligned BPF_PROBE_ATOMIC read-modify-write access trigger a kernel
Oops in do_ale() instead of recovering through ex_handler_bpf()?

check_ptr_alignment() returns 0 unconditionally for PTR_TO_ARENA, so the
verifier allows unaligned arena addresses to reach the atomic instructions
emitted by emit_atomic_rmw().  On LoongArch, AM* atomic instructions require
natural alignment and raise EXCCODE_ALE when unaligned.

However, neither do_ale() nor emulate_load_store_insn() consults
fixup_exception(regs) on kernel alignment faults:

arch/loongarch/kernel/traps.c:do_ale() {
	...
#ifndef CONFIG_ARCH_STRICT_ALIGN
	die_if_kernel("Kernel ale access", regs);
	...
}

arch/loongarch/kernel/unaligned.c:emulate_load_store_insn() {
	...
	if (!size)
		goto sigbus;
	...
sigbus:
	die_if_kernel("Unhandled kernel unaligned access", regs);
	...
}

Since AM* opcodes are not emulated in emulate_load_store_insn() (size =3D=
=3D 0),
an unaligned arena atomic RMW faults into die_if_kernel() rather than
invoking the BPF exception table fixup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201095106.4680=
00-1-dongtai.guo@linux.dev?part=3D6
