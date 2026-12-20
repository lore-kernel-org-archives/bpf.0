Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728149;
	b=xWYFcs/P4r14xyGRXCEprrvaybZDE+/2HZKr66iUAdn5NpBEGOq3yVlaU5J/WPxRmeTi
	 dLdsQAIREa/28zJgTtQ3QKcCxLqREgzEmQ8zJCqoETaPESovdw+w6noM+pUchUPAtpZI4
	 aEI5qz2E5sjh1ippKp9CSsRgfZYjQAu0+1axXrnv251zvoqUWZ3cqGz2Kof2bwuyGjU6W
	 rFfzBA7FYMECC8ihoB+f68oMtcUkjizY/9zBjXpXZai65pttcIU/nawaSkA9WQH1etyWA
	 CHv/c87e5tFR5izImSqCYE5uBvgw9wOng8HezueJP/i8U6cD8ILNZUnWoHNZs73EiEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728149;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=n5haWmuMGggLonofArpEgMeNyXCN9ZdAHvW9s54++FA=;
	b=OyaVJ7TKjvjkBJAGRtWCajU5Px9lpWqqR5TFD1VncZLOg0J/X8P9MHZgXcTb2MEvoPEy
	 4OpePRWNx5CQW0W/QduAmJB/KB3kiahAP0X2+G5Thrn+EzQ0PMZTNIilmWn4jKlsrQWSl
	 RIUJEQCxWLvGUFw8/31nReZyGflBkEJewe9PUFy2FdichRPjISgpcPuXdvLwGpucHleYk
	 Zeflp6AVDHxFDnhnMUwDOmm2Qp+R5kp9V/LMfh6K172oYBoAVRY/FK8EA2ym9tn6+57S0
	 ou5BUKHmfzC0W+75x2em3nCM57/+zK2eoMgJQ2gIWYsJn3forlGdIgmyR6AucdpxqNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftTXwUqZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85BF606A687;
	Sun, 20 Dec 2026 00:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftTXwUqZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03811F000DB;
	Sun, 20 Dec 2026 00:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728149;
	bh=n5haWmuMGggLonofArpEgMeNyXCN9ZdAHvW9s54++FA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ftTXwUqZmoJMjIL80nxaQ/SfozQXraYBFRUpbkjeud9Um5RHuHGq9UhXF0GEai84U
	 BsEx1edi3gyptOKY2xptBVulckgoSmB9kXBsmyn92AurzdbJDGM7YNqrr4ayUpEs9j
	 06ofal5mJ2hb28zh1fRLnmxumoeTbpaiuaiWr8OWkGYXG05P+L0eHHmusYJJoF3AQv
	 hVgT9vlSDDH3Dn/iK4kVvvIdlbiOETRAVS62p/ZoXRUynCMf9U6FOe+WCZetGDNozY
	 onexhaHsT6krC2qjX3SUq6HRxrro54c0IucCCr2tMPvk0RfUbUBEAgta9s+GCGnDxK
	 sTuyhSvUB0hRA==
Subject: Re: [PATCH net-next v16 5/5] net: stmmac: rework stmmac_rx to support
 XDP rx multi-buff
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com,
 horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk,
 willemb@google.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, nb@tipi-net.de
Date: Sun, 20 Dec 2026 00:55:47 +0000
Message-ID: <179772814745.3147.11894539323311686979@kernel.org>
In-Reply-To: <20261218-stmmac-rx-mb-v16-5-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-5-7b4c8bcc18c3@oss.qualcomm.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] After this patch, the NAPI RX path in stmmac_rx() can build
  multi-buffer xdp_buffs.

--

net: stmmac: rework stmmac_rx to support XDP rx multi-buff

This reworks stmmac_rx() so that all descriptors making up a frame are
collected in an xdp_buff. The XDP program then runs on the full, possibly
fragmented, packet, and the skb is built with xdp_build_skb_from_buff().
The in-progress xdp_buff is now kept in rx_q->state in place of a
partially built skb, and FCS stripping moves to xdp_buff_shrink_tail().

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 602fbc6e3e578..e968e07777624 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -5554,7 +5557,8 @@ static struct sk_buff *stmmac_xdp_run_prog(struct stmmac_priv *priv,
>  		goto out;
>  	}
>  
> -	res = __stmmac_xdp_run_prog(priv, prog, xdp);
> +	if (likely(!xdp_buff_has_frags(xdp) || prog->aux->xdp_has_frags))
> +		res = __stmmac_xdp_run_prog(priv, prog, xdp);
>  out:
>  	return ERR_PTR(-res);
>  }

[Severity: Low]
After this change, stmmac_rx() builds multi-buffer xdp_buffs through
stmmac_build_xdp_frags() and xdp_buff_add_frag(). It then passes them to
programs that have prog->aux->xdp_has_frags set.

However, stmmac_dvr_probe() still advertises only:

	ndev->xdp_features = NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_REDIRECT |
			     NETDEV_XDP_ACT_XSK_ZEROCOPY;

Documentation/netlink/specs/netdev.yaml describes rx-sg as "netdev
implements non-linear XDP buffer support in the driver napi callback".
That is now what the NAPI path does.

The commit message gives the reason for leaving it out:

  For the same reason, NETDEV_XDP_ACT_RX_SG is not advertised yet, so
  userspace does not attempt multi-buffer XDP setups that the MTU and
  program checks above would reject.

That reasoning matches the code. stmmac_xdp_set_prog() rejects any program
when dev->mtu > ETH_DATA_LEN, and stmmac_change_mtu() rejects an MTU above
ETH_DATA_LEN while XDP is attached. Nothing in the kernel appears to read
NETDEV_XDP_ACT_RX_SG, so the only effect is on what userspace sees over
netdev netlink.

Is the plan to keep the reported xdp_features out of sync with the RX path
until the jumbo/SPH XDP work lands? If so, would a short comment next to the
xdp_features assignment help make sure the two get updated together?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3%40oss.qualcomm.com
