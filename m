Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779665;
	b=h8t438ZWuG8aHBlEwmRGbs4oGFs7gbcxG7gZcCCjK6pOWLd4tKFSJrzDTK6rEbeiWfQQ
	 lVeuZ45KYU62GDfVXwpEl5g522J8YtaETEdsdIasaOVnGtIN9zmQGQ0IyPsAo8F9h+lLz
	 3sNGllnIzX8zhy+tQfOSbHazXLDVeQtSqOIQzHyIvNWNyjt0q+Dm1tkeiuBMaS6HGdRKc
	 c+D/H7GN4qEslAKffCQbndiQ2LEHPrOwfku8hSb4tPyLspKpdDWEWjBz4Bjt3ZBn/WB6R
	 u5hvLk0b2OcdgN2yP4/I7b9MyPhUeoMzVVvOEM5c2hhBf2voAGoAz/eH9Ugrk4rOzvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779665;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hMvrrMUI5PnxlJkvFgg1kHpOEXT7YVhsyBetBD2COKY=;
	b=hB2j57pSETjVbyEmxZeUVgXD2+Hvho381DOvGz/GVy6swGgcEP47x7MgsGGMlFR0p1IE
	 VHOqM+r8HyKv3EQqtJwoZ2uvy3T8W2DqRabNRnCE2AS2DwbdeXYTEJ9u9G2t9RlSMzDMM
	 Bvrsg5UUryNxfWtj84KSc44NsF4vTb7GYqesJD46nPaP50/Nn3LeJaFoTjQyVsOxaexlc
	 PhpGNjgSaN6/xJjcgRZtgqa/8KVf811AWynHcpYSqPICNgnDk1Zp8q073F6oMxsHjeuCB
	 H0ZtEdGNKdlqxWuMvAqB3r+WZN83CvfljQ+POuriS7re/T5e2JwdIfMxyYmQWDK8sAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kb7zSJVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E72F606A68C;
	Fri,  1 Jan 2027 05:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kb7zSJVU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3684E1F000CA;
	Fri,  1 Jan 2027 05:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779665;
	bh=hMvrrMUI5PnxlJkvFgg1kHpOEXT7YVhsyBetBD2COKY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Kb7zSJVUrNZbkeM7RA+xIvQD7AWv7/U4eKtmD1taIk2+ZiwJnAo8NY5dNEGjxDOZh
	 DBvM/bnrVPgqFbQ9Wo4FQuTu533NtgJuvrfg/fidIPAsGymVRyQT7canwtEK0S2gOY
	 XCwcTPCLYkJfUudLVCbcIWlyYztaTy+6owbi/qOGL8N5uhtqvB1ppadSTStAY2pDCZ
	 kyLt58jpHyCKNh5tWXYwD4MEcE/3gdYH5WKkANiBoLV9VRtmE6NPddZNLrKIhBesZp
	 M7PI6isAEC/vhOHYu/cwbt/3eIYWloF+9RXyAKPItqHY63d2GlQG3YeV/eEDDvzjdK
	 tBDZEzXEe4e6g==
Subject: Re: [PATCH net 10/11] net: enetc: flip RX buffers before
 XDP_REDIRECT, not after
From: netdev-bot+sashiko@kernel.org
To: wei.fang@oss.nxp.com
Cc: claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, xiaoning.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Fri, 01 Jan 2027 05:01:03 +0000
Message-ID: <179877966377.2435140.6625201632658067634@kernel.org>
In-Reply-To: <20261229020022.2017011-11-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-11-wei.fang@oss.nxp.com>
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

- [Low] net: enetc: Fixes tag cites 9d2b68cc108d instead of 628050ec952d

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but at this commit
  the flip-before-redirect ordering still makes its reuse decision on a…
- [High] This problem wasn't introduced by this patch, but the
  XDP_REDIRECT error branch it rewrites still lets…

--

net: enetc: flip RX buffers before XDP_REDIRECT, not after

This commit moves the half-page flip of the RX buffers ahead of
xdp_do_redirect(), because some redirect targets release the buffers
synchronously and make the page refcount check unreliable afterwards. On
redirect failure, the buffers are now released with xdp_return_buff()
instead of being recycled with enetc_xdp_drop().

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index d4cf92c2cc024..f71ca8e7612b7 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -2198,14 +2198,21 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr *rx_ring,
>  			}
>  			break;
>  		case XDP_REDIRECT:
> +			/* The redirect target may free the buffers before
> +			 * xdp_do_redirect() returns, so the RX ring must take
> +			 * its references to the other page halves, and decide
> +			 * whether they are reusable, while the buffers still
> +			 * hold their own references.
> +			 */
> +			enetc_bulk_flip_buff(rx_ring, orig_i, i);
> +

[Severity: Low]
This isn't a bug in the code, but does the Fixes: tag point to the right
commit?

The commit message has:

  Fixes: 9d2b68cc108d ("net: enetc: add support for XDP_REDIRECT")

That commit already flipped the buffers before the redirect: it called
enetc_put_rx_buff() in a loop over the frame's descriptors and only then
called xdp_do_redirect(). So it doesn't seem to have the ordering problem
described in the changelog.

The flip appears to have moved after xdp_do_redirect() in commit
628050ec952d ("net: enetc: avoid buffer leaks on xdp_do_redirect()
failure"). That commit moved the enetc_flip_rx_buff() loop into the
success branch, and replaced enetc_xdp_free() with enetc_xdp_drop() on
the error path. Those are the two things being changed here.

With the current tag, stable tracking would treat every tree containing
9d2b68cc108d as affected by this bug, even one that never picked up
628050ec952d.

Should the tag reference 628050ec952d instead? If 9d2b68cc108d was chosen
on purpose, could the changelog explain how the problem was already
present there?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but do
all of the buffers still hold their own references here if the BPF program
has released whole frags?

enetc_add_rx_buff_to_xdp() places rx_swbd->page in shinfo->frags[] without
taking an extra reference. If the program then removes an entire frag, using
bpf_xdp_adjust_tail() with a negative offset or bpf_xdp_pull_data(), that
reference is dropped before the verdict is returned:

xdp_buff_shrink_data()
  __xdp_return()
    page_frag_free()

rx_swbd->page still points to the page, and enetc_bulk_flip_buff() walks
every original descriptor from orig_i to i, including the released one:

drivers/net/ethernet/freescale/enetc/enetc.c:enetc_flip_rx_buff() {
	if (likely(enetc_page_reusable(rx_swbd->page))) {
		rx_swbd->page_offset ^= ENETC_RXB_TRUESIZE;
		page_ref_inc(rx_swbd->page);
	...
}

If an skb owns the other half, can enetc_page_reusable() see a refcount of 1
that belongs to the skb, and put the skb's half back into the RX ring?

If nobody else held the page, can this read the refcount of a page that was
already freed, and then unmap it or take a new reference on it?

This looks to be resolved later in the same series by the commit "net: enetc:
forget XDP frags released by the BPF program", which sets rx_swbd->page to
NULL for released frags and skips those entries in enetc_bulk_flip_buff().

Trees that stop at this commit, or backport it without that one, would still
be exposed. Would it make sense to order that commit before this one, or to
note the dependency?

>  			enetc_unlock_mdio();
>  			err = xdp_do_redirect(rx_ring->ndev, &xdp_buff, prog);
>  			enetc_lock_mdio();
>  			if (unlikely(err)) {
> -				enetc_xdp_drop(rx_ring, orig_i, i);
> +				xdp_return_buff(&xdp_buff);
>  				rx_ring->stats.xdp_redirect_failures++;

[Severity: High]
This isn't a bug introduced by this patch, but can this error branch in
enetc_clean_rx_ring_xdp() leave NAPI without a needed xdp_do_flush()?

The flush at the end of the poll depends on at least one redirect having
returned 0:

	if (xdp_redirect_frm_cnt) {
		enetc_unlock_mdio();
		xdp_do_flush();
		enetc_lock_mdio();
	}

With BPF_F_BROADCAST and at least three valid destinations, an error from
xdp_do_redirect() doesn't mean that nothing was queued.
dev_map_enqueue_multi() can queue a clone for the first destination, and then
fail on the next one if xdpf_clone() returns NULL under memory pressure:

kernel/bpf/devmap.c:dev_map_enqueue_multi() {
	...
			err = dev_map_enqueue_clone(last_dst, dev_rx, xdpf);
			if (err)
				return err;
	...
}

The clone that was already queued is not undone. If no other redirect
succeeds in the same poll, the destination's per-CPU bulk queue keeps its
frames, dev_rx and xdp_prog after the poll ends.

The xdp_do_check_flushed() fallback is an empty inline unless both
CONFIG_DEBUG_NET and CONFIG_BPF_SYSCALL are enabled.

If nothing else flushes that list before net_rx_action() returns, its on-stack
bpf_net_context goes away. Later bq_enqueue() calls then see bq->dev_rx
already set and don't link the queue to the new flush list:

kernel/bpf/devmap.c:bq_enqueue() {
	...
	if (!bq->dev_rx) {
		struct list_head *flush_list = bpf_net_ctx_get_dev_flush_list();
	...
}

Would the redirected frames then stall until the queue fills up and
bq_xmit_all() runs?

If the devmap entry had its own xdp_prog and was deleted or replaced in the
meantime, could bq_xmit_all() also run a stale bq->xdp_prog?

Could the driver record that a flush is needed whenever xdp_do_redirect() was
attempted, regardless of its return value?

>  			} else {
> -				enetc_bulk_flip_buff(rx_ring, orig_i, i);
>  				xdp_redirect_frm_cnt++;
>  				rx_ring->stats.xdp_redirect++;
>  			}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229020022.2017011-1-wei.fang%40oss.nxp.com
