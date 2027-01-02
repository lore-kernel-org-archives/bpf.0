Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895834;
	b=DvlFDFvamuZbxkLTowwdfBZZgcscDtZB8BpzuDpBw+BxNgZ82WU3DWY7ZV/uL4q5duou
	 nmkkC7mvs5RpT37f/FvynRCP8bYNjD57SMaT0MEp0EhhTOLpAzw0pDP03gC9U04nhG2hG
	 QSQ/KW9av1fG3phdQAN22d7xqTg9fRW0/4azkuylyB4BvG/bnYO0L5xaTpgSMwLqNeSfw
	 8oby0ANvEHKoxpvZ3+TGlDqaD/35y83QotkCFiuFjUwqufjR7teLgVkZOpC0x2RmuT4f4
	 UlNH2t+Vk+CC9RbjKzKv+5av7qyckhQzj6A08GRcO4RIq3Ju2RxfiNpf2DKcT2FUozg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895834;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YjfXv2kqxdeGKNSAL1d3TZXwzdcCVRgqRIzMG57eyX8=;
	b=Kw7HTfU/yJyk6npHS7TEc4qDlbU6ZMXfSP/oSi9ekplL2fLogisY/7VREX6/lr4AizCm
	 ax/WhM0y1bIJmUCKLFE8M+bl6m2Qa2dU2K1HbCSrqsD3gzZlbYq3rO5a8LFr1s0wvjePo
	 Sk4AvoRmEgrvE3GJULVkJEkoBeuBvf5krwLi70sElXeq5PAH7yCqLdIjbgGsheBG0qbPW
	 9iO7taYv219/5pSej1epdiVIJtDUmyrJw3gz0CuOrNYZ8Is5gEbqfcOONUg6wzquLKwol
	 iS7k/XQvlnpDASsLy911hX1FQcBXrG4MO8DB6laz/zwWHaabSSIi8OYAi1+c4spUFkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYYUng9J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BEF606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYYUng9J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCB41F000C4;
	Sat,  2 Jan 2027 13:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895833;
	bh=YjfXv2kqxdeGKNSAL1d3TZXwzdcCVRgqRIzMG57eyX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HYYUng9JwyIelJ1fZphdNmFPbFoklyMTOgtPj3PNW8sopb0Egzue2+bhGnltlR1+J
	 qTT4ihnQSeajFuNLnZ+y+ILP9PqyG0UpKQkN56GnIlw4yejg8l+3i3hGGpBDyuI8Cw
	 gXoqLUyboKXvrJ6h8IfivKOjlgBbS8LPxoh8Ruh2o0PZ5pniI+qEvzdt6ikGG89O2m
	 y5kidT/9Rt0hDx5S6yFNovb2gDwVALR0Ycyc+ooSzBlcOCEq9SCMblmMiBrc2DmlD7
	 +D+lZ8qPSMXhEl/agLh5LFtsYrynTkHHzb4RANpMwPgKEh/Oh36h3D9phSMUqGhHRF
	 Bn0+m2w6HN1Pw==
Message-ID: <sashiko-outbox-295446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 3/7] resolve_btfids: Fold complementary
 masked selects
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>
Cc: bpf@vger.kernel.org
In-Reply-To: <20270102130601.362621-4-dongtai.guo@linux.dev>
References: <20270102130601.362621-1-dongtai.guo@linux.dev>
 <20270102130601.362621-4-dongtai.guo@linux.dev>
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
Date: Sat, 02 Jan 2027 13:17:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: resolve_btfids drops callee retval across mask and
  masked-select insns
--

commit f3ee7f28997c7845b24287a28d2d1bfa5eb875fe
Author: George Guo <guodongtai@kylinos.cn>

resolve_btfids: Fold complementary masked selects

This commit adds TEXT_MASK_EQZ, TEXT_MASK_NEZ, and TEXT_OR_REG
instruction kinds and folds complementary masked-select sequences into
TEXT_SELECT inside text_flow_solve().

> diff --git a/tools/bpf/resolve_btfids/text_flow.c b/tools/bpf/resolve_btf=
ids/text_flow.c
> index cadd12d43113e..01fc1d7d0b036 100644
> --- a/tools/bpf/resolve_btfids/text_flow.c
> +++ b/tools/bpf/resolve_btfids/text_flow.c

[ ... ]

> @@ -318,6 +356,9 @@ void text_flow_solve(struct text_flow *flow)
>  	u32 i;
> =20
>  	memset(flow->facts, 0, flow->nr_insns * sizeof(*flow->facts));
> +	for (i =3D 0; i < flow->nr_insns; i++)
> +		if (flow->insns[i].kind =3D=3D TEXT_OR_REG && masked_select(flow, i))
> +			flow->insns[i].kind =3D TEXT_SELECT;
>  	/* Where do the pointers go? A call which gets none is not an effect. T=
hen the paths */
>  	solve_forward(flow);
>  	for (i =3D 0; i < flow->nr_insns; i++)

[Severity: Medium]
Does callee return-value tracking in text_retval.c lose track of errors
across TEXT_MASK_EQZ, TEXT_MASK_NEZ, and masked selects?

In fmodret_scan.c:analyze_func(), collect_call_sites() runs
text_flow_track_retval() -> simulate_insn() before text_flow_solve()
folds TEXT_OR_REG into TEXT_SELECT, and text_flow_solve() is skipped
for void or no-entry-nop callers.

In text_retval.c:simulate_insn(), none of the three new kinds have
switch cases, so src_regs stays 0 while dst_regs includes BIT(insn->dst).
For "return cond ? err : -EINVAL", simulate_insn() clears dst from
s->retval_regs instead of propagating it, and marks w->use->used =3D true.

Because s->retval_regs drops the callee error, call.retval.returned stays
false at TEXT_RETURN and later comparisons or traps on it are missed.
fmodret_calls.c:prune_callee() then fails to recursively prune that
callee when the caller is pruned, leaving unsafe errnos in vmlinux BTF.

Folding masked_select() before collect_call_sites() and handling
TEXT_MASK_EQZ and TEXT_MASK_NEZ in simulate_insn() would keep callee
return-value tracking consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102130601.3626=
21-1-dongtai.guo@linux.dev?part=3D3
