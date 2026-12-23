Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030570;
	b=DoHgxkxSNiEpkccnstrnlf8C/k82JnN4KOVYZ+CaV4w3mTLBOzVQOx6hswJF04BePixx
	 cFwPEGEX6XylE23YA0mJcrZoF1vGHlStkzh3dGvm7YVWMp5w07ab/tHQBXRuFG2dxTt3u
	 v3RJ7xcr4PJu1xtu3nt65TSKphLSC4KaI+bETxBvYWhtLPa4ScrNygUSWIgbb6mUY4VcG
	 IwCQ6H9RF5CC3yhUDOB65kS0lFkFA8tIAEwKjo3FuCwLlioqZwIcUKnaflIk4lCs9OxGM
	 49WmBxHvup+BfIss4KLpc8gjKacBaQ1KKmtFRhkOAk5fZq7UKustlI3y3yfeEOBgOUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030570;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3muBphi5XJodZ6p4uNe8UqbYfKJVH3HCju4nAQOIE4s=;
	b=1jCJP3LAY1d0Hrw8LROy/OoAGK5O9YnS94NtCuEd1UwaUFBvMp/4TgX5dC8rP00G8WRc
	 fAccgzQQWlFbwMXe9hhZVdYOYW7oUYJEf2yALQ7pSQ/jZUCk0mzJfjaaE86U9E3G7oLVj
	 1WS6MZKsE9mj/mCobBEP4xxREzV+k7qi7bn38/c5mJz+7EXOrhpPZZXYMtzhYHBtATFhG
	 z21ppnx7C51iR3jF1A60iRF6LzTdWfodVi5rRGgTYV4gwpJkS5kGFHhqmOj1EqMSKVzv+
	 0ky1vh36EqWV1jH+kjpTiBUesQ+hKvmkY3uRUEP+jzBdGCIS/OsUU/+IP7pcbMhdAoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxaCj3e5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA795606A6AB;
	Wed, 23 Dec 2026 12:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxaCj3e5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02EE41F000DB;
	Wed, 23 Dec 2026 12:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030569;
	bh=3muBphi5XJodZ6p4uNe8UqbYfKJVH3HCju4nAQOIE4s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lxaCj3e5dpVnidHe+gq8M0SOyzmcnX/Jvu47lTm5Zb25BpoDUhdi1jaRlb21/M8JS
	 nMwCfcUALFvrIOSaKew2Mmr091bfg/XT5LMjj7dk1iEcXJPSfdZnS90l86EYGdagnA
	 0OPhyOPmISmKfNkVL+a6ZuNtlrmgUO1PNcodGLfYV751QVDTgLA5WWTswKtQ8++UDf
	 5QjJ+q1fy/kjGduRzKXmtkr3QCX0FYzxM889iP19tsojGT/GImnVjdgT0H6+rnZpIT
	 ghSn4009SutFwvpPvQGC4isiq+N4Q5kGSKFR1T0TovYY8DpxagzJoZ9iQbYDQ9nX3w
	 drfpYrZUqZZPw==
Subject: Re: [PATCH net v2 8/8] net: ethernet: mtk_eth_soc: gate TX on per-MAC
 DMA ownership
From: netdev-bot+sashiko@kernel.org
To: dormancygrace@gmail.com
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux@armlinux.org.uk, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, sean.wang@mediatek.com, sr@denx.de,
 arinc.unal@arinc9.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, john@phrozen.org, bpf@vger.kernel.org,
 igvtee@gmail.com, piotr@kubik.pl, linux-arm-kernel@lists.infradead.org
Date: Wed, 23 Dec 2026 12:56:07 +0000
Message-ID: <179803056754.179043.693832520955950379@kernel.org>
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-8-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-8-0723d5df86db@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message describes a failure that the current code
  already prevents.

--

net: ethernet: mtk_eth_soc: gate TX on per-MAC DMA ownership

This patch sets and clears mac->dma_user under eth->page_lock in
mtk_open() and mtk_stop(). It checks dma_user under that lock in
mtk_start_xmit() and mtk_xdp_submit_frame(). mtk_poll_tx() now only
considers and wakes queues of MACs that still own DMA, also under
page_lock.

> A reset can stop one MAC while another still owns the shared DMA
> rings. If the stopped MAC fails to reopen, mtk_poll_tx() can wake
> its queue from a completion on the other MAC. The core closes the
> failed MAC shortly afterwards, but TX and XDP redirect can run
> before that close. The failed MAC must not submit through its
> former ring ownership.

[Severity: Medium]
Can this scenario happen in the current tree? mtk_pending_work() sets
MTK_RESETTING before it stops any MAC. It clears the bit only after the
reopen loop, and that loop includes the dev_close() of the failed MAC:

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_pending_work() {
    rtnl_lock();
    set_bit(MTK_RESETTING, &eth->state);
    ...
		if (mtk_open(eth->netdev[i])) {
			netif_alert(eth, ifup, eth->netdev[i],
				    "Driver up/down cycle failed\n");
			dev_close(eth->netdev[i]);
		}
    ...
    clear_bit(MTK_RESETTING, &eth->state);
    ...
}

So the whole window from the failed mtk_open() until dev_close()
returns already has MTK_RESETTING set. Before this patch, every TX
entry point refused work in that state:

  - mtk_start_xmit() dropped the skb under page_lock.
  - mtk_xdp_submit_frame() returned -EBUSY on entry.
  - mtk_poll_rx() skips XDP.

After dev_close(), IFF_UP is clear. xdp_ok_fwd_dev() then returns
-ENETDOWN and the qdisc is deactivated, so a queue woken by
mtk_poll_tx() on that netdev does not lead to a submission.

The other path that could leave a MAC up without DMA ownership was the
stop/reopen in mtk_xdp_setup(). The earlier patch "net: ethernet:
mtk_eth_soc: update XDP without reopening the MAC" removed it.

The locking change does seem to close a different race, one the
message doesn't mention. __dev_close_many() calls ndo_stop() while
IFF_UP is still set. During a normal close, another device's XDP
redirect through a devmap can therefore pass xdp_ok_fwd_dev() and
reach mtk_xdp_xmit().

Before this patch, mtk_xdp_submit_frame() checked MTK_RESETTING and
free_count without page_lock, and mtk_stop() took no lock. If the
closing MAC was the last DMA user, this could happen:

CPU0                                  CPU1
mtk_stop()                            mtk_xdp_xmit()
  ...                                   mtk_xdp_submit_frame()
  mtk_dma_free()                          writes TX descriptors
    mtk_tx_clean()

With this patch, mtk_stop() clears dma_user under page_lock. Any
in-flight submitter has then finished, and later submitters see
dma_user == false.

Should the commit message describe this ndo_stop() vs ndo_xdp_xmit()
race instead of the reset scenario?

The Fixes: tag points at 656e705243fd ("net-next: mediatek: add support
for MT7623 ethernet"), which matches the reset scenario. Would a commit
that introduced the ndo_xdp_xmit() path be more accurate?

The patch also depends on the dma_user field added by "net: ethernet:
mtk_eth_soc: track DMA ownership per MAC". Could that dependency be
stated for stable backports?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db%40gmail.com
