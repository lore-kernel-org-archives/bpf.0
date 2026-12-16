Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447961;
	b=wTivStXS2lAnqvFmMW7oIx0FY7lUHl9SmbmckPhSn9P376uflOOQencpyP6rpZx+KC5D
	 lPj0G5RbX1aEjhk+VB4r4kjNkRy7914+0Qa3O6+HbTlkUaJcOe3e3GlYAI63wogS6gAgo
	 uxqZSP4zdjI5RYTSIY7p9J5318qaZlDS9O5urBB5y4ERZ2AZ9W9x3hjRdmRS7b/B95XB4
	 NaJs5lO2PTK2udwXMuc2ZYCoI0EGuPJ7+qSUwumHvCceGxVrpxDWahT5rO9eiTf+pKKQv
	 T6duTxb1kNPwQAQaRZ9eVesReapwm+EVBS1BP7nlEJJJZ893L1OwJDlZkt5gYDEWVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EejugM4mHjzUGPcwL5Ldh0fR/TIm426RVjuyml3Lbk8=;
	b=jG3YjXIbtCz7OWaJmdCC8LjDYT2JfnEB+P0xgOjmnSsZEZSQzJh+a95LjGTZ9g1zAHs4
	 J8XYkVXpbXA4cslpW4nRSlX6+dKWl/ty1gS6ItC2t4lV6a8+TDEumT/gWUkzLAyjKAdTo
	 M0a6BXJd6FgeW4cFtTDH3ltOUC39FUwXlfXcw2Q26u+giFdCTpLwsO4C5ON6dcSikFuAA
	 FqGCRq8bR5hkagj1uURjWElFHga/hoXlspCZ/k7Ppu6LTJLao6AYcx6fS6JVKUaAVUKtI
	 Ufrtcn2Nrp1jS95Tzv1F1i7cv2cnjUhWS718G/viP7+82pWBER51ccDygcDY4v7YCOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NijDGDo2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1AF606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 19:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NijDGDo2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FF4F1F00936;
	Wed, 16 Dec 2026 19:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447961;
	bh=EejugM4mHjzUGPcwL5Ldh0fR/TIm426RVjuyml3Lbk8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NijDGDo2hna/vyvGPq9MFNTQNROUhu91PqWaWQoDFdIyZYPc3H3PpIO2foakQznoH
	 C61TW/jcOFK9pMadaik/K6RAI/MkZyop1QXkJZ1aM6uOAKjsaewDZv33ULf9TQn1ml
	 IU3rsfKGqqsNsXEiPX718QyorSKTEr6ZVf4xKRfMGk4DZQnssBSq+HPW7Kagk6B/BU
	 sKyxLRmxc0KZtA8ooPlzrHCw68KsqT7yYYgdMtKS0O0CofAQaVcMewoMsy1d8iydIy
	 XpS1EZFIPiwE4/zw4AkihZ0lKwkPxtC86S1jtTo7OO1oLt2VPZAdnVkaBFfsqcju/b
	 5f0MANJ4g/zTg==
Message-ID: <sashiko-outbox-273702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 2/9] i40e: free the frame copy when XSK zero-copy
 XDP_TX fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Graeme Smecher" <gsmecher@t0.technology>, bpf@vger.kernel.org
In-Reply-To: <20261216185622.5655-3-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
 <20261216185622.5655-3-gsmecher@t0.technology>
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
Date: Wed, 16 Dec 2026 19:06:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] i40e: missing Fixes tag for fe63ec97e394 in i40e_xmit_xdp_ring()
--

commit 40b8b06ed7297113827d257de068092ab0ba75d5
Author: Graeme Smecher <gsmecher@t0.technology>

> i40e: free the frame copy when XSK zero-copy XDP_TX fails
>
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If i40e_xmit_xdp_ring() then fails, because
> the ring is full or DMA mapping fails, the copy is leaked. Free it.
>
> Also clear tx_head->xdpf if DMA mapping fails. AF_XDP Tx can reuse the
> slot without overwriting it, and cleanup would free the frame again.
>
> Compile-tested only.
>
> Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>

[Severity: Low]
Clearing tx_head->xdpf on the unmap path in i40e_xmit_xdp_ring() fixes a
bug introduced by commit fe63ec97e394 ("i40e: add xdp frags support to
ndo_xdp_xmit"), which moved tx_head->xdpf =3D xdpf before the DMA mapping
loop and added the unmap label.

With Cc: stable@vger.kernel.org and only Fixes: 0a714186d3c0 ("i40e: add
AF_XDP zero-copy Rx support"), backporting to kernels older than v5.19
will conflict on the unmap hunk and that commit is left untracked.

Should this also include:

  Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")

or split the tx_head->xdpf fix into a separate commit?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216185622.5655=
-1-gsmecher@t0.technology?part=3D2
