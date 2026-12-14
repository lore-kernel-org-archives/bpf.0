Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258928;
	b=Va0iia/99h/mj1XvFnMxNi5ACL6zt16fsLEHaUL85aymheZPJ89SfoeL8ShoZi4o2QTT
	 ZGK+q+VAKwyPRJ+GiYKqMdmhPS0Erul9Omq3Q754yzNZ6PC5fPfdx+B/BG5+8zsHzROo7
	 LbyU8boC/17Lh8WJBXTv5MunKSZGx42kI+SufsXLpjXY93KPSWDVli3MIu52jh7yTzLln
	 SMvg4e+emYIACsWbB3kaKBnRJgZG4aEVWsO9kBeTU0OoXzJO1eQRKaaMBCAHNIEx6r1Gh
	 sSxdnENThVkb5ZtP5E3l41/bvInsmNF3v2tMHdR3msgVfMVhFy1dseEntCM3xldWNDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bvD9HNix6zRqBNep14zNzqmaKPO3QRnX0UA8qAAnA1s=;
	b=WF/JMQxZUoC4ehT88Tn3iJty8xcgcNdatbRdq2R1Jd7Z+As0/piq5IPv/Pn5hsahLM4N
	 OEOuCWvw/gh3BxfQ4ZT3AMsEPaZsbSd2kX6xGs2qqZuDHBj6gCIp9i4Tyf81+jfSusJhu
	 c36gsgWPJkY9+3+E17mhmk2qTy7jnM597WU2p4szjND1H5yv7FNqNGdt+IHcI1c0JKzaz
	 h/VYtAo2Pnb+iEbCvMBuBruWCew4QZB3a1j0ZpfeJ/XfFeSMukPhZTrgLFmR22GCVDMYx
	 ExRNIFKzvIW6TsBp35BiIIhhB/4BqP5usFW1n7zUmwFJECc2V3TAfd2s6DSGS+/mp8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDZPYhLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CEDC606A33E
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDZPYhLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5ABE1F01568;
	Mon, 14 Dec 2026 14:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258927;
	bh=bvD9HNix6zRqBNep14zNzqmaKPO3QRnX0UA8qAAnA1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LDZPYhLXJLiGL6NztCSN9wDwiLQShfzn+9GrGEjWmPU97uihAqB1mZSS23thPEB6P
	 7bJLVZE7x835qct5hEpM2G/h98pE3jaiCwim9l1FuJejS0dWhyyB9OEO/XQixFxSkT
	 7UOyI9u0Kcefaeu17k+UxhK3eZ93OtgofktgIuMdIifDHUkjv927ToXfFBcsI2nmMR
	 HdyD7vwEC3uSfGJ6j923sqo65md2e0BUH9ZF+qk9+vksMDbteDWWj3sTVrTAZUF+oP
	 NsJrOUe/ZBHyt8fwClvy5DerGTW0dcp1bhbsivZGknGid1rH0IZ4r/dpR9Hx38foOL
	 6dE0fS2Sxbzag==
Message-ID: <sashiko-outbox-268708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 02/16] net: core: add IPv4 fallback stubs
 and guards for CONFIG_IPV4=n
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernando Fernandez Mancera" <fmancera@suse.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261213142444.4623-3-fmancera@suse.de>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-3-fmancera@suse.de>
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
Date: Mon, 14 Dec 2026 14:35:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: INDIRECT_CALL_INET() drops inet6_ehashfn() in
  inet6_lookup_reuseport()
--

commit 36d17d5f7055af32227197d17ac3591a417634f6
Author: Fernando Fernandez Mancera <fmancera@suse.de>

net: core: add IPv4 fallback stubs and guards for CONFIG_IPV4=3Dn

This commit adds static inline IPv4 fallback stubs and CONFIG_IPV4 guards in
core networking headers and code to support building with CONFIG_IPV4=3Dn.

> diff --git a/include/linux/indirect_call_wrapper.h b/include/linux/indire=
ct_call_wrapper.h
> index 0e4340ecd857a..edb97427164fe 100644
> --- a/include/linux/indirect_call_wrapper.h
> +++ b/include/linux/indirect_call_wrapper.h
> @@ -57,11 +57,13 @@
>   * builtin, this macro simplify dealing with indirect calls with only ip=
v4/ipv6
>   * alternatives
>   */
> -#if IS_ENABLED(CONFIG_IPV6)
> +#if IS_ENABLED(CONFIG_IPV4) && IS_ENABLED(CONFIG_IPV6)
>  #define INDIRECT_CALL_INET(f, f2, f1, ...) \
>  	INDIRECT_CALL_2(f, f2, f1, __VA_ARGS__)
> -#elif IS_ENABLED(CONFIG_INET)
> +#elif IS_ENABLED(CONFIG_IPV4)
>  #define INDIRECT_CALL_INET(f, f2, f1, ...) INDIRECT_CALL_1(f, f1, __VA_A=
RGS__)
> +#elif IS_ENABLED(CONFIG_IPV6)
> +#define INDIRECT_CALL_INET(f, f2, f1, ...) INDIRECT_CALL_1(f, f2, __VA_A=
RGS__)
>  #else
>  #define INDIRECT_CALL_INET(f, f2, f1, ...) f(__VA_ARGS__)
>  #endif

[Severity: Medium]
Does dropping f1 under CONFIG_IPV4=3Dn && CONFIG_IPV6=3Dy regress
inet6_lookup_reuseport()?

In net/ipv6/inet6_hashtables.c, inet6_lookup_reuseport() calls
INDIRECT_CALL_INET(ehashfn, udp6_ehashfn, inet6_ehashfn, ...), passing two
IPv6 functions rather than an IPv6/IPv4 pair.

With CONFIG_IPV4=3Dn and CONFIG_IPV6=3Dy, INDIRECT_CALL_INET() now drops
inet6_ehashfn and expands to INDIRECT_CALL_1(ehashfn, udp6_ehashfn, ...),
so TCPv6 SO_REUSEPORT listener lookups via inet6_lhash2_lookup() mispredict
and fall back to an indirect call.

Since net/ipv6/inet6_hashtables.c is only built when CONFIG_IPV6 is enabled,
inet6_lookup_reuseport() can use INDIRECT_CALL_2() directly, matching
inet_lookup_reuseport().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213142444.4623=
-1-fmancera@suse.de?part=3D2
