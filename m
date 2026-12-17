Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529302;
	b=XVXORwrQj5ICIwkjDhk2W4o/JqYIjQQuL8XHDTp+ZlBCtIMJ/TqIxXKu0x5dP5Kp51hs
	 hOSZuoilmIBN8H0e6cpFNILEgky4BIreoFnDsyatFh4g17550PWWY8+GUkPANxII8o/dR
	 8cs0IZUH2sEce2JZYIpIljHn4AaGDNndYj3GbXPow+9AhW60OimWiEZirlPMvUOvxtlSz
	 4zbAzqormGAzon9QywT5gXiGy/BgWCMNAUZgnI3joy3ki9XFV7Mjbxgu4bnEVUd8ApHkh
	 BZjF0eih3Zi3vKUtctRvktJBrBt+wLYrP1t8R3bWgMyoKj5Dg3PFrbQNe2HPGeOyfuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KBXT5VXOHNz9j5Ixubw7dsabQjva5xApj2HiQjMT9gM=;
	b=XSJlUj2RFQJRAl91lNzS7KtICBLP4wMjkGKuSBOQhI7ThwvsIrYbY7zNqt+qULsQ75k8
	 Oc6sSA6wZkA0gr+77LdVTsi6ar4OcD0rByfIgrGWMFUoQfpF6C94qPnVN4tUbGruahms/
	 gUS3TgPL5FKUZTFUNuqIbau0kx70yQubyAuHnb9F/mARDsRwAGjLpdRIDEQT1ldtcYyeW
	 C0TL7OAZZoJszHMRzd2q+QZFi2CzhA+4HnpSkABGQwZs3NdbQEYQ+VcQxcbVFwSKYPN2Z
	 ifwzq3ICKVuAezB4+ZjG4OPSyDb4dwsqxKd5NglBmvNxkNFm/OtAINA1lcdv6vbEUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4NB5rKG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EC0606A337
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4NB5rKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B14E41F000DA;
	Thu, 17 Dec 2026 17:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529301;
	bh=KBXT5VXOHNz9j5Ixubw7dsabQjva5xApj2HiQjMT9gM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=X4NB5rKGSgwFA8KGITRdm1P4ipmk6sHFMooiiIHA/nwlmH9moEpOVlJxXTi8Ey5TB
	 Xx642t7pd2rel1hA2gpYFVsyE4xFZtnWU1bhLOqdyWOQxMVbhs6O2FzbhJcxzcXtzY
	 6jJX9dW1mZyWALm7pV0wNedGgdK2WMpVvVFOjfQ1YzqafJJxsnxwXl8MP9Ht37t+Uv
	 +2wPVsCUC063wdk2Ocrazl4XgE5YhKLuCwDq30yHhhzOcKYOG61CGVW2uHDaDZTlZX
	 Ljdc/Fc7tjkVmtYQoPKliAkGw5nXXvIoJ96H0jZ9RdqkEzxm69qe2YHq2Fg7e0csY1
	 CucmSQJriGbfg==
Message-ID: <sashiko-outbox-275799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 36/36] selftests/bpf: Test async fields in
 typed arenas
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <7a922405a0576bc769aeafe932cbcf0cc50b6eeb.1797527076.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <7a922405a0576bc769aeafe932cbcf0cc50b6eeb.1797527076.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:41:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/bpf: underflow and 5s stall in check_arena_released()
  on map_id 0
- [Low] selftests/bpf: missing release-acquire ordering in
  test_async_callbacks()
--

commit e0fcec946b80cd288dd81fdc7b62e45411f4040d
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

selftests/bpf: Test async fields in typed arenas

This commit adds verifier and run-time selftests for timers, workqueues,
and task work embedded in typed BPF arena objects.

> diff --git a/tools/testing/selftests/bpf/prog_tests/typed_arena.c b/tools=
/testing/selftests/bpf/prog_tests/typed_arena.c
> index 32430c1dda572..fe90b2b9c5847 100644
> --- a/tools/testing/selftests/bpf/prog_tests/typed_arena.c
> +++ b/tools/testing/selftests/bpf/prog_tests/typed_arena.c

[ ... ]

> @@ -457,6 +458,177 @@ static void test_teardown_drops_kptrs(void)
>  	typed_arena__destroy(skel);
>  }
> =20
> +/* Wait for the map with @map_id to go away. Opening it would add a user=
 reference. */
> +static void check_arena_released(__u32 map_id)
> +{
> +	__u32 id =3D 0;
> +	int err;
> +
> +	ASSERT_TRUE(poll_until((err =3D bpf_map_get_next_id(map_id - 1, &id)) =
=3D=3D -ENOENT ||
> +			       (!err && id !=3D map_id)), "arena_released");
> +}
> +
> +static __u32 map_id(struct bpf_map *map)
> +{
> +	struct bpf_map_info info =3D {};
> +	__u32 len =3D sizeof(info);
> +
> +	if (!ASSERT_OK(bpf_map_get_info_by_fd(bpf_map__fd(map), &info, &len), "=
map_info"))
> +		return 0;
> +	return info.id;
> +}

[Severity: Low]
Can check_arena_released() underflow map_id - 1 and stall for 5 seconds
when map_id() fails?

map_id() returns 0 if bpf_map_get_info_by_fd() fails, and callers pass
that 0 directly to check_arena_released().  map_id - 1 wraps to UINT_MAX,
which bpf_obj_get_next_id() rejects with -EINVAL rather than -ENOENT, so
poll_until() runs all 500 iterations before failing arena_released.

Returning early when !map_id avoids the underflow and stall.

> +
> +/* Timer, workqueue and task work callbacks get the arena, a NULL key an=
d the object. */
> +static void test_async_callbacks(void)
> +{
> +	struct typed_arena_async *skel;
> +
> +	skel =3D typed_arena_async__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "open_and_load"))
> +		return;
> +	skel->bss->timer_key =3D skel->bss->wq_key =3D skel->bss->tw_key =3D ~0=
ULL;
> +	if (!ASSERT_OK(run(skel->progs.init_callbacks), "init_callbacks") ||
> +	    !ASSERT_OK(run(skel->progs.start_callbacks), "start_callbacks"))
> +		goto out;
> +	poll_until(READ_ONCE(skel->bss->timer_fired) && READ_ONCE(skel->bss->wq=
_fired) &&
> +		   READ_ONCE(skel->bss->tw_fired));
> +	ASSERT_EQ(skel->bss->timer_fired, 1, "timer_fired");
> +	ASSERT_EQ(skel->bss->wq_fired, 1, "wq_fired");
> +	ASSERT_EQ(skel->bss->tw_fired, 1, "tw_fired");
> +	ASSERT_EQ(skel->bss->timer_key, 0, "timer_key");
> +	ASSERT_EQ(skel->bss->wq_key, 0, "wq_key");
> +	ASSERT_EQ(skel->bss->tw_key, 0, "tw_key");

[Severity: Low]
Can test_async_callbacks() observe a stale ~0ULL in timer_key or wq_key
after poll_until() sees timer_fired and wq_fired become non-zero?

In progs/typed_arena_async.c, timer_cb() and wq_cb() write *_key and
*_fired with plain stores and no release barrier.  READ_ONCE() here is
only a volatile load with no acquire barrier, so on weakly-ordered CPUs
such as arm64 the stores or loads can be reordered:

CPU0 (hrtimer softirq / kworker)   CPU1 (test_async_callbacks)
timer_cb()
  timer_key =3D (__u64)key;
  timer_fired =3D 1;
                                   poll_until(READ_ONCE(timer_fired) ...)
                                     observes timer_fired =3D=3D 1
                                   ASSERT_EQ(timer_key, 0, ...)
                                     reads stale ~0ULL  <-- spurious failure

Publishing *_fired with release semantics paired with an acquire load on
the polling side (or checking !key inside valid_args()) closes the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D36
