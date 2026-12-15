Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353459;
	b=j+dPY9jJKG/YUXkxEGFJBL4BpMLPqCbquT09H/3+Kcr6qBWApGD1p3OLZLL7x+J2h+Of
	 CgN5Bj3ON34h9n224qBJa2mbomEp5mzsK1YBP5wvEc5zT2xP7CqAJT9N4HcKOtVC9e3XJ
	 3ZMqjjNtPPvCsHFCPer/zf57WtQEzkshlY98KCkGp8+WtqZbGeDX3s2oPvN3rvP5b7ERZ
	 D5SvHnVBcENPoih41VazhkzJKh1hDcYQbcendj5t2M6NPHUkOQfdfG4kaVMXpNLI6Au2k
	 jHx4EAKbE1KHsEDGis2idCBCzIYPq6Y1lV+tNwTLQt+uERCJPaCAUFWHC01iHpxJqag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353459;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CHWHR0+L3xbjs7E1IP/2YNLgR71r9zqIJcCwoKLfkQU=;
	b=ltVVsVaUvFQAqoLZR9mh86WCMA2ziFjH74HLfUQkqp6MuxUP+fcO5aMVl3qRvkpDBYod
	 T1jK2iMHEiQamdrs1Auchv9m9Fv2v2O9LapjKjoLIwktb9SNw+DU9TsA5Q3XBvc5pVehj
	 PF+silGUSCgc46HiV45T0NWqfWgEX13qn5FhdXoGLlFjd7E4Ab4e6oJKJtKdLN9bDt9as
	 ws4Mudn9LtxaWa1fRria0OdQBmaQ4BDQMbVcFySDoaujrG1DRmLWDHG5u4Ut+b4c/oSMF
	 y2GWc8hFpFvKXHLQdgHE0Ltd7yXkDIs8fo5FxxMMWVjfSVMTgM7HhKOS0nO7q2IejMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJz8KsNk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D469606A321
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJz8KsNk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2BF1F00936;
	Tue, 15 Dec 2026 16:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353459;
	bh=CHWHR0+L3xbjs7E1IP/2YNLgR71r9zqIJcCwoKLfkQU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bJz8KsNk5lANesNHzZqNLYTbp7FffnCkYuIrHRj3/usikCDaJpvvye8TRBAjnq7Ph
	 7bJnD6Simx5g7t9gBh/b2CskbcT7yx+9qiDuiceqm8b+Fzqgv4sv8rDjthhJP9lrDw
	 1HyTElVm9jJut38LQ4l6Hn60+K8X7ru3SPCxe/9emRBQ/HYfUuGdsF00WaP0M7Fob1
	 64XFY0ETbmBDQGF5rVFVeLLdaSxSMwBnQh6qGk9NC5ApAK/VzUtFJKtF46K1dv7Z2s
	 EBhwNYcRW1r7d+BLxe6IDplgi8GTaUqXk8qni2UxZSXQddb+hWO/7LEu3yLFp/pceY
	 7D8aIl8M18ODg==
Message-ID: <sashiko-outbox-271112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/4] bpf: Add per-CPU data, fd_array and arena
 features to enum bpf_features
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261215-token_narrow-v1-1-be792d64622b@meta.com>
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-1-be792d64622b@meta.com>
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
Date: Tue, 15 Dec 2026 16:50:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: BPF_FEAT_PERCPU_DATA unconditionally advertised in enum
  bpf_features
--

commit e99b95a94230c2dcf898f499c5d8b4ed2d27fc99
Author: Mykyta Yatsenko <yatsenko@meta.com>

bpf: Add per-CPU data, fd_array and arena features to enum bpf_features

This commit adds four entries to enum bpf_features in kernel/bpf/verifier.c
so that libbpf can detect per-CPU global data, fd_array_cnt, exclusive map
checks in fd_array, and full-range arena offsets via kernel BTF instead of
probing with a SOCKET_FILTER program.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 7ed3721194b23..8dad1c45e80ec 100644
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
Should BPF_FEAT_PERCPU_DATA be advertised unconditionally in
enum bpf_features?

bpf_check() emits enum bpf_features into vmlinux BTF unconditionally, so
BPF_FEAT_PERCPU_DATA is advertised even when per-CPU global data is not
supported.  percpu_array_map_direct_value_addr() returns -EOPNOTSUPP on
architectures without per-CPU JIT support or when CONFIG_BPF_JIT=3Dn.

Even on supported architectures, bpf_do_misc_fixups() sets
prog->jit_required =3D true, so bpf_fixup_call_args() rejects the program
with -EINVAL when CONFIG_BPF_JIT_ALWAYS_ON=3Dn and net.core.bpf_jit_enable=
=3D0
at runtime, which a static BTF enum value cannot reflect.

As a result, libbpf (in bpf_object__create_maps()) and BPF CO-RE programs
checking BPF_FEAT_PERCPU_DATA will falsely treat per-CPU global data as
supported, autocreating .percpu maps and failing on load with -EOPNOTSUPP
or -EINVAL instead of falling back cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-token_narr=
ow-v1-0-be792d64622b@meta.com?part=3D1
