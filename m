Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529623;
	b=MndIiywuRiykTnbdZ+2tENaIcONgO8P9loIR6fUCskEK94iqofUz39ISowxwjQeiy10o
	 JZQWfD1Pe9UTGg7tw1ln1w4rUzetp9AJoXQGk/0jMXEFhyvizINLPGC3ZoASvDnzM4FLm
	 lhCFAq0ondFNP5xaV+cVpddDeU+CiVZ6NXarbWB7SPzU2D3XiGf8dm24YXIsQsOm9Baw7
	 UgIkHHKAHLRNj7Eqf1OLyg2xSQHU9HV6J0BrEylWtnv4o8w+UGN15xUOYCMWLL+N9DTEV
	 K3/CpMl2hbLt5rH9T7gJn7kZTobT92fZexOGs5cGppbxgYwGlugOkfaSOo1M9S1GY1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tMXqckRxmgwk/sCjwonMf5+kzHghKnKbqHhOoUG/TIc=;
	b=Fon8gZKJ7pyaoFacetvJNj46ZfRmu+WSpx5EJPt1I7IveYgwK0sHa5vaxsELDKBj5SV0
	 kEx9wOY3WeEEAg3mAS1tkbyvc94nSAGegS97yus1U/cruwScswVeT7Q7GIl2NjKS6QRpN
	 JarlnFGLR+ZjTtMR3Iz21clbJoFSJzU3C2+fNT3zP4nPp0BY3r4GuDYjr6ro2m9iNgFvB
	 NqsZ6OAA02jgjODUmVaMwuYTwhhT/O4UrMHEZjRvpgmIrruU8vMgMPVlK/PnGGY1JMdjB
	 Bp+ogsZAfEovaL3NSsltJZtH0fCf6j/5/2k4Md4P9+VPSfM2kJG0EXXnQpnxsoFpF4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofeL+AvC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4399B606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofeL+AvC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D28C1F000D9;
	Thu, 17 Dec 2026 17:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529623;
	bh=tMXqckRxmgwk/sCjwonMf5+kzHghKnKbqHhOoUG/TIc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ofeL+AvCTMnFLc994yMvFptZ9e4lub4hDOYSsazT17QgnH6CeKSbP8Ii4s3jRw6Dk
	 JL3WSn76njPAjOjfwkDo4wLgZF06SrLIjeoA/NnL71kXlMls4f0LCstNTbnHk+onS/
	 +rcc08mAua4Y6lawqwdO2zt0wMsHIpj6hdELKKPk0c4XTq6u274sL9UW0YqTMFhjIt
	 70sbzraC4muFmy2mD0Nk9BwiMALfpfBGPBS7YetmoWJe3yOx7qSVh0fwKHopZ2uELe
	 BBn629oeS2CqAxC8KoE1onKhgOePko3KyYOeO/62TdoFxm9EilKN812TmoJHH67bmw
	 rlLjC936rQLvg==
Message-ID: <sashiko-outbox-275813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 28/36] bpf: Add the arena_type_cast
 instruction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <19bb4211f81d9bf428a8ec2494e52e71fcf800ce.1797527076.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <19bb4211f81d9bf428a8ec2494e52e71fcf800ce.1797527076.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:47:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: typed_arena_register() repeats uncached
  btf_parse_fields() walks
- [Medium] bpf: release_typed_arenas() triggers N sequential
  synchronize_rcu() calls
- [Low] bpf: check_typed_arena_fields() accepts unsupported
  BPF_KPTR_UNREF fields
--

commit c6c7291fb14d15f569bd3b60f27371de54ee9e10
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Add the arena_type_cast instruction

This commit adds the BPF_ARENA_TYPE_CAST instruction to cast a scalar or
arena pointer into a typed arena pointer, registering a typed arena for
structs with special fields and lowering casts that need masking.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 7ee81a1609c9f..3734701b16ffa 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -19302,6 +19302,175 @@ static int check_addr_space_cast(struct bpf_ver=
ifier_env *env, struct bpf_insn *
>  	return 0;
>  }
> =20
> +/* Check that a typed arena can hold the special fields of the struct. */
> +static int check_typed_arena_fields(struct bpf_verifier_env *env, const =
char *tname,
> +				    const struct btf_record *record)
> +{
> +	u32 i;
> +
> +	for (i =3D 0; i < record->cnt; i++) {
> +		const struct btf_field *field =3D &record->fields[i];

[ ... ]

> +		if (!(field->type & BPF_KPTR)) {
> +			verbose(env, "%s in struct %s is not supported in a typed arena\n",
> +				btf_field_type_name(field->type), tname);
> +			return -EOPNOTSUPP;
> +		}
> +	}
> +	return 0;
> +}

[Severity: Low]
Should this check BPF_KPTR_REF | BPF_KPTR_PERCPU instead of BPF_KPTR?

BPF_KPTR includes BPF_KPTR_UNREF, so a struct with a __kptr_untrusted field
registers a 4 GiB typed arena.  Every verifier access path for typed arena
pointers rejects BPF_KPTR_UNREF with -EACCES, so rejecting it here with
-EOPNOTSUPP would avoid allocating an unusable typed arena.

[ ... ]

> +static struct bpf_typed_arena *typed_arena_register(struct bpf_verifier_=
env *env, u32 btf_id)
> +{

[ ... ]

> +	ta =3D find_typed_arena(env, btf_id);
> +	if (ta)
> +		return ta;
> +	tname =3D btf_name_by_offset(btf, t->name_off);
> +
> +	record =3D btf_parse_fields(btf, t, BPF_SPIN_LOCK | BPF_RES_SPIN_LOCK |=
 BPF_TIMER | BPF_KPTR |
> +				  BPF_LIST_HEAD | BPF_LIST_NODE | BPF_RB_ROOT | BPF_RB_NODE |
> +				  BPF_REFCOUNT | BPF_WORKQUEUE | BPF_UPTR | BPF_TASK_WORK |
> +				  BPF_RCU_HEAD, t->size);
> +	if (IS_ERR(record)) {
> +		verbose(env, "struct %s has invalid special fields\n", tname);
> +		return ERR_CAST(record);
> +	}
> +	if (!record)
> +		return NULL;

[Severity: Medium]
Can this repeat the full btf_parse_fields() walk on every verifier visit to
a cast of a plain struct?

When btf_parse_fields() returns NULL, typed_arena_register() does not cache
the negative result.  Because check_arena_type_cast() calls it on every
visit across loops and branches, each visit re-runs btf_find_field() and
its kvrealloc()/kvcalloc() allocations without charging env->cost.

Caching negative lookups in env->typed_arena_index or insn_aux_data would
avoid repeated struct graph walks during BPF_PROG_LOAD.

[ ... ]

> @@ -24731,6 +24909,20 @@ static int resolve_func_ptrs(struct bpf_verifier=
_env *env)
>  	return 0;
>  }
> =20
> +/*
> + * Drop the load's references to its typed arenas, on every exit from
> + * bpf_check(). See bpf_typed_arena_get() for what a successful load lea=
ves.
> + */
> +static void release_typed_arenas(struct bpf_verifier_env *env, bool succ=
ess)
> +{
> +	u32 i;
> +
> +	for (i =3D 0; i < env->typed_arena_cnt; i++)
> +		bpf_typed_arena_put(bpf_prog_arena(env->prog), env->typed_arenas[i], s=
uccess);
> +	kvfree(env->typed_arenas);
> +	kvfree(env->typed_arena_index.slots);
> +}

[Severity: Medium]
Does this loop trigger N sequential synchronize_rcu() calls when program
load fails?

When success is false and r->loads drops to zero, bpf_typed_arena_put()
calls arena_unpublish() and synchronize_rcu() per typed arena.  A failed
BPF_PROG_LOAD with many new typed arenas stalls for N grace periods instead
of batching behind one synchronize_rcu() like typed_arenas_free() does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D28
