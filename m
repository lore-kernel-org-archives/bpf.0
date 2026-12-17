Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528507;
	b=ZfzYL/Z28HDR6S+V8OPDY82+HY3UcAB38U/EVgAVpNIcolYHdm/d21ok93oxKmqFJYOL
	 UxGtiBpikhnlyc3QXAUFiVnqWAAD4uXBq4rireC1uo0/BTsPXJU23IXXgDYKgfEWeUYYV
	 c1g5Ds89jfEBp5VXQd7X9TlwTT4Q5ATj57SMdZ7ThOC0FCOGoU0jNmHxDvr3kNN+A/yZD
	 UGumUPkcEd5kAOrpEWCDxXlBwwAMQLyHKu2Qn9AZjRnyVtXsjfb5X8PYUFURrk1/fUKdT
	 SNcLrV16lga5KRDKfvIaxbjukgDKN+ADZWS/Uxn+v2hE5iOld5bcTo/u6bfe/ncJPrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mypL4CieoeIQV9ZJC44pWBNZd7EMqZS0bcsPIAQZdhY=;
	b=AoLZA/2SkQsel5hdUH1Sw5PoWo+Lblih/xwBMjJnSXLSQKZe5ouOXaA/a9QwNVePw0Ae
	 KXoTxj7uIQNB+G9004GynGPRbAdluWFVz8EOQrGN9MvNrm/MVwAKhvrMhFKTCeVYSLu4u
	 6x9Q2cdDuv0fJn1ETIOgHCUqp0+/6jDQJ5vpqQTJAltIg+6lAhMZVJrQzcym7OYQLPMaU
	 JBHOpJTenUgaGuOUlH+3vwSGfdiWQGrPFsUF+wyUj8Lv5nnFnANZ667vJgZFSvJfl+WYP
	 blSYE0qaIQ+zRkvyNzfoQfw8pjY6uv2jmgWItczlsAnFAwLMNAfP44xFgao4UHj/mYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcwHKrYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40180606A32D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcwHKrYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F701F000E4;
	Thu, 17 Dec 2026 17:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528507;
	bh=mypL4CieoeIQV9ZJC44pWBNZd7EMqZS0bcsPIAQZdhY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PcwHKrYggr1mk3ZD2Jlncj0ftxPnwQ4BYr7uzrLPUPuBEqy66SG3wSEKcrPzp+2Ih
	 fBcUL5CxC0k9h28nu9ejYhahCcbt6uOnC06yNp88VrQhX0y2+FMCwZOeRfjACHfeRn
	 A+wcahtF4txFOj+2t6X9mTh96XBv2/2LG1bXP8sSjVgb1AaGjbRadTYrAtdqiq9Ury
	 +92OUWs4DE7Dobe7RjYCOallMPeYiea3Y0jyucb4tpoiTToQmdWjCOVpYajEB5faG/
	 2B5ZNi1yJYgmST92dqTQoGTBXTR+1DlV/F2femVBcjVp3ZdvJoyzQy/028OLxdDtOD
	 nCWalpJFlLn3A==
Message-ID: <sashiko-outbox-275768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 20/36] bpf: Free a typed arena that only
 failed loads have used
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <bebff9edee9e073597fbca4bf1f743e0b5682e8c.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <bebff9edee9e073597fbca4bf1f743e0b5682e8c.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:28:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: synchronous per-region synchronize_rcu() stall in
  bpf_typed_arena_put()
--

commit 257da75a02711e932ef2a5062c07d20f45485586
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Free a typed arena that only failed loads have used

This commit reference-counts program loads using each typed arena and adds
bpf_typed_arena_put() to tear down typed arenas that only failed loads have
used.

> diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
> index d22fcc431ce2a..c4a8f5a74d596 100644
> --- a/kernel/bpf/arena.c
> +++ b/kernel/bpf/arena.c

[ ... ]

> @@ -678,6 +689,25 @@ struct bpf_typed_arena *bpf_typed_arena_get(struct b=
pf_map *map, struct btf *btf
>  	return &found->ta;
>  }
> =20
> +void bpf_typed_arena_put(struct bpf_map *map, struct bpf_typed_arena *ta=
, bool success)
> +{
> +	struct typed_region *r =3D container_of(ta, struct typed_region, ta);
> +	struct bpf_arena *arena =3D container_of(map, struct bpf_arena, map);
> +
> +	scoped_guard(mutex, &arena->lock) {
> +		if (success && !r->kept) {
> +			r->kept =3D true;
> +			return;
> +		}
> +		if (!refcount_dec_and_test(&r->loads))
> +			return;
> +		list_del(&r->node);
> +	}
> +	arena_unpublish(&r->base);
> +	synchronize_rcu();
> +	typed_destroy(r);
> +}

[Severity: Medium]
Can calling synchronize_rcu() per typed arena stall a failing program load?

The verifier calls bpf_typed_arena_put() for each struct with special fields
that a program uses when the load ends.  When a rejected program registered
N new typed arenas, teardown blocks on N sequential RCU grace periods.

Deferring typed_destroy() via queue_rcu_work() after arena_unpublish(), as
arena_map_free() already does, would avoid blocking failed loads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D20
