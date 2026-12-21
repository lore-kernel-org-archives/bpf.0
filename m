Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897258;
	b=2UlSi0tVjJgeyKle+xvXMZpH+jtaEQclQKnsDJwWpUHEPyywj96xkoSJwnzkozF7upHE
	 cL2r5gT9GJX5yrwugPeGWRJxfSMwhallHvBw7dE/aHfMQVgEGy2+74TPrq8cztd3xDGDd
	 1vJZYYemw/GjdCyxPfUTfqTomljhKITS8w8tc4ZusqIlYLUgNcnrDdZWVmDwRl+b/RnyO
	 JEhtFgPjqw63ixGz1pDHKOzol27eZZCX2YVQOqAq9Xdcc5BmAlyQC81l9dukr96V3FcKj
	 cMIQcD8hoSx6+0lG9UJW7hQaryMmKUKyKlV+zqcdyz2wc1/BKCY2JepJTDzDWPLUQZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897258;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=g1NOWF4dBEwJ77cbGgJDXedXWaVuGzNXclwjZ1ecjfk=;
	b=EmlMuJGqWFzO97aqlsaAvgyBPBm0oVjB2q6ZJAYooxdtL12SIifl27/mmf0I7kZghggR
	 dKGZqFfy9hxPptXMMZRKtsygC2Clb9h9g1FTzkAB6rFB2lXfY4yPZbfuGdn8ntC5wWgid
	 N1VOynrBCoUEYaxYNA9IC5GW0Xs3ho/CuQodVCGoiWhOaKxf6miKgXf18Ink32O2GERJ5
	 Od6haJ9JjarycrmR9zPFIvMHmY6QVI9WEEa0xNlqubo16QrcpoBHo5YHkvAWbMU0MYTEA
	 TjOCgdAgvxJyvSX9KEKcazHxlwDoSmhDhgVeAbVP3Bfv64bWn2nH4c68k4MR4uxbHFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAqhXP2a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB89F606A31A;
	Mon, 21 Dec 2026 23:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAqhXP2a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ADD21F000D9;
	Mon, 21 Dec 2026 23:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897258;
	bh=g1NOWF4dBEwJ77cbGgJDXedXWaVuGzNXclwjZ1ecjfk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IAqhXP2a8F9dUxlqH88DEr0C3h0M+qQt2pA1+TaXsorTFIThaSWqb37Ps0znNGt3M
	 R3o7dx7+U+LdSG1skRKAQ/9quqcv0IHWKwi8VpcDglfoiGJOJy8m2+DcJKe5focy88
	 qNGuH/JV/oJcmlWcsJ93RQiPF9bQZjpt0nXI4spInZr+bm9ZEZjOQCL20BSlY1EQ/v
	 d9SUA89UdnBvxIODg9ewMhTxVOGhUpD24bRVcAaKDXfy/EUQGrT6BggOWsWkTraqAQ
	 BRgTjkoF9U1icifQFTdcaFxSV46Vwg8Wz97xMvUcoXBbNm3jP1TLjN3X0ifvfBprvf
	 tcSqNc+fzVQ+g==
Subject: Re: [PATCH net-next 1/3] net: sched: limit dev_watchdog() scan to
 real_num_tx_queues
From: netdev-bot+sashiko@kernel.org
To: hawk@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 tianyi.gao@linux.dev, jhs@mojatatu.com, jiri@resnulli.us, willemb@google.com,
 ast@kernel.org, daniel@iogearbox.net, john.fastabend@gmail.com,
 sdf@fomichev.me, bpf@vger.kernel.org, kernel-team@cloudflare.com,
 simon.schippers@tu-dortmund.de, j.koeppeler@tu-berlin.de,
 toshiaki.makita1@gmail.com, mkroemeke@cloudflare.com, matt@readmodwrite.com,
 alex.austin@amd.com, andy.moreton@amd.com, linux-net-drivers@amd.com
Date: Mon, 21 Dec 2026 23:54:16 +0000
Message-ID: <179789725666.3133.7372184915120370867@kernel.org>
In-Reply-To: <20261217225712.4006907-2-hawk@kernel.org>
References: <20261217225712.4006907-2-hawk@kernel.org>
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

- [Medium] This patch changes the dev_watchdog() loop bound in
  net/sched/sch_generic.c:579 from num_tx_queues to real_num_tx_queues.
- [Low] dev_watchdog() (net/sched/sch_generic.c:579) now uses
  dev->real_num_tx_queues as its loop bound.

--

net: sched: limit dev_watchdog() scan to real_num_tx_queues

This commit changes the loop in dev_watchdog() so it only checks the
first real_num_tx_queues TX queues instead of all num_tx_queues. The goal
is to skip work on devices that allocate many more queues than they use.
The commit message notes that sfc EF10 and Siena with
efx_separate_tx_channels=1 stop queues above real_num_tx_queues.

> diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
> index d2e0d20f3ba1c..2caff3468c387 100644
> --- a/net/sched/sch_generic.c
> +++ b/net/sched/sch_generic.c
> @@ -576,7 +576,7 @@ static void dev_watchdog(struct timer_list *t)
>  			unsigned long trans_start;
>  			unsigned long oldest_start = jiffies;
>
> -			for (i = 0; i < dev->num_tx_queues; i++) {
> +			for (i = 0; i < dev->real_num_tx_queues; i++) {

[Severity: Medium]
Does this remove TX hang recovery for sfc EF10 and Siena when
efx_separate_tx_channels=1 (or efx_siena_separate_tx_channels=1) is set?

In that mode, efx_allocate_msix_channels() sets n_tx_channels to about
n_channels / 2 and does:

    efx->tx_channel_offset =
        n_channels - efx->n_tx_channels;

efx_set_channels() then calls:

    rc = netif_set_real_num_tx_queues(efx->net_dev, efx->n_tx_channels);

But efx_init_tx_queue_core_txq() in drivers/net/ethernet/sfc/tx.c maps
each core_txq to the raw channel number:

    /* Must be inverse of queue lookup in efx_hard_start_xmit() */
    tx_queue->core_txq =
        netdev_get_tx_queue(efx->net_dev,
                            tx_queue->channel->channel);

efx_siena_init_tx_queue_core_txq() in drivers/net/ethernet/sfc/siena/tx.c
has the same mapping, and adds n_tx_channels for HIGHPRI.

Because of this, every queue that efx_tx_maybe_stop_queue() stops with
netif_tx_stop_queue(txq1->core_txq) has an index at or above
real_num_tx_queues. With 16 channels, real_num_tx_queues is 8 and the
driver stops queues 8 to 15.

Before this patch, dev_watchdog() scanned those queues. A stalled ring
would time out, and efx_watchdog() would schedule a RESET_TYPE_TX_WATCHDOG
reset. After this patch the loop never reaches those indices, so
efx_watchdog() is never called. A stuck TX ring then stays stuck, and
nothing is logged.

The commit message calls this "an existing sfc bug". The wrong mapping is
old, but losing the watchdog coverage is new with this change.
ef100_tx_init() already subtracts the offset:

    tx_queue->core_txq =
        netdev_get_tx_queue(tx_queue->efx->net_dev,
                            tx_queue->channel->channel -
                            tx_queue->efx->tx_channel_offset);

Could the same fix for sfc/tx.c and sfc/siena/tx.c go in as a patch
ordered before this one? Then this core change could not be applied or
backported without it. The later patches in the series do not touch sfc,
so the problem is still there at the end of the series.

[Severity: Low]
Is this a new data race on dev->real_num_tx_queues?

dev_watchdog() runs in timer softirq context and holds only
dev->tx_global_lock. netif_set_real_num_tx_queues() writes the field with
a plain store under RTNL or the netdev instance lock, and never takes
tx_global_lock:

net/core/dev.c:netif_set_real_num_tx_queues() {
    ...
        dev->real_num_tx_queues = txq;
    ...
}

The old bound, num_tx_queues, never changes after allocation, so the
old read could not race. Now an ethtool set_channels call that overlaps
a watchdog run, with carrier still up, could be reported by KCSAN.

The effect looks harmless. The value is an aligned unsigned int and is
never larger than num_tx_queues, so netdev_get_tx_queue() stays inside
_tx. A reload in the middle of the loop can only end the scan early or
extend it to an index that is still valid.

Would it make sense to read READ_ONCE(dev->real_num_tx_queues) into a
local variable once, before the loop?

>  				struct netdev_queue *txq;
>
>  				txq = netdev_get_tx_queue(dev, i);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217225712.4006907-1-hawk%40kernel.org
