Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847534;
	b=y3VZLb4Tabnw3J4qI/HbjZY9PAaDU7UeCXw2m4Ug9NZ+A6gAmmYD3AVhA28wHfxQ8VRg
	 5CTNWToTJ9n3DOtECs1xPH//RDefD4nLxSCN0dKF71H14ovCpPCCXAMr/lM9xj8QzaICR
	 rVA/r/0NaBXPk9t//e/puJWb9dD/RCk+U+bi10y8jNNqQCljqK7qG00M21YQP7rw1J1OO
	 Jg92PeJafVhiHLP9JLSv21srb+Gn2/FxmZoKR2L3Kt2+eFmUgMsjNCKLD+No7wpikmpYn
	 cdraGytSLETK1gfoa+lp626prtX+dnjGeEwcVJrqc1+RJ6sS2AL0ETcJEjSrVShb/Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q7cfHMFk+p9teN87S7x5hoa8/bqP9Af4jYDpXqwyx4U=;
	b=OT1tz+MWn6N0O1Ok1GG42uXjGi9Fx7lFW2nqPVVUMg683OxmPm772Wf8LHEtxx6ZhUJF
	 Ob/+5P/9AcyPwcbjg2/19uSYiD2V41PxLuBaDN9cPYjXro3wb/h4Dkp7C7H+xNfkiBZsN
	 K1iHEgaMlO6/EdMOsjSk9kxfuRxwpGtUlwpQmz6wAn4cbX+tS3/XaSbO1jW8/th8mzIC/
	 wFI8JGiv+QNWGDwHJdIsVBEUchk3tEbywS6QdrEALzdUffpyRmdLdyOzkfSxdJ/hA9VdC
	 YweH11FI46rWjMSAf0rHtXmtgWmm/7pLuj0IFYHM6rKgWFj8WyyK2ao7lgnrN1P3g0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPbl4cSC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62216606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPbl4cSC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B341F000D9;
	Mon, 21 Dec 2026 10:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847533;
	bh=Q7cfHMFk+p9teN87S7x5hoa8/bqP9Af4jYDpXqwyx4U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gPbl4cSC1K7VhjGkbcVlaDhIR/qqZuWprF7gGDegR/6qITbEphcqctBiBsrXhiKgp
	 VKJAFzmeqkivUOF2Uj0bV7XyIrQIRq/zIj7w0ml3Liivsq+j3wP/q5pKky3vl9n4yU
	 n/m8OSapKJf83b4EoTXWrTsZ6+QvhnTlrJAei9VdXgoZUYPwJvw0YsVJR4e5E7RcP2
	 +WzP7Xx9c5D4Bc1kHSYDAUKc6oHUCt1+XB14hg5e5iag8hgqSFM4nhtCP6Jv4NpkYd
	 7ounHG98ELoscK9DnnyQyP4I6+YfP5VczTaQOLW84hCJ09HfnuN6XvZs/3CzyB4D9C
	 0hq+Xb4qI8Iew==
Message-ID: <sashiko-outbox-281412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next] bpf: Use synchronize_net() for XDP dispatcher
 updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f@linux.dev>
References: <20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f@linux.dev>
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
Date: Mon, 21 Dec 2026 10:05:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: undefined reference to synchronize_net() when
  CONFIG_NET=3Dn
--

commit 1995f078a20212555bbbab0359e02d43c2dc1545
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

bpf: Use synchronize_net() for XDP dispatcher updates

This commit replaces synchronize_rcu() with synchronize_net() in
bpf_dispatcher_update() so that XDP dispatcher updates expedite the RCU
grace period when RTNL is held.

> diff --git a/kernel/bpf/dispatcher.c b/kernel/bpf/dispatcher.c
> index 79f0c222c5834..feb15d2c11307 100644
> --- a/kernel/bpf/dispatcher.c
> +++ b/kernel/bpf/dispatcher.c

[ ... ]

> @@ -128,7 +129,7 @@ static void bpf_dispatcher_update(struct bpf_dispatch=
er *d, int prev_num_progs)
>  	/* Make sure all the callers executing the previous/old half of the
>  	 * image leave it, so following update call can modify it safely.
>  	 */
> -	synchronize_rcu();
> +	synchronize_net();

[Severity: Medium]
Does this break linking when CONFIG_BPF_JIT=3Dy and CONFIG_NET=3Dn?

kernel/bpf/dispatcher.c is built under CONFIG_BPF_JIT outside the
CONFIG_NET block in kernel/bpf/Makefile, and CONFIG_BPF_JIT does not
depend on CONFIG_NET.

synchronize_net() is defined only in net/core/dev.c with no !CONFIG_NET
stub in include/linux/netdevice.h, so builds with CONFIG_NET=3Dn fail with
an undefined reference to synchronize_net().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-feat-xdp-d=
ispatcher-sync-net-v1-1-e0ba1265669f@linux.dev?part=3D1
