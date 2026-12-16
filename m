Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424512;
	b=XJIIdEz+ybFaeVahkbyMibW4qehaWhDqiLm90v5NC+AvEfilzN0nD11FvQ1cOUpdY56x
	 W7Ye7WJ69oDO63xWZklJswAMpIhoBdkj9wzsrOscU9qmcv9oINAEaBAvUICTV64DfhE/U
	 dlsYPOJrBNCms4R7IDKqITzPL3eBjkIXesNqvFjFi8F+lf5w7tKs6ncQZqxjsIIWSmpQ6
	 W/XtswgnZdDouHo963esCGZZq96Rxiw3khwAUM8w+o1gGDqXcXHrdiBOqvkrcQYngtX8K
	 3zD0LkPuhyHybkx/Xt6W3WEAO4D4E9fhilde3Yrqw+DShnihN3oUMZBovq2D8+DLTcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RE+wbNivSKgm5VemFsEo9wWRgBWqBeB/d9J1ld06UtM=;
	b=bfSp0wlGmVllzcdOncgKMeelgbsJKh9o2miJb9h59vRFHhb3E9PZ5fwwGJgn/dzNAxuV
	 lH8aJftCG9BRKEnKxNHUdb95FYlUrc6LlBwxarBJCkxEzqDbI6EW9REfcb7dopsUvWMmN
	 wYYMdjhqFczdWAdEO4whLz/PTdp+8Sqqd9/0VkmqktgAViiTEptkEfdOsw2WRi2OJKOn0
	 KihUt4jTEyZwApfeUDM8U17EVc7qA7VmOV7sLM4G7Vdoq24riA5Ko71T/ASe5whRbEe8g
	 mzW7+DXU14fxTwgjZRpWeTJjjZmqFBbvDBpNSMrq8T4Pc/6qiq34x97rYZZijWE5aMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4n2RSTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45FA606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4n2RSTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769E41F00936;
	Wed, 16 Dec 2026 12:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424512;
	bh=RE+wbNivSKgm5VemFsEo9wWRgBWqBeB/d9J1ld06UtM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=U4n2RSThTZRTNwZidyHXykC5wv4dkNorFvwH9WHg8oJGDHprhljKCF5jnwHSbBgXC
	 rRzLS77MPOLzqRYzLtGV28ERSl+1mMXY0+DuLYjZt05V2t2GRJ/DzRsidSqrPvm0zz
	 87R2dBy+ZS/GOpfj1HHqNJxYqzNf65VzUJsIrtK9KGJrsZYFRpzd6O2/hqSIgoFum5
	 ZuvHSgD1e9hMWW7BJQ/vh4UMiR0Y5jwQJWnEcQai/+I/dGcQ0UulvOxwuKAn7RwIDH
	 G+v/4IdLQ/NHcv6mer07KIG5Av2NJ4AX+nrUzQ4YDtIHLjTA4DJHYsWC8O/a6wJqMv
	 f201W8QGFsdYQ==
Message-ID: <sashiko-outbox-273019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 2/4] libbpf: Do not probe features that are
 older than BPF tokens
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261216-token_narrow-v2-2-fdee7a31c2ae@meta.com>
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
 <20261216-token_narrow-v2-2-fdee7a31c2ae@meta.com>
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
Date: Wed, 16 Dec 2026 12:35:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libbpf: FEAT_MEMCG_ACCOUNT omitted from pre_token and token
  rlimit bypass
--

commit 8abeda2e283c17e9a3d693fedc1efac408a07a7e
Author: Mykyta Yatsenko <yatsenko@meta.com>

libbpf: Do not probe features that are older than BPF tokens

This commit marks pre-v6.9 program-loading feature probes with a new
pre_token flag so libbpf skips probing them when a BPF token is used,
and bypasses the global FEAT_PROG_NAME probe in bpf_map_create() and
bpf_prog_load() when BPF_F_TOKEN_FD is set.

> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
> index adb5d2e7fdfa2..658676dd75b0f 100644
> --- a/tools/lib/bpf/features.c
> +++ b/tools/lib/bpf/features.c
> @@ -735,12 +735,18 @@ static struct kern_feature_cache feature_cache;
>  static struct kern_feature_desc {
>  	const char *desc;
>  	feature_probe_fn probe;
> +	/* Older than BPF tokens (v6.9): a kernel with a token has the feature =
*/
> +	bool pre_token;
> +	/* With a token, a pre_token feature also needs a map of this type */
> +	enum bpf_map_type map_type;
>  } feature_probes[__FEAT_CNT] =3D {

[Severity: Low]
Should FEAT_MEMCG_ACCOUNT also set .pre_token =3D true, and should
bump_rlimit_memlock() be skipped when BPF_F_TOKEN_FD is set?

probe_memcg_account() probes v5.11 memcg-based accounting by loading a
BPF_PROG_TYPE_SOCKET_FILTER program, making FEAT_MEMCG_ACCOUNT the only
pre-v6.9 program-loading probe omitted from .pre_token.

In addition, bpf_map_create(), bpf_prog_load(), and bpf_btf_load() still
call bump_rlimit_memlock() unconditionally before checking BPF_F_TOKEN_FD,
which queries feat_supported(NULL, FEAT_MEMCG_ACCOUNT) against the global
tokenless cache.

In an unprivileged process with unprivileged_bpf_disabled set, the first
token-based call fails that probe with -EPERM, caches FEAT_MISSING, sets
memlock_bumped so later libbpf_set_memlock_rlim() calls return -EBUSY,
and issues a spurious setrlimit(RLIMIT_MEMLOCK, RLIM_INFINITY) syscall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-token_narr=
ow-v2-0-fdee7a31c2ae@meta.com?part=3D2
