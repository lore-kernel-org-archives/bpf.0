Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529830;
	b=vV8BE++Nk1+9nEGijbBt21mGiINzo5We9l/cGB6VQzKGJXoNYMSJdeP1hubboKyz4U2Y
	 9tyEgxpDCsVYEkVEa2S9kRN5peB0/bcgRYA9Ak5xuwx/5Xuv/AiAkpVpTTKpKqTzu9Fnm
	 tB+7koQMnMNlJhovWlNW4IIJhhmkhv8/Yf3nLgqYJ2s6Gd7xvLjegyqHN5Rs5t85aRGcr
	 EGee7G/+NWjWuFEG+iy1ZaNKlhTo+32BisP3xnq+ULrKmg22C5gFVwyfmSdzInoz1Q8LQ
	 NTtLS1Q+hV+eSFXZBnUewrBPlLBKf1dcBdDBL2ju7Lh3+7GFnGPBGU4fKZ7NlYbt+Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nCPuF9L5a9cdwwcBfliwxlmtAg7TrYIwFm/r/hS2KE8=;
	b=ei8jx9NRbpCnOh18EyiUNAKVyFbgenlIBlCRCCoWeWUA+szjOD4Hm2dmeiMuHjCJhbyV
	 L6pmL75iy8QpKT1+oCAUkgNA1ebnyc207VWi2nCGjNupgzxltKvLmKSTmcZQ8+GHudOvr
	 i4OYyFK9jXqHBRTxhKETrYrsqlz+dTnpq/O7gs7lOjt1z5+BzX2/Cg1AZ0nMzLYLZQcNV
	 2gD9SM88VVpX/15B9X0LFCFh+2QEMQCzc5zIfoV5QR/zhkosWQyRtCpnN+1gn90y+gULg
	 oK/mwwJN80cIpbBCd3WlhxMktgj2jy2K99uo7nsTKhweedrBLjv9ACYv9RmuDCk/4Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQ7UE1oj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5220606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQ7UE1oj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 801701F000D9;
	Thu, 17 Dec 2026 17:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529830;
	bh=nCPuF9L5a9cdwwcBfliwxlmtAg7TrYIwFm/r/hS2KE8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eQ7UE1ojQH64/bQd08CGIXjHx6EFX3TpiUpckCrHR+J3VRVG+RG+/wcZ00rKb9RzS
	 Rna9xO+rl6IZAMCsZ86jybO+90KTx0Wv6IoEepVLkOU3A3iKEgVKY2jSLvysCpRNTW
	 BmkFzP9pzFaDA29G1DEenpdiMm8urEfG9WDUFoCVl+h/xXBi7wqdFACgDAmWAKx0Km
	 hnkErOlrP+X1w/Wj6dQy2PUSZ5EAG8vCiTbG913dqbZ1D4/uwUX4KqD+Z+WFFAfkYm
	 hFf3zbrGwgIzcCfO20topLQLT6OySJdyeRONSom0giX/7L2NOe76XvxT8a/z5uWQ/G
	 TH0ncLCibbuEw==
Message-ID: <sashiko-outbox-275823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 34/36] selftests/bpf: Test typed arena casts
 and registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <c06c0ee3942d8e6833abe05cd67680b59a529e41.1797527076.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <c06c0ee3942d8e6833abe05cd67680b59a529e41.1797527076.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:50:30 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/bpf: missing __skip_without_arena in
  verifier_typed_arena.c
- [Low] selftests/bpf: cross-object typed_arena_setup() call breaks
  permissive builds
- [Low] selftests/bpf: verifier_typed_arena fails __xlated under
  bpf_jit_harden=3D2
- [Low] selftests/bpf: broken __xlated u64/r1 checks under builtin
  arena_type_cast
--

commit be0d91c6f9816d7b5c378a40e13b1cfaab524a44
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

selftests/bpf: Test typed arena casts and registration

This commit adds a temporary bpf_arena_type_cast() macro and section handler
for compilers without the builtin, along with BPF selftests covering typed
arena registration and verifier cast rules.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/te=
sting/selftests/bpf/prog_tests/verifier.c
> index 2a96a3fb6e62e..a31670fb3b4e4 100644
> --- a/tools/testing/selftests/bpf/prog_tests/verifier.c
> +++ b/tools/testing/selftests/bpf/prog_tests/verifier.c
[ ... ]
> @@ -413,6 +415,12 @@ void test_verifier_subreg(void)               { RUN(=
verifier_subreg); }
>  void test_verifier_tailcall(void)             { RUN(verifier_tailcall); }
>  void test_verifier_tailcall_jit(void)         { RUN(verifier_tailcall_ji=
t); }
>  void test_verifier_trip_count(void)           { RUN(verifier_trip_count)=
; }
> +void serial_test_verifier_typed_arena(void)
> +{
> +	if (typed_arena_setup())

[Severity: Low]
Does calling typed_arena_setup() from verifier.c break permissive
BPF_STRICT_BUILD=3D0 builds?

In Makefile.runner, PERMISSIVE_TESTS skips failed prog_tests/*.test.o builds
and partial-links only the objects that compiled, assuming no strong
cross-object references between test objects.  Because typed_arena_setup() =
is
defined in prog_tests/typed_arena.c, if typed_arena.test.o fails to build a=
nd
is skipped while verifier.test.o succeeds, linking test_progs fails with an
undefined reference to typed_arena_setup().  Moving typed_arena_setup() int=
o a
shared helper in RUNNER_OBJS-test_progs would avoid this.

> +		RUN(verifier_typed_arena);
> +}

[Severity: Low]
Will verifier_typed_arena fail its __xlated checks when
/proc/sys/net/core/bpf_jit_harden is set to 2?

When constant blinding is active, bpf_jit_blind_insn() rewrites the immedia=
te
ANDs (w1 &=3D -32 and w1 &=3D -16) emitted for arena_type_cast into three
instructions using r13, so the __xlated assertions in
cast_lowers_to_mask_and_base() and cast_again_emits_nothing() fail.  Saving
and setting bpf_jit_harden to 0 around RUN(verifier_typed_arena), as
serial_test_verifier_patch_list() does, would prevent this.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/verifier_typed_arena.c b/t=
ools/testing/selftests/bpf/progs/verifier_typed_arena.c
> new file mode 100644
> index 0000000000000..4244fbbba5101
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/verifier_typed_arena.c
> @@ -0,0 +1,306 @@
[ ... ]
> +SEC("typed_arena")
> +__description("a cast keeps the slot index of a 32-byte slot and adds th=
e base of the region")
> +__success __log_level(2)
> +__msg("R{{[0-9]}}=3Dtyped_arena_ptr_other_obj(")
> +__xlated("w1 &=3D -32")
> +__xlated("r13 =3D 0x{{[0-9a-f]+}}")
> +__xlated("r1 +=3D r13")
> +int cast_lowers_to_mask_and_base(void *ctx)
> +{
> +	struct other_obj *obj =3D bpf_arena_type_cast(addr, struct other_obj);
> +
> +	return obj->b;
> +}
> +
> +/*
> + * The second cast gets the start of an object of the same struct, so it=
 is
> + * removed. The builtin casts in place and leaves nothing; with the asm =
of
> + * bpf_experimental.h the move into r1 is followed by the move out of r1.
> + */
> +SEC("typed_arena")
> +__description("a cast of a pointer to the start of an object of the same=
 struct emits nothing")
> +__success
> +__xlated("w1 &=3D -16")
> +__xlated("r13 =3D 0x{{[0-9a-f]+}}")
> +__xlated("r1 +=3D r13")
> +#ifdef __BPF_FEATURE_ARENA_TYPE_CAST
> +__xlated("r0 =3D *(u64 *)(r1 +8)")
> +#else
> +__xlated("...")
> +__xlated("r1 =3D r{{[0-9]}}")
> +__xlated("r{{[0-9]}} =3D r1")
> +#endif
> +int cast_again_emits_nothing(void *ctx)
> +{
> +	struct typed_obj *obj;
> +
> +	obj =3D bpf_arena_type_cast(addr, struct typed_obj);
> +	obj =3D bpf_arena_type_cast(obj, struct typed_obj);
> +	return obj->value;
> +}

[Severity: Low]
Will these __xlated patterns fail once compiled with a clang that defines
__BPF_FEATURE_ARENA_TYPE_CAST?

cast_again_emits_nothing() returns a 32-bit int from the non-volatile __u64
obj->value, so at -O2 LLVM can narrow the load to *(u32 *) rather than
*(u64 *)(r1 +8).  In addition, both tests hardcode w1 and r1, which are only
forced by the inline-asm fallback in bpf_experimental.h; the builtin in
bpf_helpers.h can allocate any register.

[ ... ]

> +SEC("typed_arena")
> +__description("a raw arena pointer casts to the object that its low 32 b=
its select")
> +__success __retval(0)
> +int cast_arena_pointer(void *ctx)
> +{
> +	struct typed_obj *from_ptr, *from_scalar;
> +	void __arena *page;
> +
> +	page =3D bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
> +	if (!page)
> +		return 1;
> +	from_ptr =3D bpf_arena_type_cast((void *)page, struct typed_obj);
> +	from_scalar =3D bpf_arena_type_cast((__u32)(unsigned long)page, struct =
typed_obj);
> +	return from_ptr !=3D from_scalar;
> +}
[ ... ]
> +SEC("typed_arena")
> +__description("a cast to a type without special fields copies a raw aren=
a pointer")
> +__success __retval(0) __log_level(2)
> +__not_msg("typed arena for struct")
> +int cast_plain_copies_arena_pointer(void *ctx)
> +{
> +	struct plain_obj __arena *page;
> +	struct plain_obj *obj;
> +	__u64 *word;
> +
> +	page =3D bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
> +	if (!page)
> +		return 1;
> +	page->value =3D 7;
> +	obj =3D bpf_arena_type_cast((void *)page, struct plain_obj);
> +	word =3D bpf_arena_type_cast((void *)page, __u64);
> +	return obj->value !=3D 7 || *word !=3D 7;
> +}

[Severity: Medium]
Should cast_arena_pointer() and cast_plain_copies_arena_pointer() be annota=
ted
with __skip_without_arena?

When the compiler lacks arena address-space support, __arena falls back to a
btf_type_tag and no addr_space_cast is emitted, so bpf_arena_alloc_pages()
leaves page as a SCALAR_VALUE.  cast_plain_copies_arena_pointer() then fails
verification on page->value =3D 7 with invalid mem access 'scalar' instead =
of
skipping, and cast_arena_pointer() silently passes by casting a scalar rath=
er
than a PTR_TO_ARENA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D34
