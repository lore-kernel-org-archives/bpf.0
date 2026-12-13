Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202606;
	b=Z1UQCxvojK6s/bdjPIsjk/7c0Vy6yuFD5RG6PT5FkFa640ErWOBBE1IUlsJ1k5dvzWmz
	 abjDgK7m5nsNg6cpU9cjXj0M7IRy4idiGaJQmpKryziJjP3ltkRL3sO1qIIYjuVyA/J9j
	 JtrCRFkIopt9FGUgBFm0kxwvs25E8QTRnXobSnc5nvFW/pZ7zYmHPN1ThdrTe3tdMgOJJ
	 nqF2t1A0gYsyZGFV37g7rkKb2ZfH2uII2VnzfGHWDbl/hm8ybBtlyaQ6Qb+P6JkYOO8Pj
	 5DCtGpncPPIATtjf7Txdh41QFwz2Fs43Hxw7QRlWKzh2Pa5GAaub6QacdcH/Yqgoe2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pLmOHhmiNfmPKr8K9ngOGsi6AhyTi3sfw2EvZZkfDaU=;
	b=iWYTofyqnSJUfzItj/o1n5BFK59OBLPLjVBENo5vJJ4M8t58hz9/69phnKk8Bd6VdfXv
	 DJ+tLR8Xh2Ai7bfYKY6/CVZuY2tVRU/z4P1rArl6adnqoJtXLNWtHNIPA5oKaDfkeDuzz
	 DTEDmALZqbTlK1HEoh/eE+JhHzmrHxN04trlRZmmd7DRMqSOqrvgibVchq8NClbKmWvxN
	 e8lkFTCCOBxD6P0m2Vt1MkZHaFvwbDTFFDf9jrfmraW5I4mn420nKXnhbzfKxrsqv/kdi
	 PPwj3MpUodOFwh66EzN98+6I4r39F38FMYsnzDSAnjjkUXOhFWX4lQg81Xf2+uDA14A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/TVYm56";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFCF606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/TVYm56
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17E51F00936;
	Sun, 13 Dec 2026 22:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202605;
	bh=pLmOHhmiNfmPKr8K9ngOGsi6AhyTi3sfw2EvZZkfDaU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=b/TVYm56Ttz8oBjIqHeWUmznKqch/YNCGYemUtsHGB4zR09liHvvjpg8wlBSiA6da
	 hS4gYOHA68FHOnSuC2Pg8WWDhtEnj9i19jyRBbo597Rfi0fLbqXJc0BqOrWvivHpNR
	 K2zPRmxmtMHUJnzkucodtWRT9mXiaeUblpo90Ppy7TZo9rcBs/rAvMph3g+ZvbK3cJ
	 mQpQSMkY2ITKV3o/bR4t1IEFjtPZ+EBFIq/I0S5hpZ5jFL5qFCMx7rea4TC/ATv9x7
	 4b+40YvNG9PINDhN4hU2ERLPcNYFjV4U6eKCP/F9UgLUN7nNvZNQ2y1ovhjeKYZZmK
	 ndKASUXXy+DUw==
Message-ID: <sashiko-outbox-267388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 17/22] resolve_btfids: Untag functions that are
 not expected to fail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-18-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-18-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:56:45 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] bpf: inverted lattice in merge_state() and simulate_insn()
  for RETVAL_ZERO
- [Medium] bpf: loop back-edge to call_idx clobbers retval in
  walk_path() zero pass
- [Medium] resolve_btfids: trap_idx sentinel 0 collides with valid
  instruction index 0
- [Low] bpf: is_cfi_trap() misclassifies WARN calls and non-adjacent
  subfunction traps
--

commit b5c66ff2529b52e34695256e3b605bc40c740ff3
Author: Alexei Starovoitov <ast@kernel.org>

resolve_btfids: Untag functions that are not expected to fail

This commit adds two heuristics to untag functions whose return type is
unsigned or whose error path reaches a WARN() that cannot fire when the
function returns zero.

> diff --git a/tools/bpf/resolve_btfids/text_retval.c b/tools/bpf/resolve_b=
tfids/text_retval.c
> index 419e546783e51..7e11fe8335773 100644
> --- a/tools/bpf/resolve_btfids/text_retval.c
> +++ b/tools/bpf/resolve_btfids/text_retval.c

[ ... ]

> @@ -25,6 +28,7 @@ struct walk_ctx {
>  	struct path_state *visited;	/* the union of the paths to each instructi=
on */
>  	u32 arg_regs;
>  	u32 call_idx;
> +	u32 trap_idx;		/* first trap reached with the error live, or 0 */
>  };

[Severity: Medium]
Can 0 be a valid trap index in flow->insns[]?

decode_func() sorts a function and its .cold or .__part.* subfunctions by
ascending address and decodes them starting at index 0.  Because
vmlinux.lds.h links .text.split and .text.unlikely before .text, a split
WARN() or BUG() cold block often lands at flow->insns[0].

When walk_path() reaches that trap, w->trap_idx stays 0, so a later trap
can overwrite it or if (w.trap_idx) in text_flow_track_retval() skips the
zero-return pass and leaves the callee tagged.  Initializing trap_idx to
TEXT_NO_INSN would avoid the collision.

[ ... ]

> @@ -103,6 +109,15 @@ static void simulate_insn(struct walk_ctx *w, struct=
 path_state *s, const struct
>  						     s->retval_regs & ~dst_regs;
>  }
> =20
> +/* The trap of a CFI check comes right before the indirect call */
> +static bool is_cfi_trap(const struct text_flow *flow, u32 i)
> +{
> +	const struct text_insn *next =3D &flow->insns[i + 1];
> +
> +	return i + 1 < flow->nr_insns && !next->imm &&
> +	       (next->kind =3D=3D TEXT_CALL || next->kind =3D=3D TEXT_BRANCH);
> +}
> +
>  static void walk_path(struct walk_ctx *w, u32 i, struct path_state s)
>  {
>  	for (; i !=3D TEXT_NO_INSN && merge_state(&w->visited[i], &s);

[Severity: Low]
Can is_cfi_trap() misclassify a real WARN() or BUG() as a CFI trap?

decode() in fmodret_scan.c sets insn->trap on direct TEXT_CALL
instructions to __SCT__WARN_trap, not just inline trap instructions.
Without checking flow->insns[i].kind, a WARN() call immediately followed
by an indirect call or branch is skipped as a CFI trap.

is_cfi_trap() also skips the address check from next_insn(), even though
decode_func() concatenates non-adjacent subfunctions into flow->insns[].
A trap ending one subfunction before an indirect call or branch in the
next is likewise ignored, leaving trap_on_error false and the callee tagged.

> @@ -118,6 +133,8 @@ static void walk_path(struct walk_ctx *w, u32 i, stru=
ct path_state s)
>  			w->use->used =3D true;
>  		if (s.err_branch && (insn->trap || i =3D=3D w->call_idx))
>  			w->use->trap_or_retry =3D true;
> +		if (s.retval_regs && insn->trap && !w->trap_idx && !is_cfi_trap(w->flo=
w, i))
> +			w->trap_idx =3D i;
>  		if (cond_branch)
>  			s.err_branch =3D may_be_true !=3D may_be_false;
>  		simulate_insn(w, &s, insn, may_be_true, may_be_false);

[Severity: Medium]
What happens in the RETVAL_ZERO pass when a loop back-edge returns to
w->call_idx?

In a loop such as:

	for (;;) {
		err =3D bar(o);
		if (!err)
			continue;
		if (o->busy)
			WARN_ON(1);
		break;
	}

the 0-return path branches back to call_idx with s.err_branch set.
Because walk_path() does not stop at or re-seed BIT(flow->arch->retval)
at i =3D=3D w->call_idx, simulate_insn() treats call_idx as an opaque
TEXT_CALL and clears BIT(flow->arch->retval) while keeping RETVAL_ZERO.

Falling through after call_idx then passes merge_state() because
s.err_branch became true, evaluates the check as FLAGS_UNKNOWN, and
reaches w.trap_idx.  That clears trap_on_error and leaves bar() tagged
even though the WARN() cannot fire when bar() returns 0.

> @@ -143,6 +160,15 @@ int text_flow_track_retval(const struct text_flow *f=
low, u32 call_idx, struct te
>  	for (i =3D 0; i < flow->arch->nr_args; i++)
>  		w.arg_regs |=3D BIT(flow->arch->args[i]);
>  	walk_path(&w, text_flow_fallthrough(flow, call_idx), s);
> +	if (w.trap_idx) {
> +		struct text_retval_use unused =3D {};
> +
> +		w.use =3D &unused;
> +		s.retval_regs |=3D RETVAL_ZERO;
> +		memset(w.visited, 0, flow->nr_insns * sizeof(*w.visited));
> +		walk_path(&w, text_flow_fallthrough(flow, call_idx), s);
> +		use->trap_on_error =3D !w.visited[w.trap_idx].retval_regs;
> +	}
>  	free(w.visited);
>  	return 0;
>  }

[Severity: Medium]
Is the merge_state() and simulate_insn() lattice inverted for the
RETVAL_ZERO pass?

In pass 2, a set bit in retval_regs means that register is known to hold
0 (narrowing eval_cmp() to one branch), while a cleared bit means an
unknown value.  merge_state() checks s->retval_regs & ~visited->retval_regs,
so a known-zero state subsumes a wider unknown state.

For example, in:

	err =3D f();
	if (cond)
		err =3D g();
	WARN_ON(err && obj->busy);

if walk_path() visits the join block on the path skipping err =3D g()
first, it records the known-zero bit and skips the WARN().  When the
fall-through path clears that bit and reaches the join block,
merge_state() drops it, falsely setting trap_on_error and untagging f().

TEXT_SELECT and TEXT_SELECT_IMM in simulate_insn() have the same
inversion: when both branches of a conditional select are possible and
only one input holds 0, dst_regs is still marked known-zero, pruning the
non-zero path to w.trap_idx.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D17
