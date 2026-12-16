Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424220;
	b=4+6ZFcxhN6rOcNeTTqX3Fs/EarbIh+epx8K8EK/AF88pcJwjxR+SJss/JW8uDJIJsRtO
	 pDJtmNPpFatV+22/OoOJl8OpjLMGUG2joSpyy33w7k802uoJsuRT9pYOysm6sB4TuWx1l
	 Bf8Tz5F6Uw3i/tYh14P4FtC239XC8Z7hiiFb/m82S+jRqN0Hp3y69kK1IHlznr+8oV6mH
	 lHbI574u4j5JTvfHyLZwJ2/cb4iQQkq4dvMk7Kl9jmb6JqJQzMRVVCOVzFnIlKpaAbi/E
	 40cF1f8BBMN1q7d6suFm8KnH4VunpJ0/oRCVpE5hkmz8bXHBzUeN0XdtTV4PVs0TVcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424220;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UFKirshfK89gGHgBx3hww8X/pYNkcI92AmqO+hnR5s8=;
	b=m2Qw81c0U1Ie1IyKxDA/FGAq9p6/fiXyjqc6pSreD6rA0utZ5CLw1RMmbVEMiRLMg+1v
	 9D9ytnwO3/fDuOdTtliCXbmZGOdvP1IbfqmLT3eqNuHeen8p5QrLG8qpq0DbdQnZ8AFuV
	 GRUGyCg84LNFaxLli2GKvet79yG8mboiR0WoJvpx0V3yLQZJZdTGz82PrDQS+uEoite9Q
	 +Sro3eGz2zS+i2Gu+gDMRjaPpwwkehPwKAwB3++JePRFAVdgEk9BeqxMr8u1knaC+pHYp
	 WiAKvSEyTACQP5HzwYRoCIeN30w9EdABUVD0UsiAhNRUJR2iZ/1wKW9qEsnMQ487B1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MfgB2/zG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E945606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfgB2/zG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3A691F00936;
	Wed, 16 Dec 2026 12:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424219;
	bh=UFKirshfK89gGHgBx3hww8X/pYNkcI92AmqO+hnR5s8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MfgB2/zGvjFmYfSZVCZhrkATElJHoYEI/FIw6F5RBh8SL6Ds9x6gJburQuSxufTP5
	 4KrmNbHGmMlqpWLMZ9FDA+0Yu5pKp84WGuCdC3BThVIMlmQ/oFqr6nj0A2HZJTGtq/
	 eS014KivWER970iA55xRvAwZqEsM4AUJcxuUwfoKTiTnVwLZuiHRjaUTHFbVTpGSby
	 rQnr2pzZ/a0+qbwRj057CIxTYuhCajptZCukUjOWpa95G3g+IOuKqRa6p+qatvZHob
	 A/I0b8OsKaxU6ygq6bu6GR0ZcVj/pERjyRi14N7bTrJ8GaqkGr1nP+DXhPKl7Eklnb
	 yCTg1+w4BymmQ==
Message-ID: <sashiko-outbox-273013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 1/4] bpf: Add per-CPU data, fd_array and
 arena features to enum bpf_features
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261216-token_narrow-v2-1-fdee7a31c2ae@meta.com>
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
 <20261216-token_narrow-v2-1-fdee7a31c2ae@meta.com>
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
Date: Wed, 16 Dec 2026 12:30:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: BPF_FEAT_PERCPU_DATA unconditionally advertised in enum
  bpf_features
--

commit 95b8df86c017a8fbf294710f7c29d4e142f42265
Author: Mykyta Yatsenko <yatsenko@meta.com>

bpf: Add per-CPU data, fd_array and arena features to enum bpf_features

This commit adds four enumerators to enum bpf_features in
kernel/bpf/verifier.c so that kernel BTF advertises per-CPU global data,
fd_array_cnt, exclusive map checking in fd_array, and full-range direct
offsets into arena maps.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index cc2aa0391b435..0bd1816d0ec64 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -56,8 +56,12 @@ static const struct bpf_verifier_ops * const bpf_verif=
ier_ops[] =3D {
>  };
> =20
>  enum bpf_features {
> -	BPF_FEAT_RDONLY_CAST_TO_VOID =3D 0,
> -	BPF_FEAT_STREAMS	     =3D 1,
> +	BPF_FEAT_RDONLY_CAST_TO_VOID	=3D 0,
> +	BPF_FEAT_STREAMS		=3D 1,
> +	BPF_FEAT_PERCPU_DATA		=3D 2,

[Severity: Medium]
Should BPF_FEAT_PERCPU_DATA be advertised unconditionally in enum
bpf_features?

bpf_check() emits enum bpf_features into vmlinux BTF on every build, but
percpu_array_map_direct_value_addr() returns -EOPNOTSUPP when
!bpf_jit_supports_percpu_insn(), which is false on architectures without
per-CPU JIT support and when CONFIG_BPF_JIT is disabled.

Even with CONFIG_BPF_JIT=3Dy on a supported architecture,
bpf_do_misc_fixups() sets prog->jit_required =3D true for per-CPU direct
loads, so bpf_fixup_call_args() rejects them with -EINVAL when
net.core.bpf_jit_enable=3D0.  A static BTF enum cannot reflect that state.

Callers relying on BPF_FEAT_PERCPU_DATA, such as libbpf's
kernel_supports(obj, FEAT_PERCPU_DATA) or BPF CO-RE checks, will then
misdetect per-CPU global data as supported, leaving .percpu map
autocreation enabled and hitting load failures instead of falling back.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-token_narr=
ow-v2-0-fdee7a31c2ae@meta.com?part=3D1
