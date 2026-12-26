Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293035;
	b=5nGuDdG0s0raqPf9+c3DqyXeaBoYBs4HEtfdtObriFlwW79CYj7DmzlrEXgPJC0yrt80
	 snnF671bXLUZEQ1a+I78js3o9tGHNr8XzhrkcSiogMmcvE0RNR41CAjLf++x/rlmHxQTj
	 DNKEmrerhwfA67/VsqBVQXK8qPQ7/Sidsv8OfGu+7e2chL7LrFXXbxW/Yjd+4GJZSUczg
	 RvUc91N7BuGRaf0Tw1svQ0tTLXe+MDHdUpNpIZhH5cU9ag5F/mE/OLGwSsdffewD3VZfJ
	 fLh0QN2sP3+gCIQlu6kv/U0MjhgEaIhEs9L1+3bXk9b3cxv0Ziac6QfU7SpWISalEyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KYVfzQsNUniEcwRIcdWN1e+su44CGOkl9ZqiJg95uAo=;
	b=uywE1A5nxN1WfnGp8PtqjMe8vk4TDCBqljUyhnITpikfrfnsE47toGFBtOj4lIJdhx8t
	 9+Qv32CT0gY/D2nilTAAihxWX9oREL6XpNHK5alRpNkpsJH9bE/+UcwaSb8JO56+knwAP
	 vcAvfC4Z24VV46X57kQJHmBwhpnKVxp9425faeiOe1mVcJQXZ0ojUKmfH3yagxBn/pKb+
	 giJ91NoDhpzwtkxmbF2UlaK7xwj9dMdvr+Y5t/xPSiYctQsy96xpBrY/XZRgzRH1U+G6w
	 z7WY7+zd3h2ANZDwY0Nest3JsJzSxxdwzDzvVM6OY536mgHFgQO0KER+qkkE9yoF0Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/nD9jbk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D232A606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/nD9jbk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71A3A1F000D9;
	Sat, 26 Dec 2026 13:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293035;
	bh=KYVfzQsNUniEcwRIcdWN1e+su44CGOkl9ZqiJg95uAo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=m/nD9jbkOsb7xSEhLPeJYksakfysswpBeaoscBWG2K1zzOhk8H3dCurB8JwCHHki+
	 Im0wESElnMs22ThVAj86ISlu2KpZ/ag2vH7HxUj4t7bsImTrZLCmdVxAeiFXJkCBJP
	 oe9HSmX33x433PPRhchLIVPbjtC4W8h2cjYrjAL5lgllDsNvR7ZexXKGUWFIhKZfkM
	 N+cuYNtXMhw2Mg75x9SW0AOJj+v03Azg/k8JLJRzuhqYAJFJk+51/XJRGmfYe3FOZo
	 kvU23yQJmt+qW1ZyXEaD3iT8P/6se/n/x7/UCw/qTqNtZ3uKRTFqeachgV2rzGg+ix
	 YbJ5u9WiocVXw==
Message-ID: <sashiko-outbox-288989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 15/15] bpf, docs: Describe the length of the
 packet in the equations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261226132126.95296-16-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
 <20261226132126.95296-16-sebastian@sebastiandrazsky.com>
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
Date: Sat, 26 Dec 2026 13:50:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] bpf: widen_pkt_jmp32() skips pass restart after speculative
  BPF_JMP32
- [Low] bpf, docs: verifier.rst misstates CAP_PERFMON call-size equation
  check
--

commit 1daa8dc5bac09be5acc80f7ea455239ece1d6065
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf, docs: Describe the length of the packet in the equations

This commit updates Documentation/bpf/verifier.rst to document pkt_len,
the search for a bound and its limits, 32-bit jumps on packet pointers,
and the remaining verifier limitations.

> diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.=
rst
> index d6af2f6308b34..9ba08a6b6dd85 100644
> --- a/Documentation/bpf/verifier.rst
> +++ b/Documentation/bpf/verifier.rst

[ ... ]

> @@ -625,8 +646,134 @@ largest size do not have to go together::

[ ... ]

> +Without ``CAP_PERFMON`` the equations bound the size of a call, but not =
the
> +offset of a pointer, and they prove no access to a packet: the CPU can g=
o on
> +behind a jump that it guessed wrong.

[Severity: Low]
Do equations actually bound the size of a call without CAP_PERFMON when
Spectre v1 mitigations are active?

size_at_max_offset() is the only caller of bpf_equations_max_sum(), and
bpf_equations_max_sum() returns S64_MAX unless both the pointer and size
arguments are recorded in eq_env->has_arg_expr.

bpf_equations_before_insn() populates has_arg_expr via bpf_xreg_expr() ->
bpf_find_var_bounds() -> ptr_off_is_tracked(), which returns false for
every pointer register when env->bypass_spec_v1 is false, even for
constant pointer offsets.  Call sizes therefore also fall back to
max_size without CAP_PERFMON.

[ ... ]

> +For the compiler ``__sk_buff->data`` and ``xdp_md->data`` are 32-bit num=
bers. It
> +can compare two of them with a 32-bit jump, and the lower halves of two =
pointers
> +do not have the order of the pointers. The verifier makes it a 64-bit ju=
mp if
> +both registers have packet pointers on every path to the jump.

[Severity: High]
Can widen_pkt_jmp32() (from commit "bpf: Compare packet pointers with a
64-bit jump") widen a BPF_JMP32 in place without re-verifying a
speculative path that already passed through it under 32-bit semantics?

When a speculative state reaches a BPF_JMP32 first, widen_pkt_jmp32()
returns early without setting aux->number_jmp32, while do_check_block()
marks insn_aux->speculative_first and check_cond_jmp_op() verifies that
path as a 32-bit jump.

If a non-speculative path with packet pointers reaches the same
instruction later in the same pass, widen_pkt_jmp32() rewrites insn->code
to 64-bit BPF_JMP without setting env->faults_late:

kernel/bpf/verifier.c:widen_pkt_jmp32() {
	...
	/* If a path has numbers here, repeat the pass and leave the jump as it is=
. */
	env->faults_late |=3D !pkt;
	aux->pkt_jmp =3D pkt;
	insn->code =3D (pkt ? BPF_JMP : BPF_JMP32) | BPF_OP(insn->code) | BPF_X;
	return 0;
}

Because flow_less() orders pending states by callsite weak topological
order before speculative status, a static subprogram verified in caller
frames (for example via a live stack pointer argument) can be checked
first at an earlier speculative callsite with scalars, then at a later
live callsite with packet pointers.

Under Spectre v1 misprediction into the first callsite, the widened
64-bit jump can take a branch that 32-bit verification ruled out.  A
non-CAP_PERFMON loader can use this to trigger a speculative
out-of-bounds kernel memory read, such as via bpf_csum_diff() with no
nospec barrier.

Setting env->faults_late |=3D !pkt || aux->speculative_first; in
widen_pkt_jmp32() would force a pass restart so the earlier speculative
path is re-verified under the widened 64-bit jump.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226132126.9529=
6-1-sebastian@sebastiandrazsky.com?part=3D15
