Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520793;
	b=rVbkkVFBH1hlISkoX5n+iL2WI3qAXPtUAVbVoByKUTU5K6xHVOfTkZ4+ZHod89kHR6Ac
	 ykiMym9H+JfXl+b8mqUuNeoRsTiQVOXpeGjU+PsC9MWvkNVsGfULVW4e3SvhJk5NKTHN6
	 OuCQ0DC7ROl52tRwRVRxc/O5lZL7yPAMRC037lWY+//lj1YXCt8hKvm2J8lf54afLV0Xx
	 lEIIVr1KWfmiOTwswmy3hURiF/kHVMVT83FGATRbez/kilJCx4GUyPhsOxxEcNybTMSyA
	 FX8WCltGbGEWkNXPYKFzldFEL4S40JdfiDUbBidV8t6ezJOZZXDLdimzi501Pzghpsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kmo3QMGOkMFLmmMYqQEjaQ33S1vKT9gPl5+Sh89aug0=;
	b=KfgZgnNCbqItywwIMFMkp4JSr0vKtL69LU0+dXsvo+JkT2gysY+wiXiCErtD04fIZlxh
	 bLXjVSZc1yWxybgrYKxPyjMDgbJVon1mJbqQour8a6ZAuP0B/Pef/kJ62QKEbFWtri3ou
	 uXGgH77mdJzk/H6CRGeXxAamHShe5mqL9wcNxBvsHMfKb3RaKs37+/a/k7IegGdoU86lw
	 TcrnodnTFyD5jDtq0CsbCcZulXsWwHgkzqeIbSammogAKCrhYPaa2c62g/gUyevgDd72l
	 32luvYFwP9asvCsSYmLGzJYEGYNViB/HulPjK4+Cfy0DVw6YbsT0/pZHvbEstJ1iTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeU0xYpg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02FC606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 05:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeU0xYpg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E981F000D9;
	Tue, 29 Dec 2026 05:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520793;
	bh=Kmo3QMGOkMFLmmMYqQEjaQ33S1vKT9gPl5+Sh89aug0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aeU0xYpgMA9QBBmDc4M0ONqfgN19HqY7oW/lro7xPvKjdlp0EkL+dk/6UuZmV8Z48
	 5R4+DGqMKn5Wz4v0X50xEDteDpu1b0zmKriJhLeX6B8Uwai5UIeKGMxrxxHMlByXSq
	 Kv3bW4bNRxf5mLtMf1PuQulKR2Ex173/z86m73OkUdiSTYCndX1GEDo0P0s9oM6kXr
	 TnPOFULJuIlW11HKDSXSTlFNwjgwfLvU2kuuudiCLwbktk170tcnoVF8Vdn0fhuHfq
	 fk/4bfE/pZyfwk+wk/U83krTK9OvUEq2o2d2bDU2D3Ag0RVEVhac3HEdeCsRGEMp06
	 0qiICcsxSdICg==
Message-ID: <sashiko-outbox-291170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next] selftests/bpf: Link sign-file with CRYPTO_LIBS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Gupta" <vineet.gupta@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261229045308.682819-1-vineet.gupta@linux.dev>
References: <20261229045308.682819-1-vineet.gupta@linux.dev>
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
Date: Tue, 29 Dec 2026 05:06:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: bpftool ignores env and kselftest-all CRYPTO_LIBS
--

commit 333d820ab0aa5fa3746a1247e04cc3a1dd474cf9
Author: Vineet Gupta <vineet.gupta@linux.dev>

selftests/bpf: Link sign-file with CRYPTO_LIBS

This commit defines a CRYPTO_LIBS default in Makefile.buildvars and
updates the sign-file rule to link with $(CRYPTO_LIBS) instead of
invoking pkg-config directly.

> diff --git a/tools/testing/selftests/bpf/Makefile.buildvars b/tools/testi=
ng/selftests/bpf/Makefile.buildvars
> index c5f4aee5a3b96..fb3aca1ba45ea 100644
> --- a/tools/testing/selftests/bpf/Makefile.buildvars
> +++ b/tools/testing/selftests/bpf/Makefile.buildvars
> @@ -35,6 +35,8 @@ OPT_FLAGS	?=3D $(if $(RELEASE),-O2,-O0)
> =20
>  LIBELF_CFLAGS	:=3D $(shell $(PKG_CONFIG) libelf --cflags 2>/dev/null)
>  LIBELF_LIBS	:=3D $(shell $(PKG_CONFIG) libelf --libs 2>/dev/null || echo=
 -lelf)
> +# Also read by the bpftool sub-make when given on the command line.
> +CRYPTO_LIBS	?=3D $(shell $(PKG_CONFIG) --libs libcrypto 2>/dev/null || e=
cho -lcrypto)

[Severity: Low]
Will bpftool silently ignore CRYPTO_LIBS when it comes from the
environment or from a top-level kselftest-all invocation?

Under top-level make TARGETS=3Dbpf kselftest-all CRYPTO_LIBS=3D-l:libcrypto=
.a,
tools/testing/selftests/Makefile clears MAKEFLAGS with override when
LINK.c is empty, demoting CRYPTO_LIBS to an environment variable.

Because tools/testing/selftests/bpf/Makefile does not forward CRYPTO_LIBS
to bpftool, CRYPTO_LIBS :=3D -lcrypto in tools/bpf/bpftool/Makefile
overwrites it.  sign-file links the requested library while bpftool
reverts to dynamic -lcrypto and fails in a VM with a different soname.

Passing CRYPTO_LIBS=3D"$(CRYPTO_LIBS)" to the $(DEFAULT_BPFTOOL) and
$(CROSS_BPFTOOL) sub-makes, like SKIP_CRYPTO, would keep both binaries
consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229045308.6828=
19-1-vineet.gupta@linux.dev?part=3D1
