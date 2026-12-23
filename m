Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003534;
	b=JqQTmz02OG0xhOePNmYlRjOsalFZM0ubXDgAM4Fcy8MqrcTEuEIuCopbSCbD1rz8wZ68
	 cdnLAtsYpLgLdAi5XyZ0SS4fxYelx9EDCtb8ePEondSnl0aEIfttZy1svoZ3rX8F+9fvZ
	 iGBsupM+5tg5HRqzOFEWgki/nShKm9BX0I/za6U7mX4k4r5Jf2ZHPQM6EOlMzZPBnifYt
	 bvBB5SiL397sB7ULJQzM08QHNXtNKz8Z9xMayo+9FI/yscquSq/XbnzvdUf9cvMN7+s8J
	 CSDmgjtGZj5oumm3GZ8xHTTDeTmstfLrZ55ap4kh4MoA0cDLfSQkzGhFP/7FO+kC8Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gy9/SnvQvhIl9ZdeIj5qlv5BT6J5eNs5g1WLZoS44a4=;
	b=mRzTkNNeYWyqObllyNYRgEDjtgvKc4egckBYKMaQXwtMYLfFxgUm/IBEnXaajK55nOOb
	 mHAnAvJR7vEbij2CDfBKssfUcG4EiiMWeSmpK2NwDydLzSl4NLq+l61QBcfWrmMOGJ9j7
	 KurWFA4OUJ+mXTznnojpEMPQU1D5TasLP8bpJ8wgh5A6c9nF0xOoBY0tT0FVCnsHr7irz
	 PCPIL3qzac5pki6vpv/3OvL5YLYZUstpQ6f9MkrfdZ0LKVCBH5wELwAfZSbXWlK3k3q+Q
	 JQB72cDNYOhNiHVkCiLfAiNfszeW29Ltz+5Xtyywi+IKBue1cLrmDiHV45ivybbpPEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTZhHj3T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F67606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTZhHj3T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4F61F000DA;
	Wed, 23 Dec 2026 05:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798003534;
	bh=gy9/SnvQvhIl9ZdeIj5qlv5BT6J5eNs5g1WLZoS44a4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LTZhHj3Tq+Crv2i+R55rkVg54cLWN9EsnyPtgjQeY9O2Vg+g6quwd5a1BMxwj8LxM
	 /jkpj2Mth+IhyEuioQv5WFrdsuX8QUU+vfpT6v6bWtjp+EBVa8KlheCm3gArUvs5W4
	 eePfCeYM3NPvP8rvv/FGqVHCt79zOxkQCj4rHvbdd2km4Edb74ZOD78aSIorctyHwz
	 P4qSW6JkOAJfC/MJoOXhbxCmVtYCk/UXYLBdJ5SbIZYn8lXuOHuRn2HMjbdqOQPrc3
	 XEhcpj/3l/xZSRWf/Oc00ikLTHPHuGVfGA49N3BzJlJAPjsyHw9bJhyeTlk0STtAFe
	 ka7luMOzh9aAA==
Message-ID: <sashiko-outbox-285565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v2 5/6] bpf: Test helper fixups and
 instruction permissions
Reply-To: sashiko-reviews@lists.linux.dev
To: nullKratos <jorgeekratos@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <c410627cf0cc5edbf372ab2c054f80f5e5148ce1.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
 <c410627cf0cc5edbf372ab2c054f80f5e5148ce1.1798001241.git.jorgeekratos@gmail.com>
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
Date: Wed, 23 Dec 2026 05:25:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] bpf: insn_ro_blinding() leaks blinded bpf_prog on KUnit
  assertion abort
- [Low] bpf: __free(bpf_insn_batch) leaks buffer on KUnit assertion
  abort
- [Low] bpf: fixup_env() uses high-order kunit_kzalloc() for
  bpf_verifier_env
--

commit a9c7f9d46ebcce130ed60ab418f5bfaab90a2e84
Author: nullKratos <jorgeekratos@gmail.com>

bpf: Test helper fixups and instruction permissions

This commit adds a KUnit test suite for BPF helper fixups, probe metadata,
patch list limits, and BPF_PROG_INSN_RO instruction page permissions, and
declares kern_sys_bpf() in bpf_verifier.h.

> diff --git a/kernel/bpf/insn_ro_test.c b/kernel/bpf/insn_ro_test.c
> new file mode 100644
> index 0000000000000..7e47af2b53b62
> --- /dev/null
> +++ b/kernel/bpf/insn_ro_test.c
> @@ -0,0 +1,572 @@

[ ... ]

> +static struct bpf_verifier_env *fixup_env(struct kunit *test, const stru=
ct bpf_insn *insns,
> +					  u32 len)
> +{
> +	static const struct bpf_verifier_ops ops =3D { .get_func_proto =3D bpf_=
base_func_proto };
> +	struct bpf_verifier_env *env;
> +
> +	env =3D kunit_kzalloc(test, sizeof(*env), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, env);

[Severity: Low]
Should fixup_env() allocate env with kvzalloc() instead of kunit_kzalloc()?

struct bpf_verifier_env is over 220 KiB due to idmap_scratch, so
kunit_kzalloc() (which calls kmalloc_array() with no vmalloc fallback)
needs an order-6 contiguous allocation on 4 KiB page kernels.  Under
fragmented memory, this can stall in reclaim or fail the test spuriously.

bpf_check() uses kvzalloc_obj() to avoid this; allocating env with
kvzalloc() and freeing it with kvfree() in free_fixup_env() would match.

[ ... ]

> +static void insn_ro_batch(struct kunit *test)
> +{
> +	const struct bpf_insn first =3D BPF_MOV64_IMM(BPF_REG_0, 11);
> +	const struct bpf_insn gap =3D BPF_MOV64_IMM(BPF_REG_0, 23);
> +	const struct bpf_insn last =3D BPF_MOV64_IMM(BPF_REG_0, 37);
> +	struct bpf_insn_batch batch __free(bpf_insn_batch) =3D {};
> +	struct bpf_prog *prog;
> +
> +	alloc_prog(test, 5, true);
> +	prog =3D test->priv;
> +	KUNIT_ASSERT_EQ(test, bpf_prog_queue_insns(prog, &batch, 0, &first, 1),=
 0);
> +	KUNIT_ASSERT_EQ(test, bpf_prog_replace_insn(prog, 1, gap), 0);

[Severity: Low]
Does __free(bpf_insn_batch) leak batch.insns if a KUNIT_ASSERT_* fails?

Once bpf_prog_queue_insns() allocates batch.insns via kvmalloc_array(), a
failing KUNIT_ASSERT_* (including inside expect_sealed()) aborts the test
via kunit_try_catch_throw() -> kthread_exit(0) without unwinding the stack,
so the __free() destructor never runs.

insn_ro_cross_page() has the same issue.  Registering a cleanup callback
with kunit_add_action_or_reset() instead of __free() would free batch.insns
on assertion failure.

[ ... ]

> +	/* Multi-insn replacement and fallback to the original. */
> +	new =3D bpf_jit_blind_constants(NULL, orig);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new);
> +	KUNIT_ASSERT_PTR_NE(test, new, orig);
> +	KUNIT_EXPECT_TRUE(test, new->blinded);
> +	KUNIT_EXPECT_GT(test, new->len, orig->len);
> +	KUNIT_EXPECT_EQ(test, orig->insnsi[0].imm, 7);
> +	expect_sealed(test, new);
> +	expect_sealed(test, orig);
> +	bpf_jit_prog_release_other(orig, new);

[Severity: Low]
Can insn_ro_blinding() leak the blinded bpf_prog image new if
expect_sealed() fails?

bpf_jit_blind_constants() allocates a separate vmalloc-backed struct
bpf_prog for new, and expect_sealed() uses KUNIT_ASSERT_* checks.  If an
assertion fails before bpf_jit_prog_release_other(orig, new), the test
exits via kthread_exit(0) and free_prog() only frees orig in test->priv.

The second blinding sub-case below has the same issue before its
bpf_jit_prog_release_other() call.  Registering a KUnit cleanup action for
new (and releasing or cancelling it when done) would prevent the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798001241.gi=
t.jorgeekratos@gmail.com?part=3D5
