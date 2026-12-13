Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201967;
	b=kD2gjt4Vwsr3q8DHlGrq61E4FIkZgQBxm1dtJgk5ZIk4GX5Z2UQeNwvOPdEYZFRSJEIm
	 8Fha1rnqMXjHU9+iytyJYNpe85dP6wDy/FC0kk/rrMdEptNT+xQqUpyTgQeJ4V7mS4V38
	 zWj36XdZoyx2PFzn1TIqllvyIZrxWCbKGnPDYroT1Tcl1U3nka8aGXcV3uxemN0ONuFic
	 r2i97eg0papKZ6dcbWdc9Dw6a16hdHYhkpzwZibGQgioZHzQCwCt5UYIM2V9NgrdcAvmD
	 FRbC2zmKKpDcBv8hzdAkp+ql5yn/roLMtDZAbqBofgpRvS9pRkxitQlCADsVQVSyLuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fedQJaJtvOtOZ1olLv5KDBIlI0vXpXurtPMMph+4v7A=;
	b=rbiqLaftgzG/f7mn4pawIvZLl4eoThc0g+mZjjO2jADZfRJyhiGOQmgK41RVGJ1bLtK9
	 T9AlHkCnnSMoFsGs354V7SGpjjGsLcUrQ5ATNT8gtt51D0v9+vWCpevBSKTv6glstJtuy
	 +7QEMj0Gg8jNmiU5G1mPmCt9uc4QZFdqJef48g7hZqd/X4/jCwmPAMcBb3F42nYLm1V3A
	 tqVLvhh16ng6HSqe6ydTBQEAQv3aTFACvJos5YoCND2Uu0Mnbm3YC5ra7pXbpHnJpA/bf
	 kdIVQobdu1tGFfkN0k/ac/uEXi85d4COuqhGUlYHfVRjogZpk0K/N2+nSaAfuapFDbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ub0sbikJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97293606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ub0sbikJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EBDC1F00936;
	Sun, 13 Dec 2026 22:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797201967;
	bh=fedQJaJtvOtOZ1olLv5KDBIlI0vXpXurtPMMph+4v7A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ub0sbikJT9VCdXeu09s17ORZjtfeVPZppdibwo/PzPx8ZbqJ7dibnExL/djbt8CJd
	 7SAQ7bxDuMrC6+f9OQyJ2Z9ZZKo8wD6soFykhlQKz5fbr3UVAObyd9sPd0s+8DNH1Q
	 JZQhBvuDxfkNc8JkOYh7UrxXcAo+RB2vri/h67HHx6izU1hPcruOFt33+rbbaWGY9f
	 fwONiuhg7TxVaZUGIuFwgfg/AALvKxGrUSWIlLZHVQxjw34lxwp7pioGbEAmMylvRo
	 GCyrtjhLTmxIAP9FBgRkFApmSW5lEQM+q8GlWIKFLJhqG2F+ascrPt+ylyfSNCZJV2
	 xaS7BMbPjJtuw==
Message-ID: <sashiko-outbox-267369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 09/22] resolve_btfids: Treat a store through an
 argument as a side effect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-10-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-10-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:46:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: arm64 STPWi/STPXi patterns corrupt simulate_insn() spill
  tracking
--

commit b1a61069dae4df7af67ba6f1fd2385b704fe0a26
Author: Alexei Starovoitov <ast@kernel.org>

resolve_btfids: Treat a store through an argument as a side effect

This commit marks stores through pointers based on function arguments as
side effects in analyze_func(), and adds store address patterns for arm64
and x86.

> diff --git a/tools/bpf/resolve_btfids/text_mc_arm64.c b/tools/bpf/resolve=
_btfids/text_mc_arm64.c
> index b0fee78c48073..a7c772c4a6ca0 100644
> --- a/tools/bpf/resolve_btfids/text_mc_arm64.c
> +++ b/tools/bpf/resolve_btfids/text_mc_arm64.c
> @@ -38,6 +38,8 @@ static const struct mc_pattern arm64_patterns[] =3D {
>  	{ "LDRWui", ADDRESS(1, 2, 4) }, { "LDRXui", ADDRESS(1, 2, 8) },
>  	{ "STRWui", ADDRESS(1, 2, 4) }, { "STRXui", ADDRESS(1, 2, 8) },
>  	WX("LDUR", "i", ADDRESS(1, 2, 1)), WX("STUR", "i", ADDRESS(1, 2, 1)),
> +	{ "STRBBui", ADDRESS(1, 2, 1) }, { "STRHHui", ADDRESS(1, 2, 2) },
> +	{ "STPWi", ADDRESS(2, 3, 4) }, { "STPXi", ADDRESS(2, 3, 8) },

[Severity: Medium]
Can adding STPWi and STPXi to arm64_patterns corrupt return-value spill
tracking in simulate_insn()?

STPWi and STPXi write two registers (Rt1 at [Rn, #off] and Rt2 at
[Rn, #off + 4] or [Rn, #off + 8]), and uses_of() puts both in insn->uses.
However, analyze_func() -> collect_call_sites() -> simulate_insn() assumes
every insn->store writes a single register to a single slot at (base, off):

tools/bpf/resolve_btfids/text_retval.c:simulate_insn() {
    ...
	if (insn->store && insn->base && s->retval_regs & uses & ~insn->base)
		s->last_store =3D insn;
	if (s->last_store && insn->base =3D=3D s->last_store->base &&
	    insn->off =3D=3D s->last_store->off) {
		src_regs =3D insn->load ? MEM_SLOT : uses & ~insn->base;
		dst_regs =3D insn->store ? MEM_SLOT : dst_regs;
	}
    ...
}

When stp spills a tracked return value in Rt2 alongside an unrelated Rt1,
simulate_insn() binds s->last_store to (Rn, off) and sets MEM_SLOT.  A
later load from [Rn, #off] then taints the unrelated value as the return
value, which can produce wrong bpf_fmodret_retval tags on arm64 builds.

Reloading the actual return value from [Rn, #off + 4] or [Rn, #off + 8]
also misses s->last_store and drops spill tracking.  Conversely, an stp at
[Rn, #off] that overwrites a return value previously spilled to
[Rn, #off + 4] or [Rn, #off + 8] fails to clear MEM_SLOT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D9
