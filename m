Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587789;
	b=dH4dic5lwxz6O/zf3A8SQVk2HqzwyauheOJ9FngbNG63OehQUZT5l3yMJBXkXv1qFUGz
	 CSaanKLGwYsiozJJWIFEO38s6H4LZbdeOVneN9J9rR8S1K989c5fyeLF+qgzaNPM9wlqt
	 +lf/NRL5U5QIihuFkpuwhvbGVZeCmHfjOi6PeVdBSGkl0SSHqZ9vs1G0hXC2fAqb8JV/p
	 6ODR0OITjwzpw2+3JjfmZezPOzgpjVjp36A10hTJH7WOQbD1J/OfxZpAcWlRyHl8VxPwC
	 /XN12UMvOKgnRV8RzkPwMPX6E5kQl6hGUge7hzjAZY1tfwOGXJDqqn3ZVpLrKEnNWtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=enjHiMI59Vi4yHdRkDhD9L/tAnCwc5+iSzMgfh06W7E=;
	b=criizPDW7oI9jueH0/jJZJu5T5neMazb8hwlyXA8ZXgGRf10lMuYS49D3SbsLwCud2z3
	 /+/CM40ZlPpHUNK/bvLbo9uJpp4akJZr9bxkpkjnsAvu80U8AeIS3L6w12A8L2omWLi+j
	 MHmVpGjONBRWNySP3XP6kSCcMIO/sUgO92Ol5Z0Z/OPSxFooPdtJpG1Mez3RHXwgb6DS1
	 7J343bQ/CCCRx5pJphviAyGiVrtmQXkSNYFPh7wY9DDPCb9KnVMkqXrAsgroOSLI5zWW7
	 R9pPAhscPUrPRW+GWBi9ubrASNDDFD6In1TI6LAjQ59+GzQJNde3uVqOc3PPmdXrd1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlPYl2yb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEB3606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlPYl2yb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C6921F000D9;
	Fri, 18 Dec 2026 09:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587789;
	bh=enjHiMI59Vi4yHdRkDhD9L/tAnCwc5+iSzMgfh06W7E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IlPYl2ybnBkhTmEieFB6o/d6yx97up9M626b+reGudUrb3VU16DQIcKhYz/vxDn9G
	 yWpIFVOofHrcOgJst7QmunbpULndarOAxfVSKUBlYcNWjNCp96itD1fikH6rrxC7ik
	 8o/Ma1NkKS449loqw0xVkMUKel2Mt+RInhzE8TaZuG8syx/CIr9wEPTYVZtmEi8sW2
	 VrynAFnYUrBIOW/XeQxIQzc0Ofd0IN/QYpksljeGc3olh2ZjDp1B6JPzBhG8iKkOqC
	 yIdI3mpvLqjEv4WMnvJxfrF5I663Ma/+6TcZeua6AuEKP5oUNB2xmGs9lftI7OxEWa
	 62ZysXf9+9f5w==
Message-ID: <sashiko-outbox-277247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 4/4] selftests/bpf: Test xlated dumps of
 probe atomics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vinicius Sampaio" <vldsampaio@pm.me>, bpf@vger.kernel.org
In-Reply-To: <20261218094419.1352408-5-vldsampaio@pm.me>
References: <20261218094419.1352408-1-vldsampaio@pm.me>
 <20261218094419.1352408-5-vldsampaio@pm.me>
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
Date: Fri, 18 Dec 2026 09:56:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: arena_atomic_fetch_add32() lacks arch and JIT
  guards
--

commit 59c852106b5a8ab4973e3ab69a27fe8d7662d5a0
Author: Vinicius Sampaio <vldsampaio@pm.me>

selftests/bpf: Test xlated dumps of probe atomics

This commit updates the expected translated output for zext_arena_cmpxchg32
and adds the arena_atomic_fetch_add32 subtest to check that arena atomics a=
re
dumped as regular BPF_ATOMIC instructions.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_zext.c b/tools/te=
sting/selftests/bpf/progs/verifier_zext.c
> index 9fce1dd8ef7b4..85c13a76a1829 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_zext.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_zext.c

[ ... ]

> @@ -380,6 +380,27 @@ __naked void zext_arena_cmpxchg32(void)
>  	: __clobber_all);
>  }
> =20
> +/* Arena atomic fetch-add should be dumped as a regular atomic. */
> +SEC("socket")
> +__success
> +__xlated(": r2 =3D atomic_fetch_add((u32 *)(r1 +0), r2)")
> +__naked void arena_atomic_fetch_add32(void)
> +{
> +	asm volatile ("					\
> +	r9 =3D %[arena] ll;	/* associate the arena with the program */ \
> +	r1 =3D 0;						\
> +	r1 =3D addr_space_cast(r1, 0, 1);			\
> +	r2 =3D 1;						\
> +	.8byte %[fetch_add32];				\
> +	r0 =3D r2;					\
> +	exit;						\
> +"	:
> +	: __imm_addr(arena),
> +	  __imm_insn(fetch_add32,
> +		     BPF_ATOMIC_OP(BPF_W, BPF_ADD | BPF_FETCH, BPF_REG_1, BPF_REG_2, 0=
))
> +	: __clobber_all);
> +}

[Severity: Medium]
Should arena_atomic_fetch_add32() have __arch_* and __load_if_JITed() guard=
s?

On LoongArch CPUs with SCQ, bpf_jit_supports_arena() is true so arena map
creation succeeds, but LoongArch inherits the weak bpf_jit_supports_insn()
returning false.  atomic_ptr_type_ok() then rejects the arena atomic with
-EACCES, failing verifier_zext instead of skipping it.

Without __load_if_JITed(), running with net.core.bpf_jit_enable=3D0 similar=
ly
fails verification in add_used_map() with -EOPNOTSUPP instead of skipping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218094419.1352=
408-1-vldsampaio@pm.me?part=3D4
