Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507359;
	b=LhJ6lI09/LjyaTfUz9TobFc0BSHEaMBjEC2npUR/wGClf1OeprRPbZBhIyjiWqNTzDnS
	 K7H2FU4DUq61jGYP4s5NZ2scBEnVXCdnt1iGj9BO78fEO4rSawTmSfm3Njxc8c/Wt7W6p
	 Vy2YwM0iBGfiqnzGvovhzcCyNLLOQQfBWlRU2CyrXyVT8W8gFv8Av7ApN4Irv2XfxE1dH
	 eYrG54f1G8l1dQT1YPxrlF4fMMERmgPiCIDxPE8dq7BDDgdVCIEVDRWgok/SlFp3GLuuT
	 APRr/mQOn+9kzUQay2MLhPjJDCNIaNQjjiQ/ein5wPluficzsWrOKGrfKQ7rRr0Iewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JejUDtqjhzR4jD7EikXphgBFHJ+3cVVO9cBuai+Ycy8=;
	b=BDftvzQRDv9ErS0dNbSTv90/MPYprg8lY75UzPwX7J+NcXWhdKwRoezPYyXBdIxrGsgt
	 pzaqsHg2LMFuzw9GOU4v+n7moazS5oCTprzrVdNqs4PTnGGhO5C7Hd3ArMm7ZM11UwExj
	 siubi0rDTwrxdHy4xI+wYHQ9lVKsbGpv4dn1wH+6YDQzSzXXZm046Go0BKSof0Tvjn3n2
	 UR7kW65gmhDrNR2Enyh+OY2J20ndnz6WtRcWMLYTWxY+mzdVB8u7doCii/6u7Vd66nn2W
	 KhKK3GbKvONlYhk1K4ccFH8DLhbIMyez/8/RSs/GQYGWNFU3XQ2B/dQurKq+kQhymZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM1LySAY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4A8606A31F;
	Tue, 29 Dec 2026 01:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM1LySAY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AB891F000D9;
	Tue, 29 Dec 2026 01:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507359;
	bh=JejUDtqjhzR4jD7EikXphgBFHJ+3cVVO9cBuai+Ycy8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KM1LySAYGCU5Mqd3PfTsJ5+Od1q9lrNdllEz91QH2hjBvRg4Tw3ba86uVC0CGPmxV
	 dmzbfrAXkf8zq663kdQAVJ+utUlZlzk+qy7ZocmSUsMrmbnYtU3F8AFlPrpIlon0aN
	 Va8g7rVUkYc8d0bcWBd+U5A3EsJfApSbkEHZlY6lfrwq5fk37TNKzS8oaLlyBNt02b
	 wp+OjbZgg+6HycRUgDC5eHrKO77ZUUHT9UP+lBMm7Pxbame2Bi9FvVz4k5GveKpXTG
	 CXt9HHM2ULsE4YhSwcELFqGOoudD3s9DjZ6JEJ9+gqaBV1/nHNd4XdeYEY3t5CXc/k
	 IwggzXIXvXJWA==
Message-ID: <sashiko-outbox-291031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 1/2] bpf: Leave the RCU section of a test run after
 a jiffy
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SmlueXVhbiAoTHVrZSkgTHU=?= <t@luke.archi>, bpf@vger.kernel.org
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261229011511.24743-2-t@luke.archi>
References: <20261229011511.24743-1-t@luke.archi>
 <20261229011511.24743-2-t@luke.archi>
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
Date: Tue, 29 Dec 2026 01:22:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: multi-line comment style violation in
  bpf_test_timer_continue()
--

commit 5a008bf949f8e3a379bd7f23a0770bc596eab5d7
Author: Jinyuan (Luke) Lu <t@luke.archi>

bpf: Leave the RCU section of a test run after a jiffy

This commit records jiffies when entering the RCU read section in
bpf_test_timer_enter() and leaves the section in bpf_test_timer_continue()
when jiffies has advanced, in addition to checking need_resched().

> diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
> index 8b8c4e9ded9dd..12952ae959f16 100644
> --- a/net/bpf/test_run.c
> +++ b/net/bpf/test_run.c

[ ... ]

> @@ -67,8 +69,11 @@ static bool bpf_test_timer_continue(struct bpf_test_ti=
mer *t, int iterations,
>  		goto reset;
>  	}
> =20
> -	if (need_resched()) {
> -		/* During iteration: we need to reschedule between runs. */
> +	/* Preemption can clear need_resched() before this check, while the
> +	 * RCU read section stays open. So also leave it when jiffies advances.
> +	 */

[Severity: Low]
BPF code uses the standard kernel multi-line comment style with the opening
/* on its own line and the comment text starting on the next line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229011511.2474=
3-1-t@luke.archi?part=3D1
