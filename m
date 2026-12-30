Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639284;
	b=BcETFwcj9boJGHyzsQ20ud5n660R4gEEhHys355o7cq+OoCi4mWJmZSvBylDbdG2tIZf
	 9yZGbLNAVoeEbKlZb13tMGlBn4sDHtQGTDBA65P6Z8koBFrBh5xosrN/jwKnFwJFz9cEj
	 2eRfCI1nMmpBG9nIwKqXQHEv9KiOsCYuyoH3FQIZDE2cqtefQ9bCXwkfAc40tmGYyMruM
	 BDdziQLY5GajkyRnhWTy4Qvw9jDv+q9Ck9bunWiizBLCUQV6vrv0Xq3HS5vcxW20tK9KI
	 Jn7KCaHXA7xduMHcuMnQzzSZhHuLSOrnaIsSvVk1Afu9/EP2UFg49GIP9Z5vmwFYSKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JhVgBgfIUJEKlEdyHdl1/1KQsSsg61qPWkMSJnosKkY=;
	b=qArLa0Erh6DmfpwTMt5YM58BkWTX098IGpMKEwRBYVoHI0RyYGMAVT/qsGl0QOLjANTR
	 ylqpDvDS+5pTDC3OZ0FyhDtrmkwcESQNoc9X9SGqLc6QcMnf90etDrskYAvMmKt8CQ+GP
	 Vy3cy3lUCnXFLYOBsDkvZ8zmuRC59aY77t1UWZTbMwLdr5hWTLSBqjKB1Exh3M5akblTN
	 0HK+nStE4DCvU8WPRNkPWDJbgma6/qBPNj1oLtiGEbxDToZwjsmK1u1eEWPch5pBH2SK3
	 +QlQ/kts1R0VXo63Rk/RzBMUAOV/77AKE+xZkbAmD/6fujlj/MxSj66NRXPP0zziqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpkgSGmu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDA0606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 14:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpkgSGmu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D8131F000D9;
	Wed, 30 Dec 2026 14:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639284;
	bh=JhVgBgfIUJEKlEdyHdl1/1KQsSsg61qPWkMSJnosKkY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FpkgSGmu820sK/SKzGwMnUeOQAI0cpQ7pC9F8k6aQL/rMn7+SULY1U0Fjl+FnUGZS
	 IAGA0iMnlRKlT2g7uh3voXKlul/kKeQTflcWQLOXeRJGYlEuI8PtDgF3sb1hZdvzM8
	 87N1jRN8fQcnJ2/qZMKDPIR8z1vInHpZOiOx/VxpjcxvdlLKMMvo0nGTgHlhd7gd5b
	 mIWwg8BdjUBRl7QBTCbR5MbkzcOcQ2tIVkI+UPL4h++nLGZINpRC4RUH7Z4l065jGT
	 cza4SHTzJp+d0cXIiMRseeERTmj9bOMfuxkzY4l9CWsN1cIMEgTx3HtjlvU6DELWUq
	 4pe7Z51F+pDFw==
Message-ID: <sashiko-outbox-292899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header
 for Ethernet devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minjun Choi" <sbfmt06@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229140106.657-1-sbfmt06@gmail.com>
References: <20261229140106.657-1-sbfmt06@gmail.com>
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
Date: Wed, 30 Dec 2026 14:01:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net/sched: act_mirred: missing XDP metadata handling in
  tcf_mirred_add_eth_header()
- [High] net/sched: act_mirred: TOCTOU and data race on dev->type in
  tcf_mirred_to_dev()
- [Medium] net/sched: act_mirred: cold dev->type cacheline load on
  want_ingress fast path
- [Medium] net/sched: act_mirred: skb_clone() then pskb_expand_head()
  copy on !dont_clone
--

commit 9a60a389210ac777910fee25c16c126178791a6b
Author: Minjun Choi <sbfmt06@gmail.com>

net/sched: act_mirred: add an Ethernet header for Ethernet devices

This commit adds an Ethernet header with zeroed addresses and skb->protocol
in tcf_mirred_to_dev() when redirecting or mirroring a packet without a full
Ethernet header to the ingress of an ARPHRD_ETHER device.

> diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
> index 657dbc86c31e2..01b8f0872e3b5 100644
> --- a/net/sched/act_mirred.c
> +++ b/net/sched/act_mirred.c

[ ... ]

> @@ -251,6 +252,25 @@ tcf_mirred_forward(bool at_ingress, bool want_ingres=
s, struct sk_buff *skb)
>  	return err;
>  }
> =20
> +/* Give a packet from a device without link layer header an empty one */
> +static int tcf_mirred_add_eth_header(struct sk_buff *skb)
> +{
> +	struct ethhdr *eth;
> +	int err;
> +
> +	err =3D skb_cow_head(skb, ETH_HLEN);
> +	if (err)
> +		return err;
> +
> +	eth =3D __skb_push(skb, ETH_HLEN);
> +	eth_zero_addr(eth->h_dest);
> +	eth_zero_addr(eth->h_source);
> +	eth->h_proto =3D skb->protocol;
> +	skb_reset_mac_header(skb);
> +	__skb_pull(skb, ETH_HLEN);
> +	return 0;
> +}

[Severity: High]
Can tcf_mirred_add_eth_header() corrupt XDP metadata or underflow skb->head
when skb_shinfo(skb)->meta_len is non-zero?

skb_metadata_end() anchors the end of XDP metadata at skb_mac_header().  If
an skb with XDP metadata loses its Ethernet header (for example via act_vlan
pop_eth) and hits this path, moving mac_header back by ETH_HLEN overwrites
the metadata with the new header.

If headroom before the metadata was reduced below ETH_HLEN (such as via
bpf_skb_adjust_room()), skb_cow_head(skb, ETH_HLEN) does not expand the
buffer.  mac_header then drops below meta_len, underflowing before skb->head
and causing a slab out-of-bounds access in skb_reorder_vlan_header().

Calling skb_metadata_clear(skb) before pushing the Ethernet header (as
lwtunnel_output() does) would avoid this.

[ ... ]

> @@ -316,6 +336,15 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, st=
ruct tcf_mirred *m,
>  		}
>  	}
> =20
> +	/* Receive handlers of Ethernet devices rely on the Ethernet header */
> +	if (want_ingress && dev->type =3D=3D ARPHRD_ETHER &&
> +	    skb_to_send->data - skb_mac_header(skb_to_send) < ETH_HLEN &&

[Severity: High]
Does reading dev->type here race with live device type changes and allow a
headerless skb to still reach an Ethernet rx_handler?

team_setup_by_port() (and bond_enslave() via bond_ether_setup()) updates
dev->type without WRITE_ONCE(), dev_close(), or synchronize_net():

CPU0                                CPU1
tcf_mirred_to_dev()
  dev->type !=3D ARPHRD_ETHER
  (skips tcf_mirred_add_eth_header)
                                    team_port_add()
                                      team_setup_by_port()
                                        dev->type =3D ARPHRD_ETHER
                                    br_add_if()
                                      netdev_rx_handler_register(...)
  netif_receive_skb()
    __netif_receive_skb_core()
      br_handle_frame()  <-- headerless skb reaches Ethernet rx_handler

On egress-to-ingress mirred, netif_rx() widens this window further because
__dev_close_many() does not flush softnet_data.input_pkt_queue, so even a
device closed for a type change (such as tun via TUNSETLINK) can later
deliver queued headerless skbs to br_handle_frame() or bond_handle_frame().

This causes a KCSAN data race on dev->type and re-enables the
skb_shared_info out-of-bounds write from an unprivileged user namespace.

[Severity: Medium]
Should the skb header length check come before dev->type =3D=3D ARPHRD_ETHE=
R?

dev->type sits outside the hot net_device_read_* cacheline groups and shares
a cacheline with struct net_device_stats stats.  Checking it first adds a
cold cacheline load and potential false sharing on every Ethernet-to-Ethern=
et
want_ingress packet, while skb_to_send->data and mac_header are already hot.

> +	    tcf_mirred_add_eth_header(skb_to_send)) {

[Severity: Medium]
When dont_clone is false, is it avoidable to skb_clone() first and then
immediately reallocate in skb_cow_head()?

On egress-to-ingress redirects, mirrors, and blockcast loops, skb_clone()
increments shinfo->dataref and skb_cow_head() then unconditionally calls
pskb_expand_head().  That allocates a second linear buffer, copies unused
headroom along with the payload, and drops the dataref just taken.

Checking whether an Ethernet header is needed before cloning and using
__pskb_copy() would avoid the extra allocation, unused-headroom copy, and
dataref bounce.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229140106.657-=
1-sbfmt06@gmail.com?part=3D1
