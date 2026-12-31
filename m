Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713826;
	b=VOY1r0mGObMDYkT8SSsoSzY31cH29ETns9Nf6H+xh3gP+cj8tsuujQD9ICSi+l/QCQFe
	 hUdyeOwUnMA6yBPGFQNeho5JUPSO5TU41ZPaTjfOliHMERnM9u9jJyfU+yQZrXllot4i/
	 UQofsogA9xl9r8JqHQUP9MWhACjqVi6ELq8VctSr93IDbyBQueq/jlhd38n8Hv4JgigPb
	 b4lH+3q1zc/Ve6VrxwSYvmLe1+HY2RwBdrzzVUoF5+w1BsM/eyevLYummsUqxuK+bwz2y
	 zZkli00nWQ29pYQHQ5jqJsMF/2r6ACGwEz3TdQpzVZIFHROTCL2mucX4FhZaPzcib1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713826;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xU4c1mYfqtZg2SIDInoPFW+NFBfUcsSm8jYp2jjVIok=;
	b=Nu2xRRF5GCGcq4CfK+ybpWmYHlZrs0M5zwpPlTUWcHfMMNkMUUhHQumH4LNt8TleLiQD
	 438JHMhmYiOGKnuE5cdPelVonyeNpiZGEs01m30AdcgAwZK3FYQXpUBk7wE/Glzj1SURS
	 O3KiqYkvKeqg93c7Cav0vOO0wBcf46oWBBICpGmHFW+HS8+4LEkmc83sQWKQ28FHKmun1
	 qlVfuuEcDPhwsMb8EEEEroS2hOyNCHSta77h708eZVtDusarguxfM1EdtUk9kd8+1gtTE
	 Wq/GcZGTyaYS/VsMtecr1R6Fr7WIorbRnwuaYhgxpM2kiv6sobeE28c35klEjO7ztMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIBsNfSx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816D3606A687;
	Thu, 31 Dec 2026 10:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIBsNfSx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CCDC1F008B4;
	Thu, 31 Dec 2026 10:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713826;
	bh=xU4c1mYfqtZg2SIDInoPFW+NFBfUcsSm8jYp2jjVIok=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gIBsNfSxNBvhWGTaiJvLdyHbnmh8L9Yp6TiCdjhIZKtXwQNpFJUSsi33usNr1dG92
	 DMBT832pj+J1Fr6B06+PLdfiGzMvakhsqc7whT2cw1hip8KOlYybcxEalMiYmZ8xwR
	 DAdSJBRm9sSELNl9cS1t05d9yYlKo7u2Bm/vNtteJyVf3X7+z2sp2KLjH0M7TYjusc
	 hyc+HLZJ4Omf1U5T76ABf+dCGfllstJRXWO95ZkG78yVZY2WT2yYhvrN53YQ0CQlYh
	 TyhIdfuFv0bBPZSutxewHyU3CxPnSLJLLpDq24tEe6yjz5kCBJ8peuv2p03X1Jiw3J
	 PaBSmuliDaYQg==
Subject: Re: [PATCH net 3/4] veth: turn off the peer's checksum offload while
 XDP is attached
From: netdev-bot+sashiko@kernel.org
To: valentin@devling.xyz
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 makita.toshiaki@lab.ntt.co.jp, toshiaki.makita1@gmail.com, lorenzo@kernel.org,
 tianyi@cloudflare.com, vladimir.oltean@nxp.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 31 Dec 2026 10:43:43 +0000
Message-ID: <179871382393.2435140.10024962244156764464@kernel.org>
In-Reply-To: <20261228224107.3297441-4-valentin@devling.xyz>
References: <20261228224107.3297441-4-valentin@devling.xyz>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On XDP attach, veth_xdp_set() makes the program live through
  veth_enable_xdp() before netdev_update_features(peer) clears…
- [Medium] Clearing NETIF_F_HW_CSUM on the peer makes skb_checksum_help()
  run after tc egress on that device.
- [Medium] The patch makes a new case reachable in which the stack
  accepts a wrong inner checksum after XDP_PASS.
- [Medium] The fix does not cover CHECKSUM_COMPLETE skbs, which still
  reach the veth XDP program.
- [Low] The changelog's backport note ("Before v6.12 this also needs
  commit 10154dbded6d ... and commit d96016a764f6") is incomplete.
- [Low] tools/testing/selftests/net/veth.sh checks how attaching XDP
  changes the peer's features, but it reads only the GRO and TSO flags.

--

veth: turn off the peer's checksum offload while XDP is attached

This patch clears NETIF_F_HW_CSUM and NETIF_F_SCTP_CRC on the veth peer, in
addition to the software GSO features, while an XDP program is attached. The
goal is that checksums are completed before the program runs, because an
xdp_frame cannot carry CHECKSUM_PARTIAL state. The features are restored when
the program is detached.

> Before v6.12 this also needs commit 10154dbded6d ("udp: Allow GSO
> transmit from devices with no checksum offload") and commit d96016a764f6
> ("udp: Compute L4 checksum as usual when not segmenting the skb").

[Severity: Low]
Is this list of prerequisites complete for stable trees? Three other commits
look relevant, all of them present in the tree this patch applies to:

- 67b0cca9ba88 ("net: validate xmit skbs in generic_xdp_tx()")

  Without it, generic_xdp_tx() in net/core/dev.c calls netdev_start_xmit()
  directly. Generic XDP_TX or XDP_REDIRECT into veth can then still deliver a
  CHECKSUM_PARTIAL skb to a native program on the peer, even though
  veth_fix_features() cleared the offload.

  That commit is tagged "Cc: stable+noautosel@kernel.org", so stable trees
  will not pick it up automatically.

- "veth: reset a verified checksum when XDP changes the header length"

  Without this earlier patch of the series, a program on a second veth that
  removes the outer header can keep the CHECKSUM_UNNECESSARY set by GRO, and
  hide a wrong inner checksum.

- "selftests: net: udpgro: do not attach an XDP program"

  It has no Fixes: tag, and its own message says udpgro_frglist.sh would
  receive nothing without it.

Could the note mention these as well?

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 9dcc723b072ba..ae2f79c550f03 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -37,6 +37,10 @@
>  #define VETH_RING_SIZE		256
>  #define VETH_XDP_HEADROOM	(XDP_PACKET_HEADROOM + NET_IP_ALIGN)
>  
> +/* Off while the peer runs XDP: xdp_frames have no GSO or checksum state */
> +#define VETH_FEATURES_NO_XDP	(NETIF_F_GSO_SOFTWARE | NETIF_F_HW_CSUM | \
> +				 NETIF_F_SCTP_CRC)
> +

[Severity: Medium]
What happens to CHECKSUM_COMPLETE skbs with this approach? Clearing transmit
features only affects CHECKSUM_PARTIAL.

An skb redirected from a NIC's tc ingress into veth egress, with
bpf_redirect() or mirred, keeps CHECKSUM_COMPLETE. __bpf_redirect_common()
calls bpf_push_mac_rcsum(), and __dev_forward_skb2() uses
skb_postpull_rcsum(), so neither resets ip_summed.

If the program then moves the head and returns XDP_PASS, veth_xdp_rcv_skb()
in drivers/net/veth.c does:

	off = orig_data - xdp->data;
	if (off > 0)
		__skb_push(skb, off);
	else if (off < 0)
		__skb_pull(skb, -off);
	if (off)
		__skb_reset_checksum_unnecessary(skb);

This leaves CHECKSUM_COMPLETE in place, with skb->csum still covering the
removed header bytes. skb->csum is also stale if the program only edits bytes
without moving the head, and the program has no way to correct it.

For valid traffic, the check against the stale value usually fails. The
checksum is then recomputed in software and netdev_rx_csum_fault() prints a
false "hw csum failure", once per boot. If the removed bytes happen to cancel
the error, a wrong inner checksum is accepted.

The stale skb->csum was there before this patch, but the changelog lists the
wrong inner checksum after XDP_PASS as one of the problems being fixed. Would
calling skb_checksum_complete_unset() after the program runs cover this case?

>  #define VETH_XDP_TX_BULK_SIZE	16
>  #define VETH_XDP_BATCH		16
>  
> @@ -1545,7 +1549,7 @@ static netdev_features_t veth_fix_features(struct net_device *dev,
>  		struct veth_priv *peer_priv = netdev_priv(peer);
>  
>  		if (peer_priv->_xdp_prog)
> -			features &= ~NETIF_F_GSO_SOFTWARE;
> +			features &= ~VETH_FEATURES_NO_XDP;

[Severity: Medium]
Can this overwrite the EtherType of packets that a tc program decapsulates at
this device's egress? With NETIF_F_HW_CSUM cleared in veth_fix_features(),
skb_checksum_help() now runs after tc egress.

Take an encapsulated packet whose csum_start is the outer UDP header, at
offset 14 + 20 = 34. If the tc program removes exactly the outer IPv4 and UDP
headers (28 bytes), bpf_skb_generic_pop() leaves csum_start unchanged and
relies on skb_postpull_rcsum() in include/linux/skbuff.h:

	else if (skb->ip_summed == CHECKSUM_PARTIAL &&
		 skb_checksum_start_offset(skb) < 0)
		skb->ip_summed = CHECKSUM_NONE;

The start offset is now 6, which is not negative, so CHECKSUM_PARTIAL
survives. skb_checksum_help() in net/core/dev.c then writes the checksum at
6 + 6 = 12, which is the EtherType of the inner frame:

	*(__sum16 *)(skb->data + offset) = csum_fold(csum) ?: CSUM_MANGLED_0;

Before this patch, skb_csum_hwoffload_help() returned 0 on veth. The Ethernet
header pull in __dev_forward_skb2() then made the offset -8 and reset the skb
to CHECKSUM_NONE, so the packet arrived intact.

The changelog says such a program "can damage the packet, as on any device
without checksum offload". But attaching XDP to one end of the pair now breaks
a tc program on the other end that worked before. Could the stale
CHECKSUM_PARTIAL state be handled rather than only documented?

[Severity: Medium]
Does clearing NETIF_F_HW_CSUM here also open a new way for the stack to accept
a wrong inner checksum on a second veth? The sequence would be:

  first veth, transmit
    skb_checksum_help() completes the outer checksum
  first veth, receive with GRO enabled
    udp4_gro_receive()
      __skb_incr_checksum_unnecessary()
        ip_summed = CHECKSUM_UNNECESSARY
  skb forwarded to a second veth with XDP
    veth_xdp_rcv_skb()
      the program replaces the outer header by one of the same length
      off == 0, __skb_reset_checksum_unnecessary() is skipped
  inner L4 receive
    skb_csum_unnecessary() is true, the checksum is not verified

Before this patch, the skb stayed CHECKSUM_PARTIAL with csum_start at the
outer L4 header. The start offset was negative at the inner L4 header, so the
inner checksum was verified.

A program that moves the inner packet down and trims only the tail also ends
up with off == 0. That variant is mostly not new, although an IPv6 packet
inside an IPv4 tunnel looks newly affected.

The changelog mentions the same-length case. Is there a way to avoid it, for
example by not relying only on the head offset to decide when to reset the
checksum state?

>  	}
>  
>  	return features;
> @@ -1650,7 +1654,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>  		}
>  
>  		if (!old_prog)
> -			peer->hw_features &= ~NETIF_F_GSO_SOFTWARE;
> +			peer->hw_features &= ~VETH_FEATURES_NO_XDP;

[Severity: Medium]
Can CHECKSUM_PARTIAL skbs still reach the program around the time of attach?
In veth_xdp_set(), the program goes live before the peer's active features
change:

  veth_xdp_set()
    veth_enable_xdp(dev)
      rcu_assign_pointer(priv->rq[i].xdp_prog, priv->_xdp_prog)
    peer->hw_features &= ~VETH_FEATURES_NO_XDP
    ...
    netdev_update_features(peer)

Nothing afterwards waits for skbs that were validated under the old features,
and veth_xdp_rcv_skb() does not look at skb->ip_summed before calling
bpf_prog_run_xdp().

One possible interleaving:

CPU0
validate_xmit_skb()
   NETIF_F_HW_CSUM is set, skb stays CHECKSUM_PARTIAL

CPU1
netdev_update_features(peer)

CPU0
veth_xmit()
   veth_skb_is_eligible_for_gro()
      re-reads dev->features, TSO is now off, returns true
   skb goes to xdp_ring and the program runs on it

If TSO was already off, or for UDP with NETIF_F_GRO_FRAGLIST or
NETIF_F_GRO_UDP_FWD on the receiver, the window covers the whole time between
publishing the program and the feature update.

Two other sources look possible:

- skbs already in xdp_ring, when NAPI was on for GRO before the attach

- skbs parked in a qdisc's gso_skb list, if a qdisc is configured on the peer.
  dequeue_skb() in net/sched/sch_generic.c does not validate them again:

		/* skb in gso_skb were already validated */
		*validate = false;

For these packets, XDP_TX and XDP_REDIRECT would still send frames with an
incomplete checksum, until the in-flight and queued skbs drain. The same
transition already existed for GSO.

Would handling CHECKSUM_PARTIAL in veth_xdp_rcv_skb() before running the
program close this?

>  		peer->max_mtu = max_mtu;
>  
>  		xdp_features_set_redirect_target(peer, true);
> @@ -1665,7 +1669,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>  				veth_disable_xdp(dev);
>  
>  			if (peer) {
> -				peer->hw_features |= NETIF_F_GSO_SOFTWARE;
> +				peer->hw_features |= VETH_FEATURES_NO_XDP;

[Severity: Low]
This isn't a bug, but could tools/testing/selftests/net/veth.sh also check the
checksum flags that veth_xdp_set() now clears and restores? It reads only the
GRO and TSO flags of the peer, not tx-checksumming or tx-checksum-sctp.

The "tso flag" check after attach also no longer tests the GSO part of
VETH_FEATURES_NO_XDP on its own, because netdev_fix_features() drops TSO when
no checksum feature is set.

NETIF_F_HW_CSUM is mostly covered indirectly. The later patch "selftests/bpf:
connect with TCP through veth's XDP redirect" exercises the attach side, and
the existing check that TSO is back on after detach depends on NETIF_F_HW_CSUM
being restored. That leaves NETIF_F_SCTP_CRC and a direct check of the flags
untested.

>  				peer->max_mtu = ETH_MAX_MTU;
>  			}
>  		}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228224107.3297441-1-valentin%40devling.xyz
