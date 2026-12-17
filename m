Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529441;
	b=ffzulJeI2SxthCb9hu525MROzf51znoI6XZ0SJ72LV8dxG0mnMqvvKyYyo3JzCHs7K8+
	 8HqVmP6I4l8lClRDygKgP6m9yGy2Je5RIY1yrmwD89ihA1WEAAsPTo89ZMC0zDX4xm3R6
	 hQX7Wi3P41eyzrfSw05NAzpw1yXn3ZLgVT90co2Xo9oef+qrP+8jypHiWsQIjXnWGFfLW
	 2yLBDP2GRRfU/QveZ0giGKv4GEnK/wo7fWYUyWAORNsSd409DLnyuZHaHSaOHjPmuwnC1
	 0BkPYqSO0K8hSySlHhGPPKVh+qWSmfckajC6JLpytmSZSJTnMgScRnRr0RnAiGKUiBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L+El2A2Nufz+nnulYvdjz0f7c1EXDgqA7BB/PbQa8LE=;
	b=dsnTJFMpYIKHJfGr+1IRzA6UpQY9MfDBI6FQK62MQjpvac9gLZcjjaDH1hOnRPSWSFdk
	 96bi3oT0vGEYN6h+ky8yWeY/WTk+IWQ+4bR3VcRO5RISlrfeMPwlfpm/lmRAtvZBG5zZH
	 niICRSmtXKn4RxvbwYpLGhGBX69NxEfMyzqGDO/c++Y+xHSHIwhaQkpt6CxsSjYvXmDeh
	 APOnfI5Tailt4d81/koe+vtRFc6kANaQwdZp/lPa3gkLlkEKE7XFcGMLJjLVKw38rsXtZ
	 Q7O2I914fsvEbdJzJCju4375qXnsCorEXcb3uMf7M5iyRqIOayvVvjYexgxqA5LiZFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6XnBPUU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE12606A337
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6XnBPUU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8FCB1F000D9;
	Thu, 17 Dec 2026 17:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529440;
	bh=L+El2A2Nufz+nnulYvdjz0f7c1EXDgqA7BB/PbQa8LE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=R6XnBPUUyPm7otAO6K9UGLyVAXvtvgts1mXEzlR8Tpj9f5o902t+Zi8j63Mia6G8N
	 8V/tA/Gp4cemMOFz0lMygC5rdg9k0QPZ5PaJ9u4fjCjs/0PQx0Kx6txO205kWgGrJT
	 5/UoqgObHrDidABRJWsSvmQcsQuGxYPIiV1RrHUzAYZW2HI0t/NftOExBgH4fz5zpy
	 RpgQlTORuRR2BTK/c5+j4JHwSq/7oXlhLSmfqzn/Lqs/jHiTJWiYK3mQ1KFYvwSf9v
	 m+eLoFEsCBXLHBehbLh/SaXHn1ZhGJag9UUfzbjIKsWTMuHbcJzUwfcQynNFTKaaUf
	 PUV4B5Ij2cOOg==
Message-ID: <sashiko-outbox-275806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 35/36] selftests/bpf: Test typed arena
 objects
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <327eeffb9fc0fa1599387562ed8bd1f25b4ec185.1797527076.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <327eeffb9fc0fa1599387562ed8bd1f25b4ec185.1797527076.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:44:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: typed_arena_setup() fails without
  bpf_testmod.ko
--

commit 19f28811373ea7a078df53b07044ea900dbb674f
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

selftests/bpf: Test typed arena objects

This commit adds verifier and runtime BPF selftests for typed arena
objects, covering scalar and atomic accesses, kptr exchanges, page
allocation and deferred free lifecycles, and map teardown.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/typed_arena.c b/tools/test=
ing/selftests/bpf/progs/typed_arena.c
> index 57ae9cf71df7f..10e256b5e6e15 100644
> --- a/tools/testing/selftests/bpf/progs/typed_arena.c
> +++ b/tools/testing/selftests/bpf/progs/typed_arena.c
> @@ -49,4 +49,216 @@ int cast_then_fail(void *ctx)

[ ... ]

> +/* Put a new reference to the test module's object in the kptr of the ob=
ject at addr. */
> +SEC("typed_arena")
> +int stash_ref(void *ctx)
> +{
> +	struct prog_test_ref_kfunc *p;
> +	unsigned long sp =3D 0;
> +	struct obj *o;
> +
> +	p =3D bpf_kfunc_call_test_acquire(&sp);
> +	if (!p)
> +		return 1;
> +	o =3D bpf_arena_type_cast(addr, struct obj);
> +	p =3D bpf_kptr_xchg(&o->ref, p);
> +	if (p)
> +		bpf_kfunc_call_test_release(p);
> +	return 0;
> +}

[Severity: Medium]
Does calling bpf_kfunc_call_test_acquire() here break typed_arena_setup()
when bpf_testmod.ko is not loaded?

bpf_kfunc_call_test_acquire() is a non-weak __ksym extern in
bpf_testmod.ko.  Even with autoload limited to probe,
bpf_object__resolve_externs() resolves all non-weak ksym externs during
typed_arena__load() and returns -EINVAL when bpf_testmod.ko is absent.

typed_arena_setup() only skips on -EOPNOTSUPP and fails ASSERT_OK() on
other errors, so both serial_test_typed_arena() and
serial_test_verifier_typed_arena() fail when env.has_testmod is false
(even though verifier_typed_arena does not use bpf_testmod.ko).

Probing typed arena support without the bpf_testmod dependency, and
skipping the bpf_testmod-dependent tests when !env.has_testmod, would
avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D35
