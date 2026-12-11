Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021084;
	b=pfHj2mhoUflGYbCq8X+EC1/Mt9Ll/IvlZKhdF7J8TSTJnYranu+jiZQZy8+vq9WFKKAh
	 LkWUpqMtZZHH0Rh9bfHg1nB1QCc+OR0xWuBrzd6CqDdGj/wdDYrHoD9lLITJ3JUNBiZRz
	 7MxIST6EDraWRF8DBw91Db/Wb90zjQVaUd2RAp7jaU5VPXG1n3gcoWToBczI+c1CNBVqX
	 Q3J6TPlhEdRF80UDBA15pPruQc2w8Qs9SOwN+9hdFPiyuMkurSQyTwlfMEX2tPKNbIYt7
	 cUU8xyo8fu2UldwjGq497yZ1F8lmFalIKbJHxkwO5xMfbQ5LR77dp5UcwaW7pCTqncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5KUfrocBKlBOx2N7+QFdoEccrlmMGh6nYw8oScgsVj4=;
	b=Oqk7WiJ9TqeiQvXAVR8rbcaM87RrdkyMRGlZTGWz3PHEYl8F9olujqN8uApIe8HrHoiD
	 qUvrw5gUUghmXSJAUwEVxO7XJBFeIl571aJSrKCK19rAjO1lbRUmsRSbwAjCmmRxpVZo+
	 AfOMzoEvdm3z6I1DLCG4gR8uGs9HbKHzBtsTfRhlu6I6I5LhqnW5sdAWwNiwQ/usOsdie
	 3gFqRWk1oIXfdBjB0PHU6uNwuEJrwndViftSAstGmK+RVId/ZFjV+rQn1m4Cz2tjXlW+t
	 PJVgoCGjn6fSZmN6KDUZJ4hs7iTDOH9mypyL+4Mhln2S2sThcvnYJC627z8pMxSSHOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEU8HBLW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D78B606A32D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 20:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEU8HBLW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1781F01562;
	Fri, 11 Dec 2026 20:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021084;
	bh=5KUfrocBKlBOx2N7+QFdoEccrlmMGh6nYw8oScgsVj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gEU8HBLWrI6mR9HwT3qvKLpsdLuPd6oq3suoxWnj1aJXMV5FIDVb6bS7papUH4hbQ
	 h3+USAwQNKkXIqgwvJFUtk2xB9HKOxEDaNMXn3uET3jVoturmjo60ax5tMp1ltht+O
	 iFCWKAULErrLoTnImRmwHpToJFU4vRwGSJs2brYKInG1Gha06XxH0kbFyakDYm88fH
	 c4UxhG0jcDI3pL7gISDJoMN/TLfr0OVbG7NRx/htqyHCvI0rE96S/h9SYjMPIKpTke
	 q/TorjOnIlekcyaxodNVoR+udbA0zRbq3Li5kDQasyWVbxc68ZFUAN18nBczonzSKj
	 afMx1E44yf0SQ==
Message-ID: <sashiko-outbox-264532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 04/13] selftests: net: add an option to send
 a frame in xdp_helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tianyi Gao" <tianyi@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <84e158f712dba8efe10ae24add474656008841ce.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
 <84e158f712dba8efe10ae24add474656008841ce.1796916434.git.tianyi@cloudflare.com>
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
Date: Fri, 11 Dec 2026 20:31:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: net: 32-bit off_t overflow in send_frame() mmap() of
  TX ring
--

commit 785e37496a77666ff1c283440cefed7079c56eb2
Author: Tianyi Gao <tianyi@cloudflare.com>

selftests: net: add an option to send a frame in xdp_helper

This commit adds a -t option to xdp_helper to send a hex-encoded Ethernet
frame through an AF_XDP TX ring in copy mode and exit, and switches
argument parsing to getopt().

> diff --git a/tools/testing/selftests/net/lib/xdp_helper.c b/tools/testing=
/selftests/net/lib/xdp_helper.c
> index eb025a9f35b18..87b45f0538ee9 100644
> --- a/tools/testing/selftests/net/lib/xdp_helper.c
> +++ b/tools/testing/selftests/net/lib/xdp_helper.c
> @@ -19,15 +19,65 @@

[ ... ]

> +static int send_frame(int sock_fd, __u32 len)
> +{
> +	struct xdp_mmap_offsets off;
> +	socklen_t optlen =3D sizeof(off);
> +	struct xdp_desc *desc;
> +	size_t tx_sz;
> +	int ret =3D 0;
> +	char *tx;
> +
> +	if (getsockopt(sock_fd, SOL_XDP, XDP_MMAP_OFFSETS, &off, &optlen)) {
> +		perror("getsockopt failed");
> +		return 1;
> +	}
> +
> +	tx_sz =3D off.tx.desc + NUM_DESC * sizeof(*desc);
> +	tx =3D mmap(NULL, tx_sz, PROT_READ | PROT_WRITE, MAP_SHARED, sock_fd,
> +		  XDP_PGOFF_TX_RING);

[Severity: Low]
Can this mmap() fail with EINVAL on 32-bit glibc builds?

Neither tools/testing/selftests/net/lib/Makefile nor lib.mk defines
_FILE_OFFSET_BITS=3D64, so off_t is a signed 32-bit integer on 32-bit glibc.
Passing XDP_PGOFF_TX_RING (0x80000000) converts it to a negative off_t that
sign-extends to 0xffffffff80000000, making mmap() fail with EINVAL.

Because tools/testing/selftests/lib.mk already defines -D_GNU_SOURCE=3D,
calling mmap64() here or adding -D_FILE_OFFSET_BITS=3D64 to
tools/testing/selftests/net/lib/Makefile avoids breaking xdp_helper -t on
32-bit glibc.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796916434.gi=
t.tianyi@cloudflare.com?part=3D4
