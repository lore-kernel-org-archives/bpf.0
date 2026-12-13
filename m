Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201983;
	b=WFxwGA30iQ5QpHojqoUqyFuEn1gZpdWPRa8ZjlzWorBgZ1OW3dXPjhIbkQtOa5JLgEN2
	 x46kxC0F7MBI+PjNHNj5QE5UDrujIqPXrjE2ulbuq1/89eSj4DKWsmN+fbpqqK72S/+Up
	 sgNPJKizkkoDFG8lSwcLxFyTrXv9GafXGcPJDfBCTYZdCr+2qKW4rKpqmrZ7Pl4tvlZkD
	 YCIrJoBtqo/2UMIG7pKejd6+gAChVRLQuYpEFW6/SzLcLrL3l5j1/tg8vap8kxQmdtC5x
	 cRdvJuW47330VgiMaemixdUo2jhIZoO4mFkYY8jdgU8tHgSzcNKorh7gyDgcBt2n9gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HUFvY69UKOmhcCrzAlgJ0Hw9kpXnI0peuvKfp36rQTI=;
	b=pKkjgDMzvmyX2awCjSab3vGxJqd1jX5T/0jHgAETNSgGdlATMPBm3JXM8YwpJsy5G3Uu
	 V4nZ+JrvEeyEee+cdva3RnBP7EGRgpxIGDqkll2NIIx6fSEOMoGvl7ud9sKxWBkyNpd98
	 gZWu2VCtZF87Ih8HjYQfcgOnmzpl62wJHNoTGG013CGviUacWR8Bp84M8OO2SU8wRFqKb
	 xkp9UtVUyehtKKv7a+82pMbb35UbhiqK3olm3xqCj7twcUemDm4+IuQyqAk0zKRGiPHap
	 df+GFWLZncsfRZbAlfwyi/3XUPlCVQBzGaoOESU1WQRwWJzj8LObOb9TACTqHPjNYeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzZAS0OF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B00606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzZAS0OF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7AF1F00936;
	Sun, 13 Dec 2026 22:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797201983;
	bh=HUFvY69UKOmhcCrzAlgJ0Hw9kpXnI0peuvKfp36rQTI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hzZAS0OF95v2gurUu8i9SZ/Cjocx8NIFGkMGH46tiIgUN4MgMoIOR3uIx1KUK2q+E
	 oHqaCGazcaMvUMRPmDGYOc3kIuP8FLmVWE4bTO67Jjt/rVe6H2xdXKRbsZCS/TaMt/
	 FDvpL61jc6NmkYpvEH7O3CgWbhFuO9FkxrSYQqTaCitvpt9jQdWzRyXERPXjln1BBc
	 LIFUFsP0d0Goiey1oiDRJl6xHo949Kzwu/dngSL6ZcAdwFeEeln/jOaMpekwtBGyd7
	 MtdM+hJWek7JZYpw7Qegrk0Ctwk4QXVqpE83gdnj2CaE9l5c3Zui7AwaHJZm/3lBCU
	 8OXEeWbdlkSZw==
Message-ID: <sashiko-outbox-267370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 03/22] resolve_btfids: Decode compares and
 conditions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-4-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-4-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:46:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] bpf: resolve_btfids sets_flags ignores unmodeled opcodes and
  arm64 MSR
- [Low] bpf: resolve_btfids decode() sets bogus cond for zero-reg
  CBZ/TBZ and CSEL
--

commit 430eb43e676377a492af7bb2d763b9a02081cfb5
Author: Alexei Starovoitov <ast@kernel.org>

resolve_btfids: Decode compares and conditions

This patch extends the resolve_btfids instruction decoder to record which
instructions modify processor flags and which comparison outcomes satisfy
conditional branches and selects on x86-64 and arm64.

> diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btf=
ids/text_mc.cpp
> index cb55cca07a6ed..a0623117d6dc8 100644
> --- a/tools/bpf/resolve_btfids/text_mc.cpp
> +++ b/tools/bpf/resolve_btfids/text_mc.cpp

[ ... ]

> @@ -199,6 +201,7 @@ bool read_opcodes()
>  				o.implicit_use =3D r;
>  		for (MCPhysReg r : desc.implicit_uses())
>  			o.implicit_uses |=3D d.regs[r].mask;
> +		o.sets_flags =3D desc.hasImplicitDefOfPhysReg(d.flags) || desc.isCall(=
);
>  		/* defs_of() does not look for the last two */
>  		o.unmodeled =3D desc.hasUnmodeledSideEffects() || desc.hasOptionalDef(=
) ||
>  			      desc.variadicOpsAreDefs();

[Severity: Low]
Should o.sets_flags also be set when o.unmodeled remains true?

Unlike defs_of() and uses_of(), decode() does not treat o.unmodeled
conservatively for flags.  Unmodeled instructions without an LLVM implicit
def of the flags register (such as x86 syscall or arm64 hvc) report
sets_flags =3D false, letting stale compare flags survive across them.

Separately, arm64_patterns marks MRS and MSR as TEXT_OTHER, clearing
o.unmodeled even though msr nzcv and mrs rndr modify NZCV without an LLVM
implicit def.

[ ... ]

> @@ -383,6 +402,8 @@ int decode(const void *code, unsigned int len, u64 ad=
dr, text_insn *ti)
>  	ti->defs =3D defs_of(inst, o);
>  	ti->uses =3D uses_of(inst, o);
>  	ti->load =3D d.MII->get(inst.getOpcode()).mayLoad();
> +	ti->sets_flags =3D o.sets_flags;
> +	ti->cond =3D cond_of(inst, o);
>  	for (const mc_pattern *pattern : o.patterns) {
>  		if (match(inst, o, *pattern, ti)) {
>  			if (ti->kind !=3D TEXT_CMP_IMM)

[Severity: Low]
Can decode() leave a bogus non-zero ti->cond on unmatched csel and
zero-register arm64 branches?

Because ti->cond is assigned before match() runs, an unmatched csel (such
as csel x0, xzr, xzr, eq) falls through as TEXT_OTHER with ti->cond still
set, violating the text_insn.h contract that cond applies only to branches
and selects.

Similarly, for arm64 cbz/cbnz/tbz/tbnz with wzr or xzr, uses_of() returns 0
while cond_of() still returns a condition, making the instruction look like
a flag-reading branch instead of a compare with 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D3
