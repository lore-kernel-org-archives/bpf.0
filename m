Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290482;
	b=iSu3cuZX1ykkzp5zNJnkxXtaiXb7ZB8fFhi2rrfCXWw2H/CtTqgtsZrxFUM2PYphUZeV
	 mGCA3UShvFFBMAllsVlZzaJar7qSRHDqIB03DNtAtOezcvHOmKbmbmU6EycDlgeDsP7LZ
	 Qo4VVRF9ANuK8vh74A/rCEi6RBMEPNM5Ggw3jdyJgTZs4LJZ6Hxs4dkkbdCfyZKAftcQP
	 Oi8yfexEuGun4jA0tRXu6mHauL1vrsz5NhiXlBa0AW3P/v4ag5vBChr6YKtOm6WPJxNaP
	 qbhCVsZ0loRFyT8reTkZ6Np5raLyGvvTZxGDng1TAZKUv2oYhZ6j8VOTfRbsYeYE/fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290482;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=K7sdKHFEm+ZKp1jWeQCjjbKyllMfAt3BR0Pp1bS4QqE=;
	b=wDH5T093zRXcrD90Ojz5VJ4Biw/izkW0sGzq+cXcvVzxt/49tPoBr4IEwsg4bDAga06Z
	 U5YpvZr2n9MuKQ8BB+usqMRh9qe5LKfH2F79PuUtQED0ixoHGzM9MWVWNYjmW1rHRvkoj
	 NZ/WTUjDwuUuqx8xcQkkyLTD4Y+m1GxBKBxzlUsEcAuZyaeTVfoI/+XkudnSF+RaV+i7J
	 DfZP8ovkwWFX9w5M4Esz0SsVn4TrAirmq/kIP3PyM8pha3hp7QVPcUGM97twIDjNN8kKJ
	 /eVOPwm/4EpKPMbfG5DFaJvMCnHghUVEF1t73t2stoL5J3am56UjV9ZpO7IvsOwb+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doTQC59Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A856606A31D;
	Mon, 14 Dec 2026 23:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doTQC59Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C52D1F01569;
	Mon, 14 Dec 2026 23:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290482;
	bh=K7sdKHFEm+ZKp1jWeQCjjbKyllMfAt3BR0Pp1bS4QqE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=doTQC59QvvHoGOharD2Uh8FLhaDPC4+dTWPVCEYcP2+oycNFJ6AlrGr8jAsEtyXf0
	 V+UMvTGQA0XrzZOwwXG4XxRJjjGSCbBF9VAg2pZWrhm11Th1EyvvOEXs9xLHPLE4Y3
	 NblLAims7HTf6fBnVXJ61mdU44MvyQQ6hE5TS0dvRRqGVRZoU2Mj/v1RclAQ+aZhIf
	 4uXZEzjbyTVZi4zBTSf/o7lL59DQorb0TNGylHEdOiQAu/08yNGhUz12dt0yLZYv83
	 vo/x+JGfThwT1iErlbwOe997h1lJ3IVTUH5afpPRYjeapFB69fCGOczi0NXT6SczfY
	 TC3PqRpHOHl/Q==
Subject:
 Re: [PATCH net-next v4 03/13] net: set xdp_headroom of the peer on XDP attach
From: netdev-bot+sashiko@kernel.org
To: tianyi@cloudflare.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, davem@davemloft.net,
 horms@kernel.org, dkeogh@amazon.com, hawk@kernel.org, daniel@iogearbox.net,
 dwmw2@infradead.org, dtatulea@nvidia.com, noren@nvidia.com,
 alasdair@mcwilliam.dev, willemdebruijn.kernel@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, magnus.karlsson@intel.com,
 dsahern@kernel.org, idosch@nvidia.com, ast@kernel.org,
 john.fastabend@gmail.com, donald.hunter@gmail.com, andrew+netdev@lunn.ch,
 corbet@lwn.net, skhan@linuxfoundation.org, shuah@kernel.org,
 rdunlap@infradead.org, leitao@debian.org, ast@fiberby.net,
 danieller@nvidia.com, kuniyu@google.com, bpf@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@cloudflare.com, nh-open-source@amazon.com,
 stephen@networkplumber.org, gustavoars@kernel.org, one-d-wide@protonmail.com,
 ameryhung@gmail.com, andrii@kernel.org, aroulin@nvidia.com,
 anilkaushikwireless@gmail.com, demosthenes.ra@gmail.com, eddyz87@gmail.com,
 emil@etsalapatis.com, hangbin.liu@linux.dev, ihor.solodrai@linux.dev,
 jiayuan.chen@linux.dev, jolsa@kernel.org, joe@dama.to, memxor@gmail.com,
 lirongqing@baidu.com, louis.scalbert@6wind.com, mkl@pengutronix.de,
 martin.lau@linux.dev, mkarsten@uwaterloo.ca, mattbobrowski@google.com,
 michael.bommarito@gmail.com, razor@blackwall.org, runyu.xiao@seu.edu.cn,
 song@kernel.org, linux@leemhuis.info, wang.zhan@smartx.com,
 yonghong.song@linux.dev, n0ps1edzz@gmail.com, bigeasy@linutronix.de,
 jlayton@kernel.org, tianyi.gao@linux.dev
Date: Mon, 14 Dec 2026 23:21:18 +0000
Message-ID: <179729047815.3136.4024444524071025990@kernel.org>
In-Reply-To: <5479a891cd715c147233b9013d84ddadf06f4fc5.1796916434.git.tianyi@cloudflare.com>
References: <5479a891cd715c147233b9013d84ddadf06f4fc5.1796916434.git.tianyi@cloudflare.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] dev_xdp_set_peer_headroom() (net/core/dev.c) sets the peer's
  xdp_headroom to XDP_PACKET_HEADROOM/4 for every XDP mode.
- [Low] The new paragraph in Documentation/networking/netdevices.rst ('TX
  headroom reservation') says "The kernel sets ``xdp_headroom`` of the…

--

net: set xdp_headroom of the peer on XDP attach

This adds an xdp_headroom field to struct net_device. The field is set on
the peer of a veth or netkit device while that device has an XDP program.
netdev_get_tx_extra_headroom() then reserves the part of
XDP_PACKET_HEADROOM that needed_headroom does not cover, so generic XDP
can avoid copying locally generated packets.

> diff --git a/Documentation/networking/netdevices.rst b/Documentation/networking/netdevices.rst
> index d728d26076c6e..ce42128128227 100644
> --- a/Documentation/networking/netdevices.rst
> +++ b/Documentation/networking/netdevices.rst
> @@ -458,6 +458,17 @@ Packets built by ``__ip_append_data()`` or ``__ip6_append_data()``, raw
>  packets with ``IP_HDRINCL``, AF_PACKET and AF_XDP copy-mode packets reserve
>  ``tx_extra_headroom``.
>  
> +When the peer of a veth or netkit device has an XDP program, these
> +packets also reserve the part of ``XDP_PACKET_HEADROOM`` (256 bytes) that
> +``needed_headroom`` does not cover. The kernel sets ``xdp_headroom`` of the
> +device to ``XDP_PACKET_HEADROOM`` when an XDP program is attached to the

[Severity: Low]
This isn't a bug, but is this sentence accurate about the stored value?

The new kernel-doc for struct net_device says the field is in units of
4 bytes:

  @xdp_headroom: Headroom that XDP on the peer needs, in units of 4 bytes

dev_xdp_set_peer_headroom() also stores XDP_PACKET_HEADROOM / 4, which is
64. netdev_get_tx_extra_headroom() then multiplies it by 4.

Someone who reads the field directly with drgn, crash, or a BPF tracing
program would expect 256 from this text and find 64. Could the rst say
that the value is in units of 4 bytes?

> +peer, and to 0 when it is detached. Stacked devices do not inherit
> +``xdp_headroom`` either. This part is computed at each allocation, so

[ ... ]

> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index 084fb1d282596..8669b01e38d6c 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h

[ ... ]

> @@ -2783,7 +2785,13 @@ struct netdev_queue *netdev_core_pick_tx(struct net_device *dev,
>  static inline unsigned int
>  netdev_get_tx_extra_headroom(const struct net_device *dev)
>  {
> -	return READ_ONCE(dev->tx_extra_headroom) * 4;
> +	unsigned int needed_headroom = READ_ONCE(dev->needed_headroom);
> +	unsigned int xdp_headroom = READ_ONCE(dev->xdp_headroom) * 4;
> +	unsigned int headroom = READ_ONCE(dev->tx_extra_headroom) * 4;
> +
> +	if (needed_headroom < xdp_headroom)
> +		headroom += xdp_headroom - needed_headroom;
> +	return min(headroom, NETDEV_TX_EXTRA_HEADROOM_MAX);
>  }

[ ... ]

> diff --git a/net/core/dev.c b/net/core/dev.c
> index d44e7a24c1ac2..d984d8abb9a21 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -10638,6 +10638,21 @@ static void dev_xdp_set_prog(struct net_device *dev, enum bpf_xdp_mode mode,
>  	dev->xdp_state[mode].prog = prog;
>  }
>  
> +static void dev_xdp_set_peer_headroom(struct net_device *dev)
> +{
> +	struct net_device *peer;
> +
> +	if (!dev->netdev_ops->ndo_get_peer_dev)
> +		return;
> +
> +	rcu_read_lock();
> +	peer = dev->netdev_ops->ndo_get_peer_dev(dev);
> +	if (peer)
> +		WRITE_ONCE(peer->xdp_headroom, dev_xdp_prog_count(dev) ?
> +			   XDP_PACKET_HEADROOM / 4 : 0);

[Severity: Medium]
Should this only apply when the XDP program runs in generic (SKB) mode?

dev_xdp_prog_count() counts SKB, DRV and HW mode programs the same way.
When no mode flag is given, dev_xdp_mode() picks XDP_MODE_DRV for veth,
because veth has ndo_bpf. netif_xdp_propagate() also always installs in
XDP_MODE_DRV.

In native mode the extra headroom does not avoid the copy.
veth_convert_skb_to_xdp_buff() in drivers/net/veth.c still does:

	if (skb_shared(skb) || skb_head_is_locked(skb) ||
	    skb_is_nonlinear(skb) ||
	    skb_headroom(skb) < XDP_PACKET_HEADROOM) {
		if (skb_pp_cow_data(rq->page_pool, pskb, XDP_PACKET_HEADROOM))

skb_head_is_locked() is true for every kmalloc head. That includes
packets from __ip_append_data(), __ip6_append_data(), raw IP_HDRINCL,
AF_PACKET and AF_XDP copy mode, because sock_alloc_send_skb() gives them
kmalloc heads.

The path would look like this:

  ip link set veth1 xdp obj prog.o   (no flags, so DRV mode)
    dev_xdp_attach()
      dev_xdp_set_peer_headroom()    veth0->xdp_headroom = 64

  sendto() on a UDP socket routed via veth0
    __ip_append_data()
      netdev_get_alloc_headroom(veth0)
        netdev_get_tx_extra_headroom()   adds 256
    veth_xmit()
      veth_xdp_rcv_skb()
        veth_convert_skb_to_xdp_buff()
          skb_pp_cow_data()              frees the larger head

With needed_headroom 0, the reserved headroom goes from 16 to 272 bytes.
A full-MTU IPv4 UDP packet then needs about 1500 + 272 + 15 bytes plus
skb_shared_info. That moves the head from kmalloc-2048 to kmalloc-4096,
which is the same bucket move the commit message gives as a reason for
its design.

No patch in this series changes veth_convert_skb_to_xdp_buff(). The
commit message says "the XDP part only makes the head larger". It points
to a veth follow-up that is not part of this series, and to an external
RFC. Until one of those lands, isn't this a memory and performance
regression for native XDP on veth and for bond ports?

> +	rcu_read_unlock();
> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796916434.git.tianyi%40cloudflare.com
