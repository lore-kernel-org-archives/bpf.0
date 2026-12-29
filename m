Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584146;
	b=qnIyhXvly7ixnwnvsgY6jm3y/HhSyVr2t7+oEFxDSjTJO6To3DNlVAG3lwPbRrLnsJ1R
	 WS+GTWKx77XpBMacByCWq7EdgLQ8A3v69lrDobkQu9cSUydD80fGVoD6UrDRkpQ5Dwni6
	 92MPOyRG4Pdcxxla8lzN/aAeWyjm39B4CHSEDYGp9WcrO0l9ZS1UbApVK5Rq7pnIk5E8t
	 IEVeVSvYq46D2iBwtXgX4bSakmkUXjR6vVxLS5npfR1oTGKMAw7IJVORiwICLstkD5Xoh
	 ctNqguNreyXbyUZ0QuQkNsVFC7ezb+/EIUH51iCqcx6DByKXk3MzRizOfeJ2dggDmHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v5qS/ehdU7eewik/2gyjal8i2eGPN9RmprW3xMFQ7gA=;
	b=0VqeuBz8kpA13bSsCYPTxFmNQdMIKTF01Cn8+TgSE40Kn/BVKhaoW4YMljYd1BOeQYLE
	 xwSkhIMevj5+yuF+LvRn1Ed58baoL8q6nLp2UzSJuoVK9icbofabST5F4+fvuccnDvFg6
	 bYsapIB4TCovG6cZOUggFEJSOIDwWfdfZ8leIzkCP3eALECw5bOYEmV4yMpSqLLQOl+rs
	 RZez5LAuPMmKuiXDuN6vooJv5Qlv9g2ZtwMNLbxpsCB7CJ/b214vlL9AndSe/mEPXr7ZT
	 ncmFn8l/aTRH7Kx1vM6haBCKyUnB26t9cO+yAf8nkK5CeOCJJYXZflk4UKSXoPwvGEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbRjhL1k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1DC606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbRjhL1k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380A31F000D9;
	Tue, 29 Dec 2026 22:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584146;
	bh=v5qS/ehdU7eewik/2gyjal8i2eGPN9RmprW3xMFQ7gA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nbRjhL1kokBRau8SZz8+Q7ibdzj2gslcbDwadzmhB6txyRpPrleYienS9y4Epos5e
	 YzDprJCjWtgxZoF1+lBzc4BEBLmNfOBbk3z8/lIp+uOckFWMT4g7V7C4Yqf+4j+KYI
	 wb5gERibkDvI0O3TeQ9OJIoNkgg2WNCU/ESFO0WqvpB+g5koJXxp0ekduQyBw8u0qX
	 j+hypjJIbxDPbYnBtfMgokZ3SjMc9TQf2A7Suh/xYg7uPjYvmxegGkHzbdmiePPcSU
	 lvCQd4fRBmYi/iE4xbix+ilI3H8YhQdXMFehE+bFhZdDQ36xuLni3LNheGSRQQihwy
	 CihC+hSGTHI7g==
Message-ID: <sashiko-outbox-292136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 2/4] selftests: net: udpgro: do not attach an XDP
 program
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VmFsZW50aW4gRCdFbW1hbnVlbGU=?= <valentin@devling.xyz>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261228224107.3297441-3-valentin@devling.xyz>
References: <20261228224107.3297441-1-valentin@devling.xyz>
 <20261228224107.3297441-3-valentin@devling.xyz>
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
Date: Tue, 29 Dec 2026 22:42:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/net: missing Fixes trailer for commit d7db7775ea2e
--

commit 8cd608cb5c69bca56bfad7ceb17f67cc6b57eafa
Author: Valentin D'Emmanuele <valentin@devling.xyz>

> selftests: net: udpgro: do not attach an XDP program
>
> Since commit d7db7775ea2e ("net: veth: do not manipulate GRO when using
> XDP"), the program only turns off the sender's segmentation offload. Use
> ethtool for that, and turn GRO on where the scripts need it.
>
> With the program, the next patch would let GRO merge the tunnel packets
> of udpgro_fwd.sh, as with tx-checksumming off. udpgro_frglist.sh would
> receive nothing: its tc program needs checksum-neutral addresses, and the
> script uses others.
>
> This patch was written and tested with the help of an AI coding
> assistant; I reviewed it.
>
> Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>

[Severity: Low]
This restores GRO in udpgro_frglist.sh and in the UDP GRO fwd perf test
of udpgro_fwd.sh, where GRO was elided after commit d7db7775ea2e ("net:
veth: do not manipulate GRO when using XDP") stopped enabling it on XDP
attach.  Should this include:

  Fixes: d7db7775ea2e ("net: veth: do not manipulate GRO when using XDP")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228224107.3297=
441-1-valentin@devling.xyz?part=3D2
