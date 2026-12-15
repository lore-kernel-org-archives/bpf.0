Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353613;
	b=KCNVULq7al5HuAyqYfzTxgUCuGZ3lPCCWTTMovr8eYVgryeTrDj+LbQR9hnuOUqdFD1X
	 a86Tl0kjichUFdUwxfiycjlstC8W0oj0IQ5R+IEY7dK/pef8H13TNK234NBlKgzeZZrQc
	 yug1NUWv9gfwWxMvWvfAq8tCi1rHA1O7dkV1Tcl/EolXrofGU7rxU8YQBTNTO3C2KeKpC
	 II/qWyKF7ZMP9qKtlM32LEg/LKa1D7gzqWxN0QJn92I850leWTxBuol9itJsd0mRW0miq
	 XtaWYgsLpVZJxRC+5ma9AI/WbRCg+Y8MbBTDqXqiWdblunlDWXXw2yRJYDkH6arkTlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qkOK4Z50S1LyVBbrF1T60pb4B4pphkPUuG/SZAGyq3k=;
	b=GGjn7eanE62tacw2hzYoZg/NxvunG57t+5+362QuaFtoNuQBS1u08UNVV8XFjAegRtg0
	 cVkZdPJ1rwcePA3L0KulV6I9GkRmR/SIuanZITPdciZYqLxXfUgfEk5oyFgr3qyPpZ1B4
	 fgWt71cqs/yP+YdOJf+Xdzjez1rS4xmhLLX/qhT+GpSD/SCghLy08yzLDAC5ycMwEh0bk
	 PXrMHhGp8q5jEsMDFtG1RKTRkucbqmgDIIlqHBJO7QovyHch+Px9Kn4cHEUsiGF03+6sz
	 HgpnS/zfL/LFtOAcCA6xbZdzVgOM2QzHxsgM+FdnhA8wSTLXGwXXuy0UHoDP8uFrDoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZ3vCEfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31D2606A326
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZ3vCEfE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 434941F01566;
	Tue, 15 Dec 2026 16:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353613;
	bh=qkOK4Z50S1LyVBbrF1T60pb4B4pphkPUuG/SZAGyq3k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mZ3vCEfEhjo1jV/8qNhw+CQI9819Bl09XXQKkkdq+opNG9dx037BhaAwBYbnL6k3Y
	 0YvglX5WTllBgv0hpQLLjnjcKgYEk1PKA/aWrL46LtnoUWM2o6+qTNA27GaW8Wt2xz
	 Jkrs0bVMofo3xWc1969KlWxPiz0O0XKFjCwebf9mlk2uNwiC4LmwZcNUm5VV750oqP
	 QuqO4vzPYD2AsH5uBHL0UCfUE1bSWN4Q/3HmczM12BwAzNXHAxHSLU7aMjANnrR2AN
	 FLlFUpkaghJsLiGEzrPFwX4WNVpqumWbDFW3l78UPdZsdZ6uxtWB2os6UiAh0I6HnW
	 kSz39dz1/ZpgA==
Message-ID: <sashiko-outbox-271122@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 4/4] selftests/bpf: Test object loads with a
 narrow BPF token
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261215-token_narrow-v1-4-be792d64622b@meta.com>
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-4-be792d64622b@meta.com>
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
Date: Tue, 15 Dec 2026 16:53:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: missing FEAT_PERCPU_DATA skip in
  obj_narrow_percpu
--

commit fe545c1d83f7aa8cf14dd1006d96590acbb08ed2
Author: Mykyta Yatsenko <yatsenko@meta.com>

selftests/bpf: Test object loads with a narrow BPF token

This commit adds two selftest subtests (obj_narrow_pre_token and
obj_narrow_percpu) in token.c to verify loading BPF objects with a
narrow BPF token that only allows CGROUP_SKB egress programs and array
maps while unprivileged BPF is disabled.

> diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testi=
ng/selftests/bpf/prog_tests/token.c
> index b16b9b4d3d456..c326ee1040dc2 100644
> --- a/tools/testing/selftests/bpf/prog_tests/token.c
> +++ b/tools/testing/selftests/bpf/prog_tests/token.c

[ ... ]

> @@ -1307,4 +1383,8 @@ void serial_test_token(void)
>  		if (kptr_restrict_orig[0])
>  			sysctl_set_or_fail("/proc/sys/kernel/kptr_restrict", NULL, kptr_restr=
ict_orig);
>  	}
> +	if (test__start_subtest("obj_narrow_pre_token"))
> +		subtest_narrow(userns_obj_narrow_pre_token);
> +	if (test__start_subtest("obj_narrow_percpu"))
> +		subtest_narrow(userns_obj_narrow_percpu);
>  }

[Severity: Low]
Should obj_narrow_percpu check feat_supported(NULL, FEAT_PERCPU_DATA)
and call test__skip() when per-CPU global data is unsupported?

With net.core.bpf_jit_enable=3D0, per-CPU global data is rejected with
-ENOTSUPP, yet feat_probe_token() falls back to enum bpf_features in
vmlinux BTF after -EPERM and treats it as supported.  skb_percpu then
fails narrow_load instead of skipping, unlike test_global_percpu_data().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-token_narr=
ow-v1-0-be792d64622b@meta.com?part=3D4
