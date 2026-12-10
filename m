Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935431;
	b=D+7BYbBydW0cEjgWdoh/XwD1hiIjKzZAQp0G4iZM75oRSHcqGD/rfqsixpXmFoNOMcFr
	 VFaEOFuvu/id9Q6xRC9hJM+SG9ZaeeYt9wBrIoKLrhn41OL8sDHXBkRCdeN4cr9taIGLB
	 t2Yhs+nHSiycXX2sq0zNvuuy6gc6GWRmSt/dkPTjw/cvhYfWTopYrMDzZH/mFqcyW0O4g
	 /izILAqlKByGi0Svgf3OVdul5rR3YtnP7ANhyhQKAisGohUPqlvgNKgE7fKD+5N4vH1Up
	 3AzmVI8zQ8CB0cbXzFat+EWvgV2kVWRCTUTRYDxDgg1FEPf2jpv0+RaWm0KEVmWSW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6DAIZYwt1ItmRwsc8bUbLHSaJjAjeqx6BGzENh3hAl8=;
	b=eH0ZYfDUIXqgmOuvqNoeqW+vP3iDKKcDME3ju2DnByphreFYMODFECKYhhNtMRUH0bi7
	 wxHB3VIcgf6HhdTTV30he3MEjQCBh76sGqEYLuLhqd0tdxV51K5Ip2odlLUYno4EsVcfn
	 opJrZa1+Bp/HqwKhzGQTpOeMzCUoF+aAWVb+pG29mIg12N01j+QrlXbJaS46qdj02PRAc
	 pnePGfrC7emXohrOPu9UuvNAIrLeFP8CVrNKDzbYaRT7Dj3QwfRuY/tF3KSfOFrw9TJfj
	 x+VRB4c8RELYvrDa7v9W1tkL1NO8vP+VuX0+932ykpHrBc8U0xi6iBd/+YxQ3W9ARGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/9w8vI2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82893606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/9w8vI2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BBA21F0092B;
	Thu, 10 Dec 2026 20:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935431;
	bh=6DAIZYwt1ItmRwsc8bUbLHSaJjAjeqx6BGzENh3hAl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A/9w8vI2xeJf4BDnv59+/lB9vMNsgddxQjie25yQ48PY9epMIkgjyzgmPOcgcSyQ8
	 0nRVbnEj0snw+TPwmCGkkuIOXRX6qS7upSeErcmoVZiLHKM4Dzk0YdDyVtS8Ak1JHO
	 8U92Z9RegV7gT63Wfz709IBI7x2UW9TrtROhy9KTCkAl7Afgn/+27Xv9fHIkNkZn5d
	 609aOxUfoCyyVLcj9PKIBM8BEtu4q4hjjNrQNKKANM37XyKvBX3Xyxn+cWhV63cMdd
	 5qwgFgCFWN/cn8a2igIEwxe3AguQEJiJKhIDORylCmneIyRGdJGSiIRUAAFWUW7kEt
	 cDA4e6E2RblcA==
Message-ID: <sashiko-outbox-262046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 3/4] eth: mpnic: support configuring the RSS
 key and indirection table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Zahka" <daniel.zahka@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261209-mpnic-rss-v1-3-76f5baa71327@gmail.com>
References: <20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com>
 <20261209-mpnic-rss-v1-3-76f5baa71327@gmail.com>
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
Date: Thu, 10 Dec 2026 20:43:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] eth: mpnic: mpnic_get_rxfh_key_size() exposes 2 unused key
  padding bytes
--

commit 56a59e966d92b959ba46ca31ac273956659d076e
Author: Daniel Zahka <daniel.zahka@gmail.com>

eth: mpnic: support configuring the RSS key and indirection table

This commit adds ethtool_ops callbacks to mpnic so userspace can query and
update the RSS key and indirection table via ethtool -x and -X.

> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c b/drivers/ne=
t/ethernet/meta/mpnic/mpnic_ethtool.c
> new file mode 100644
> index 0000000000000..a299dd785f128
> --- /dev/null
> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
> @@ -0,0 +1,83 @@

[ ... ]

> +static u32 mpnic_get_rxfh_key_size(struct net_device *netdev)
> +{
> +	return MPNIC_RSS_KEY_BYTES;
> +}

[Severity: Low]
Should mpnic_get_rxfh_key_size() return 54 bytes instead of
MPNIC_RSS_KEY_BYTES (56)?

In mpnic_csr.h, the hardware RSS key spans 7 qwords with
MPNIC_RSS_KEY_LAST_MASK set to CSR_GENMASK(41, 0), giving 426 key bits
(DIV_ROUND_UP(426, 8) =3D 54 bytes).  mpnic_rss_write() masks the 7th qword
with MPNIC_RSS_KEY_LAST_MASK, unconditionally zeroing bytes 54 and 55.

Because ethtool enforces an exact key length match, advertising 56 bytes
here and copying sizeof(mpn->rss_key) in mpnic_get_rxfh() and
mpnic_set_rxfh() locks two dead register-padding bytes into the userspace
ABI.

Returning 54 bytes via ethtool while keeping mpn->rss_key padded to 56
bytes internally, similar to FBNIC_RPC_RSS_KEY_BYTE_LEN in fbnic, avoids
exposing those padding bytes without causing an out-of-bounds read in
mpnic_rss_write().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-mpnic-rss-=
v1-0-76f5baa71327@gmail.com?part=3D3
