Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383937;
	b=aFwKxpzKT8Tt/FBpu7qGk/YXHvCZr5tLasRC2pd0BlNhRtyksHPrvwGeWdud5iCJtBcr
	 878u51Tdb4JGPJsDh4dINGprq7vTKD+h1xUEluaOJPbYgbEubpsWihQCiENFNSRVro0hB
	 Z/QbAAGJlXtsE8+7cuPFNlqdSI/UeSgP9Khm2PEiM1AagKIRew2KabA9ObLYy4o+OyjLa
	 j8y4BbbTkhcyJS5vWctNA8QXwWj3WSjZgp2fwpNf5cK5J/t5fCc+TFYqtWm6nXwvG4xAe
	 10W8Gwc5PXmEq1Zaf8d3dwgIaY8Pf8zNykl5zTMHYYZwOdBODYeNMaHbzU+YuFJplCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383937;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FuPFBTf9gIAntO9Ngq+hUb5o4tCauXer+t374WbndL4=;
	b=JNBSmsG1Fr6pl0GHGp2wKmLP5XAqhhHFDyIP/UtO5BHXtq9rfdgJI/WWzxKO9+p3Sk9x
	 G+9fLDk0b6JNpXw19ahSZw5hPhj8P7HAomLW5Y9M7kYT4JuRqs2KDsT+phfwXsysyY5E0
	 86RfoQCmc9AlE1liFeBdkI6tDTHbh0ZLEr1KMSfWC8/l+C7x0hRsdhwUHMzuuF2A5wqOF
	 eV9hdqM5iEEwVJuY8dKyzma31Cy8Loz4BQaentNCOX7gqwDSfl5W22yThVpKsKaptEABC
	 3j/mlz1RvG011UuWEkTbuyxWOSKx2FpqEqZCtG9jOroc1V0FwZihv5NoSq4jmdkQgZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkCx4nwN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0D0606A330;
	Fri,  4 Dec 2026 11:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkCx4nwN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00F6B1F00931;
	Fri,  4 Dec 2026 11:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796383937;
	bh=FuPFBTf9gIAntO9Ngq+hUb5o4tCauXer+t374WbndL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JkCx4nwNk1IRjLmIg0v/PXLyob5FLrNQ3dHngI0vhxeCOVYLu7w0Fu13Y1BMJohmT
	 K41cMXkcyOf5ykFLJA1r1DpaFUSFAuRzcl8kqFanhWdbNKQ2GkWzwFJ6yVit3SZdSt
	 YV9AP02GEcBEEHrHu1v7RRUMA9hUleS7Twa1EkXs2/xe3aU8bmV01Ip/WDlW2j159X
	 wEqOjAZ0ikFAlXkuauEuapOpZ4lWjfh/36CaOJY+XFR+Wj+PdhI7F2vRwrQ+P0GBoN
	 Y5qpdcvkMYXjUNHKp4thvnnQckankTGj4KkLkzWknAI0i8HPE2nDGu6kAWJZ3lsVi1
	 iVmB48xaSWbiA==
Message-ID: <sashiko-outbox-249687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] net: mana: add XDP RX hash metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shradha Gupta" <shradhagupta@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261203113055.431519-1-shradhagupta@linux.microsoft.com>
References: <20261203113055.431519-1-shradhagupta@linux.microsoft.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 11:32:16 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: mana: NDIS_HASH_IPV6 shadows NDIS_HASH_IPV6_EX in
  mana_xdp_rss_type()
--

commit a23000e64af6f7600430222158d1aa0f1d0fc454
Author: Shradha Gupta <shradhagupta@linux.microsoft.com>

net: mana: add XDP RX hash metadata

This commit exposes the hardware RSS hash and hash type to XDP programs on
MANA devices via xdp_metadata_ops.

> diff --git a/drivers/net/ethernet/microsoft/mana/mana_bpf.c b/drivers/net=
/ethernet/microsoft/mana/mana_bpf.c
> index 494267b3069a3..5aec18b1940b3 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> @@ -10,6 +10,54 @@
> =20
>  #include <net/mana/mana.h>
> =20
> +static enum xdp_rss_hash_type mana_xdp_rss_type(u16 hash_type)
> +{
> +	if (hash_type & NDIS_HASH_TCP_IPV4)
> +		return XDP_RSS_TYPE_L4_IPV4_TCP;
> +	if (hash_type & NDIS_HASH_UDP_IPV4)
> +		return XDP_RSS_TYPE_L4_IPV4_UDP;
> +	if (hash_type & NDIS_HASH_TCP_IPV6_EX)
> +		return XDP_RSS_TYPE_L4_IPV6_TCP_EX;
> +	if (hash_type & NDIS_HASH_UDP_IPV6_EX)
> +		return XDP_RSS_TYPE_L4_IPV6_UDP_EX;
> +	if (hash_type & NDIS_HASH_TCP_IPV6)
> +		return XDP_RSS_TYPE_L4_IPV6_TCP;
> +	if (hash_type & NDIS_HASH_UDP_IPV6)
> +		return XDP_RSS_TYPE_L4_IPV6_UDP;
> +	if (hash_type & NDIS_HASH_IPV4)
> +		return XDP_RSS_TYPE_L3_IPV4;
> +	if (hash_type & NDIS_HASH_IPV6)
> +		return XDP_RSS_TYPE_L3_IPV6;
> +	if (hash_type & NDIS_HASH_IPV6_EX)
> +		return XDP_RSS_TYPE_L3_IPV6_EX;

[Severity: Low]
Should NDIS_HASH_IPV6_EX be checked before NDIS_HASH_IPV6 here?

For L4 IPv6 above, the _EX bits are tested before the base bits.  Checking
NDIS_HASH_IPV6 first shadows NDIS_HASH_IPV6_EX whenever both bits are set
in cqe->rx_hashtype, returning XDP_RSS_TYPE_L3_IPV6 and dropping
XDP_RSS_L3_DYNHDR from the hash type reported to XDP programs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203113055.4315=
19-1-shradhagupta@linux.microsoft.com?part=3D1
