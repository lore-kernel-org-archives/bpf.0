Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728145;
	b=L7oeIa11EXvI7UejbT0HKCyZ9Q/QajpyKzT33Up2egK51BTh7kZnqZZiXoU+03S8xWbx
	 IyeupvpwHP2f9ZRlPxk521JLOxbb2m7aDg8/Fo+o/B4GZVOPn55w5qy8afMisDpGMEJxi
	 97WbCjVO9sZmzZLnXeQyL2OBwcl5wQFI5yW849GB0OgFVF0/dVXcnB3u9Ai84aJtwbhju
	 977WleM7MALv+YETy/jRM6gZwSNmADIQNP3ezCxKCHTyrU0UqYvUspDNIDaSy4a1xxMGv
	 awUiHxoX49/jQr/9xkDu6mkYoHlPWWNkLX63xMmRedScpMXKGpLuoPNFFpfNvbBz1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728145;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=urFkYvqDVs6UceteNaQFXyaQNFtlz+NYZHi+3wZHri8=;
	b=Q2TOvsM0n3kiir00zYKzy3PiyWqtepRBnqKbBlkFK2oz4ycryori6VS8U3V5Lsfa7tmW
	 tAiKj7kD/KPikDKwczVN5h8FfDD+hXv4Pw02nPE7SnsCOUKeynzco4l4Ef/axJKaL+xLL
	 6shvE5mlT2s+xMxuNuA/URqQI2jXpO5T477qfk9PsTSirVdGAy/TsOsvQb9yJW/oHQjbk
	 qKgtWsfa4Z9Tk7VeRm60V4Va7TbaxJ8mEbyNurZAjMwvnwjZzPIGqoIH99zvlOrh7SXpy
	 zCmrF+3bW+q4qZ2EL3u2h2fP2Uu5P075W7nvqh7w5x4j6WYRVQB4KaDRyBuh8ziW9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctxatelv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073C1606A336;
	Sun, 20 Dec 2026 00:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctxatelv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1277B1F000DA;
	Sun, 20 Dec 2026 00:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728144;
	bh=urFkYvqDVs6UceteNaQFXyaQNFtlz+NYZHi+3wZHri8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ctxatelv8Et/rO9l7xAZ0lZZxNUDjYeyWiGvNBfMYq5j8ttNIhtBKfMuMKKp51Lva
	 fKXGN2IrRkUC2nhUeqRqkPsZkEegvfN9gGke5AXnySFWvr8Z+DYbe3jpuceqeiqGKX
	 QnMng1/bixnd52UDMd1uztwZFLqmqMOqzW30hsdt3VInvvKDKEDKmrV59SeCR63Ke5
	 FHcs5P78U70LdNjH8fvSxIVyiy10SD5uwwLBPgs1QXn0jVV0x6JUx91ye0ooYQkjqT
	 kAyFM/0Jid5uFFHbvu47q0vgaH1etyhBlEyZ5aLJM2pnFx0esqHJekxg4ZrxuRejbu
	 pYfPFRNeH3GWQ==
Subject:
 Re: [PATCH net-next v16 3/5] net: xdp: add xdp_buff_shrink_tail() helper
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
Date: Sun, 20 Dec 2026 00:55:42 +0000
Message-ID: <179772814261.3147.568774575783939206@kernel.org>
In-Reply-To: <20261218-stmmac-rx-mb-v16-3-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-3-7b4c8bcc18c3@oss.qualcomm.com>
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

- [Low] The concern is that the new exported xdp_buff_shrink_tail() does
  not document that it may free whole trailing frags through…
- [Low] The new exported xdp_buff_shrink_tail(struct xdp_buff *xdp, int
  offset), declared at include/net/xdp.h:404 and defined at…

--

net: xdp: add xdp_buff_shrink_tail() helper

This moves the XDP tail-shrink logic out of bpf_xdp_adjust_tail() into
net/core/xdp.c and renames the frag helpers. It also adds an exported
xdp_buff_shrink_tail(). The helper takes a positive number of bytes to
remove and handles linear buffers too, so stmmac can use it to strip the
FCS from multi-descriptor frames.

> diff --git a/include/net/xdp.h b/include/net/xdp.h
> index d0269a995b16e..f01fd13e547dc 100644
> --- a/include/net/xdp.h
> +++ b/include/net/xdp.h
> @@ -401,6 +401,9 @@ struct sk_buff *__xdp_build_skb_from_frame(struct xdp_frame *xdpf,
>  struct sk_buff *xdp_build_skb_from_frame(struct xdp_frame *xdpf,
>  					 struct net_device *dev);
>  struct xdp_frame *xdpf_clone(struct xdp_frame *xdpf);
> +int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset);
> +bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
> +			  int shrink, bool tail);

[Severity: Low]
This is a documentation question rather than a bug. xdp_buff_shrink_tail()
is now exported for drivers. Should it say somewhere that it can free
whole trailing frags?

The release happens along this path:

  xdp_buff_shrink_tail()
    xdp_frags_shrink_tail()
      xdp_buff_shrink_data()
        __xdp_return()

The free method comes from xdp->rxq->mem.type. A driver that still tracks
one of those pages could free it a second time.

bpf_xdp_adjust_tail() already releases frags the same way. The stmmac
caller later in the series also clears buf->page and buf->sec_page after
handing pages to the xdp_buff. So there doesn't seem to be an in-tree
problem.

Separately, xdp_buff_shrink_data() is declared in this public header but
is not exported. The header already does the same for xdpf_clone() and
__xdp_return(), and a modular user would get a modpost error rather than
fail at runtime.

Is xdp_buff_shrink_data() meant to be called from outside net/core?

[ ... ]

> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 33a6740b411f3..7f9f4cb7dbd30 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -673,6 +673,95 @@ struct sk_buff *xdp_build_skb_from_buff(const struct xdp_buff *xdp)

[ ... ]

> +int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset)
> +{
> +	if (unlikely(offset < 0))
> +		return -EINVAL;

[Severity: Low]
This isn't a bug, but could this exported helper have a kernel-doc block?
Could the parameter also have a name other than offset?

In bpf_xdp_adjust_tail(), offset is a signed delta and a negative value
means shrink. Here it is a positive number of bytes to remove, and a
negative value returns -EINVAL. Because of this, bpf_xdp_adjust_tail() has
to negate it:

	if (offset < 0)
		return xdp_buff_shrink_tail(xdp, -offset);

Only the commit message describes this. Neither the header nor the source
mentions the sign convention or the rule that at least ETH_HLEN bytes must
remain.

Recent driver-facing helpers in net/core/xdp.c, such as
xdp_build_skb_from_buff() and xdp_return_frag(), have kernel-doc.

Would renaming the parameter to len or shrink, and documenting it, help
driver authors avoid passing a negative value?

> +
> +	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
> +		return xdp_frags_shrink_tail(xdp, offset);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3%40oss.qualcomm.com
