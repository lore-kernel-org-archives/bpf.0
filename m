Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673457;
	b=EGZ09Wj1cQOlhyid2BuQ1QVM6UNUjb9rU3kMiilP+agm4r1wcYhqTJv9UabijoHWIlT8
	 Z91e4G93RJDW/mIlU3tbsK6QkEQ7FCWsx1ux07na9UFzRwvwugJIvE1r7GrrvcGfv8cyU
	 j6EwqcsuJXmbf9fQbs359TBmXqmZ9Ra69JGGKkLAxDWJZTt1FoN7v7+O/6ZPEWiQpjdje
	 kIZgoQAjReUvQSRm6F1GA2F3Kb10F2zudW56/Z6iGz7PoaicVE6WJi7fLQOVuM8ZyXiQz
	 cd+Bh0JXQHU2OgJ2x26Jh0/D2tS2CewStoft+HkOOQh29NrivMMWOiCRNUitshmv1Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PoROGZNMRioXLvZm1/mf4v5OegI3b2x2MuajxkvXpGs=;
	b=4/4fM0CONYSf+WWoLnTFbE9bFcTyjfGcyYbmX/BmCmzErdEGuGHwhMB68MJY5pQrvXs5
	 obuuKq791IZeZjzZwV80ujvtBkQIxj6mClucCx4hsjz000zniG92w+oB5chcAWjl5cRkl
	 k/o3FKK02JxPdPOkgzYwRIgvqOPI1l/2DJ4f44GJEU0ivuDd/cVxnuCmGK9k4qjb4RhC0
	 ODrXdKN9PJLa6JXa3chEE1EiAlaqnzJNZCE4CYSrnG0TirR/Em+Tlm1Wmv70+vAklIenz
	 Mk2JPHirDcqiHjtfC8UVfsV3poQpyiKmjVmw20tGMTco0BJ3R9W24vY2THlXnre9F1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzRCTAjx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10508606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 09:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzRCTAjx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82DBA1F000D9;
	Sat, 19 Dec 2026 09:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673456;
	bh=PoROGZNMRioXLvZm1/mf4v5OegI3b2x2MuajxkvXpGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LzRCTAjxDxfU4Y5LHiht0Z8LMea2KzbqZnseIosNh0gQpB+FwzCboycrIQ+ECrPo9
	 LUBi+9+eo/+CXFIguuCU3XN8ZZspCg+GNiLoYinefg3qAo9i15m6vdD+p7vZEnJuCa
	 i98MqYV6PlFZHp603dfUtcUMzpgF8jVNqo5e9050MPyi4DLqLFBFwJ1Q7uDrnCCWuC
	 fSNwPb+h3t0RwY0X7q8G9MhTtgZU+biNGckYIG7O1etaazSD3Ao8AWSatnaNiO1xc9
	 ENFiivON18bN2bDKif+irhmR5QlsqCnaLUzKh+nsyLC45O7AhfXnL5h5sS6TNg5YkO
	 VMomju1U/sCjw==
Message-ID: <sashiko-outbox-279287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] xsk: use pinned UMEM pages for zero-copy Rx
 frags
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261218094350.962097-1-bjorn@kernel.org>
References: <20261218094350.962097-1-bjorn@kernel.org>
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
Date: Sat, 19 Dec 2026 09:44:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libeth: stale Return kernel-doc on libeth_xsk_process_buff()
--

commit ba35523a213b20cb95a2d4520e11ffacc1a77512
Author: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

xsk: use pinned UMEM pages for zero-copy Rx frags

This commit looks up pinned pages from umem->pgs[] instead of calling
virt_to_netmem() on the UMEM vmap() address in xsk_buff_add_frag(), adds
lowmem and linear-map contiguity checks for zero-copy Rx frags, and updates
the Return kernel-doc for libeth_xsk_buff_add_frag().

> diff --git a/drivers/net/ethernet/intel/libeth/xsk.c b/drivers/net/ethern=
et/intel/libeth/xsk.c
> index 4882951d5c9c4..1cb5bddbc252c 100644
> --- a/drivers/net/ethernet/intel/libeth/xsk.c
> +++ b/drivers/net/ethernet/intel/libeth/xsk.c
> @@ -47,8 +47,8 @@ EXPORT_SYMBOL_GPL(libeth_xsk_buff_free_slow);
>   * External helper used by libeth_xsk_process_buff(), do not call direct=
ly.
>   * Frees both main and frag buffers on error.
>   *
> - * Return: main buffer with attached frag on success, %NULL on error (no=
 space
> - * for a new frag).
> + * Return: main buffer with attached frag on success, %NULL if the frag =
could
> + * not be added.
>   */
>  struct libeth_xdp_buff *libeth_xsk_buff_add_frag(struct libeth_xdp_buff =
*head,
>  						 struct libeth_xdp_buff *xdp)

[Severity: Low]
Should the Return kernel-doc on libeth_xsk_process_buff() in
include/net/libeth/xsk.h be updated to match?

libeth_xsk_process_buff() is the public wrapper that directly returns
libeth_xsk_buff_add_frag(head, xdp) when head is non-NULL, so its
documentation still claiming "%NULL if there is no space for a new frag" is
now out of sync with the helper it calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218094350.9620=
97-1-bjorn@kernel.org?part=3D1
