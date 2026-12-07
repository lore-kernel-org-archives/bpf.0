Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614114;
	b=v1/1aMg95e4N6l931pj7TCSEyrH8Izya9CtQGtUcNpOEif9jnaLfEfM6Fh9sem15ELqj
	 GA3wUGFi4xAnV8MgoipicCEywZF1EK/byFlsFBPZrsuNT/ur9piz9FeXxV17Wc3I030UT
	 mOTw59HDvA0rxzzx9Gmrmz0GB8GLwlpp7ZE9+Wt0thH5FJkmG6KdMIQhtyzOx9rJl4Obo
	 bSHn+nBQELY7vVOP3L69rHTXxrqCeYbk6LRKt9CJqOUVd9phgseCKA+AVtLtcDA/K48C/
	 edus+YMao0Qq5F/6xtnGZsSKztIdZ3vGcrtTxXgU5KUouEzui+pGYVchecJ0OSFveGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VjHRXk0yGXPeCpGAq7p5molAn+Y53mrWJdhPfWbZdZs=;
	b=w5qYkydXS8GU0aQBXWgHu/p448EDaaR4MDOwxc16SLJanzx4uOexuCzSzHPkzODEOLY6
	 Uj2SPP9cwwNMIX7+bWTgES2oY7KAgA0PLeNey9I7qkQ2oXfeklzgPyV/qVupc9VJeEUs8
	 lMy3eJ5gAoH9/NLozcA2tWYxLLxyaMeERkHAG2DVwoL6wn0SeFOEGSVaMo+l3KBzOinlU
	 jMvHjKNRaSuLe1jBVs7xhjV3qr9ysYPk+jQikJNgFbrD5jsBdbXzeYEwyC7V2EdiHszV4
	 1oe6jX6sPi8UgSbnteq8d7EL1nuqPHDzfO2Kl3/WyhDCqbbH+JRwX07KO7bGeO5KxYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeDU6Ly2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2318606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeDU6Ly2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75EDA1F00936;
	Mon,  7 Dec 2026 03:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614113;
	bh=VjHRXk0yGXPeCpGAq7p5molAn+Y53mrWJdhPfWbZdZs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NeDU6Ly2BkG+ltCdYo6wMraNHYSF7cmUW/Iruqt+YXLep+aY+xw2vRFo+Paa+szR+
	 2h/2mFRobThhynfbqEh2Gl5vSJ6jvQbh8vfMrDwDT3OOBNpgjKnSIb/KbY5ecKjlFW
	 4gVjQKQsCYpnb3Q8PnHbnB+IYdcLcpeMX9ldigcbIS82OSz9TWvzvWP4Khc76f8wgh
	 ASI24MiDlYAzP8TU7cr7DaatSS5CRuZQVqj+bHarGGdJxETw9y62ItDhkUNp+7nrXn
	 wUAJ1Kh/LS2VRb3bWaxvow1T/KH0gaQGtsYWRk46I6ckQ4z1FxHJcWGyHZLyrsb/az
	 0nBlefuZbp3gQ==
Message-ID: <sashiko-outbox-253215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/7] bpf: Load the arena base once per
 invocation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261207030454.1522917-2-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
 <20261207030454.1522917-2-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:28:33 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: bpf_prog_sets_arena_base() sets base in arena-free
  entries and callbacks
- [Medium] bpf: jit_subprogs() excludes inlined bpf_loop callbacks via
  raw addr_taken
--

commit cf8e9aa47a38e8c6cc4af8b6575c7f4c7c0e376c
Author: Alexei Starovoitov <ast@kernel.org>

bpf: Load the arena base once per invocation

This commit adds aux->direct_calls_only and bpf_prog_sets_arena_base() so
x86-64 and arm64 JITs load the arena base register once in entry points and
indirectly called subprogs instead of in every subprog that uses arena
instructions.

[ ... ]

> diff --git a/include/linux/filter.h b/include/linux/filter.h
> index 66dcdc86240fd..05ddcb0b93914 100644
> --- a/include/linux/filter.h
> +++ b/include/linux/filter.h
> @@ -1329,16 +1329,27 @@ static inline unsigned int bpf_prog_size(unsigned=
 int proglen)
>  bool bpf_prog_has_arena_insns(const struct bpf_prog *prog);
> =20
>  /*
> - * Whether a JIT has to set up the arena base for @prog. A program bound=
 to
> + * Whether @prog has insns that need the arena base. A program bound to
>   * an arena need not touch it, libbpf binds the arena of an object to ev=
ery
>   * program in it. The flag caches bpf_prog_has_arena_insns() for the fun=
ction
> - * about to be JITed, see bpf_prog_jit_compile() and jit_subprogs().
> + * about to be JITed, see bpf_prog_jit_compile() and jit_subprogs(). The=
 flag
> + * of aux->main_prog_aux is for all functions of the program.
>   */
>  static inline bool bpf_prog_uses_arena_insns(const struct bpf_prog *prog)
>  {
>  	return prog->aux->uses_arena_insns;
>  }
> =20
> +/*
> + * For JITs that keep the base in a callee saved register. The functions=
 that the kernel
> + * or callx call load it for all that they call. Another prog, a trampol=
ine or a helper
> + * that runs in between preserves it.
> + */
> +static inline bool bpf_prog_sets_arena_base(const struct bpf_prog *prog)
> +{
> +	return prog->aux->main_prog_aux->uses_arena_insns && !prog->aux->direct=
_calls_only;
> +}

[Severity: Medium]
Does checking main_prog_aux->uses_arena_insns cause arena-free entries and
callbacks to save, load, and restore the arena base register?

In a multi-entry program merged by libbpf's bpf_object_load_shared(), every
entry has main set and therefore direct_calls_only false.  A single arena
access in one cold entry sets main_prog_aux->uses_arena_insns for the whole
program.

Every arena-free hot entry, as well as any arena-free callback such as
bpf_for_each_map_elem(), then emits push/movabs/pop r12 on x86-64 and x28
save/load/restore on arm64 on every invocation, partially reverting
a8471eb0747f ("bpf: Set up the arena base only in functions that use it").

Propagating arena usage over the direct call graph, similar to
mark_arena_stack_entries() using bpf_call_graph_mark_callers(), would avoid
charging unrelated entries and callbacks.

[ ... ]

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> index 58238249fce49..29942f0fc6a2d 100644
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c
> @@ -2309,6 +2311,9 @@ static int jit_subprogs(struct bpf_verifier_env *en=
v)
>  		func[i]->aux->arena_stack_size =3D prog->aux->arena_stack_size;
>  		func[i]->aux->arena_stack_entry =3D env->subprog_info[i].arena_stack_e=
ntry;
>  		func[i]->aux->uses_arena_insns =3D bpf_prog_has_arena_insns(func[i]);
> +		/* callx, helpers and kfuncs call nothing but subprogs with addr_taken=
 */
> +		func[i]->aux->direct_calls_only =3D !main && !env->subprog_info[i].add=
r_taken &&
> +						  !env->subprog_info[i].is_exception_cb;

[Severity: Medium]
Should purely inlined bpf_loop() callbacks be excluded from
direct_calls_only because of addr_taken?

Every BPF_PSEUDO_FUNC reference sets subprog_info[i].addr_taken, and
bpf_optimize_bpf_loop() never clears it after rewriting eligible bpf_loop()
calls into direct BPF_CALL_REL instructions.  In an arena-using program, an
inlined bpf_loop() callback therefore gets direct_calls_only =3D=3D false.

An arena-free inlined callback then regresses by saving, reloading, and
restoring r12/x28 on every loop iteration, while an arena-using one misses
the optimization of loading the arena base once per invocation.

Allowing subprogs that satisfy is_inlined_loop_cb(sub) && !sub->via_callx to
be marked direct_calls_only would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207030454.1522=
917-1-alexei.starovoitov@gmail.com?part=3D1
