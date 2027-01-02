Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897908;
	b=RxyvOB83Ji/P+VzMje/UUHAM2hR/DATFeCn0GiX+lL3NCqJBEFdKZ61I3hFpq7VhYiLO
	 ZJo9HCltdV2u6nClGn3RGkRoH7vsxudZJoiz0RY8kHjGP0v75wMmkzKLymLNKcFhZcp40
	 mDEkUgMWL1tcfdMy78iAjT3y937szw4QmMLHD42KK1rjBjFok7fossknNte8SCyviJvfm
	 Mn35DmU7YpHEuhbbo46akC7H5aN9CA16Vj0JXTiwOGJpgk7ofSpb0Z8pFG9HHXb158mEP
	 mme074r+8GxhO0pfv5Co0eV96qdiSog7ilr55NXcVMcg/frhp0DaGn04PgBVazAOF3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897908;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bPp7D2FgFNM/ea9El4lOAWwNHhKgaUFKHOPeT5pnJdI=;
	b=aIYWjCd7nX8f0I22VUjLyZSE4TDULwlTJDVJ3N8BUHC3DomhPyMgW5awuscbAQKy5To4
	 2sRjn1no9ZA1be/wRRY4f4VjtFtl88CXQcHEYYyotNXsEJOW3an+nJo+ESt6jrSyHFtGj
	 a/jc3ihTUx0pqWH2M5zg5lIKJ1T21QtgTEPdqt0EfUgcOXJDrXy4WwITbcWUyMO4S8LyK
	 OhxA7Ea0vmfiUysNiNdqKvf59WzhRlI0UbuGtv++NXsQAcxyG/cywegd10WQGWd6LMvNE
	 clzpy3DLxiRYI7V/nF83rEQMbUd78ijKqdu782vszTjSPlcYZ7tiwWgkume7tC31NrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMUscAJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A112F606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMUscAJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 244151F000CA;
	Sat,  2 Jan 2027 13:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798897908;
	bh=bPp7D2FgFNM/ea9El4lOAWwNHhKgaUFKHOPeT5pnJdI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nMUscAJzlBtAANzLgpT6+KDLpiEY4HdD/uSOQheTmcWHyJbKeTOqhakswXqexG5/y
	 n1JJODZ0o2VXZ1KFPl3KQgt0xBxKNfrtzJqxaYWLTo5s6gojfAn6Ztn276MNOWA87k
	 e5WDsqOOerk7u2UJ6XINPuFSZAnfhDBM7XVqeYsNNwj1Ard9MYO/ajHtMIscMnIZtp
	 hvnR6Ovq/iTzuUvbkzsIm7S6afIOkDcIq7FJArC6Nn7evafxVnArlwCo/NMuEyIrqf
	 CpXP+Oh8YEtAc8qbb5SEoRl3lQqe60WtfhW6sjClfbzsQlZXVXX5FLsT13MOqf9Gk1
	 AdhufxgNcAObg==
Message-ID: <sashiko-outbox-295492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 2/2] net: clear stale skb metadata after generic XDP
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20270101135056.525311-3-omermetekaya0@gmail.com>
References: <20270101135056.525311-1-omermetekaya0@gmail.com>
 <20270101135056.525311-3-omermetekaya0@gmail.com>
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
Date: Sat, 02 Jan 2027 13:51:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net: stale skb meta_len left intact on XDP_REDIRECT and XDP_TX
--

commit 499a9ae3885e07056e0050320450a3d0ca4f1d0e
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

net: clear stale skb metadata after generic XDP

This commit calls skb_metadata_set() unconditionally in the XDP_PASS case
of bpf_prog_run_generic_xdp() so that stale skb metadata length is cleared
when the program leaves no metadata.

> diff --git a/net/core/dev.c b/net/core/dev.c
> index 307c78b6cd80d..9f60850df3669 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c

[ ... ]

> @@ -5802,9 +5802,7 @@ u32 bpf_prog_run_generic_xdp(struct sk_buff *skb, s=
truct xdp_buff *xdp,
>  		__skb_push(skb, mac_len);
>  		break;
>  	case XDP_PASS:
> -		metalen =3D xdp->data - xdp->data_meta;
> -		if (metalen)
> -			skb_metadata_set(skb, metalen);
> +		skb_metadata_set(skb, xdp->data - xdp->data_meta);
>  		break;
>  	}

[Severity: High]
Does this leave stale skb_shinfo(skb)->meta_len intact on XDP_REDIRECT
and XDP_TX?

Because xdp_prepare_buff() resets xdp->data_meta to xdp->data,
bpf_xdp_adjust_head() sees zero metadata and can shrink headroom below
the stale meta_len.

On XDP_REDIRECT to a cpumap without a program, cpu_map_generic_redirect()
enqueues the skb with that stale meta_len and cpu_map_kthread_run() hands
it to GRO and the RX stack.  skb_reorder_vlan_header() and
__skb_metadata_differs() then access memory before skb->head out of bounds.

On XDP_TX or XDP_REDIRECT to a veth device (including via a devmap with
no attached program), skb_scrub_packet() in ____dev_forward_skb() also
leaves meta_len unchanged, allowing the stale metadata to reach the peer
device and namespace.

Conversely, if the generic XDP program adds metadata with
bpf_xdp_adjust_meta() before returning XDP_REDIRECT to a cpumap, skipping
skb_metadata_set() silently drops it.

Updating skb_metadata_set() for XDP_REDIRECT and clearing meta_len on
XDP_TX would close these paths as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101135056.5253=
11-1-omermetekaya0@gmail.com?part=3D2
