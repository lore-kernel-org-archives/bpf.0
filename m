Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586694;
	b=V7xK7LZl9gLHnD2Kyjah3I+jdDLkv6KXn7LUFzzkuoE/CIeJIcsxBI9yToGOtWd36drP
	 lOdSrEfec6sg+f+it3xPaenAngdZjqtVJdX+wbadwy3U/4RmWlX5Hy56+QLal/uIqOuNE
	 I8z/ysk02qiqAZKnQUVZ9Jlp6DI8hkdyfl18dcm8k4awEWI/4xFgHcM9qRZT13MKjcSco
	 /lzkMrtem14Bk7wS6Lvte1h7Hfb40jIv510yPp1hMzC1R8rhfR40VGO+MIWpsBKAsHxNh
	 VEIEEY7pis4RNvmy/gulVKr0wxFEEYlk/FgOapz1UJmwesw19ypP7OACRi5nf09kQWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4QYi/iMmyX5+l2UF3qra34kOfjJejSmPq7O3Bd+YzRg=;
	b=G/k/llc4q3o5xQmy1xP2SH6ltUHN5IQ73Pv+w8Z1KErMRcQQqa5pZfKb1NzB8YEuADpB
	 Cx9vvoCQBQTM562bYuHNsFzJBfhRXG0WXkVMJr0NEFtkGncs4t8rFOYT8hNHEqlwixCd9
	 uHwyCl7Fmn1AGi6rwlH1cyY3fujW8+PqfL92y6VimTMYFrETzwLISQdnqwFMs6rVC4E7r
	 LEXa7VHQ4lrBHiXjfg80aPeTXt5o0j5jJwinyIN6FfFyirew1so36BQb1II00inDEjiNs
	 DgNobpBMQ54NDJ2AUL/OyR3maSrIe8ptKML1K9pWCUFJ3gi+9y6kuY7I7IY4YI4lpbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=lUP4fhmQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75670606A331
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75670606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=lUP4fhmQ
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso264914b3a.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 01:38:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586693; cv=none;
        d=google.com; s=arc-20260327;
        b=ZvKUOpbRFKHjLNRM4/NQP0p+KvY8QyNXF1ZcpSfvCCXn1LDoYsO8hc/N+9/zt1q8YB
         ksIAziy3kcBwEkiCps97V8nvzwYKq+63ci65S6X80n+kz9aLeWkqAd5HUWNxIDmGGpnK
         MonjNSqFDWTwMn01nqQp6mSwu1+iwKXCUVPoD2utrac2W5BglkQT3XqVKWqEp8zmj9Lf
         NtOlYx02qQkYS64crLxB5ca+85tD7EW0xFeTup1VOc9MdarOR1G5mMpKcr+FZcJf/bXm
         8aJaEsZw647dqhM2fQXw3SfeNtnI0CZNREKrLXX5tLwYB8gi4/yxT+U4aYFaAFFbtr2G
         5hhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4QYi/iMmyX5+l2UF3qra34kOfjJejSmPq7O3Bd+YzRg=;
        fh=jfTPtLiiK8XcVRbVqttuIsMJEd0I7GlDeZD/Vodzd14=;
        b=OtPxlQVnSdp89hPk8fqg6cxcNd0drVvM2bgowGU7ryqRUIGPg9/vgG5kSwou/7hDoL
         O0E0Mu81Y53avuU4UlT5KxHRSyYDyhPqQPjrgVd89GDefh5yB3affmw7G0dGlXrmkPts
         L+Qt0BSvSX4hSCsdaTaa+7TS9qR5piOe539WsgA1ehTkQRxSrYiScdtk0uFn2CpT1syl
         8mQK9djGGYTliew2a1XH1QSBLmXLhfNAFpnlluanG9DuWX5WUdH0f26joLGIQoAukEe+
         4d4PcD+YGfa8i4OK8rfrppWA5nzWkkBihwj73AgbSCGhodO9gxr05tL2nv2tnEeyO+xq
         hr5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797586693; x=1798191493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4QYi/iMmyX5+l2UF3qra34kOfjJejSmPq7O3Bd+YzRg=;
        b=lUP4fhmQ7aulwmz2ZYICSFETQeEKWVzNC3dbfngBNz6Wj5vZa1P/7jQf6bSrGFetBX
         g+/UZ0W0tIdQTDT2zDh+qTDsj8L56kD1CK25x8je8zWpuNehDu/3NFbkfkdE0aOg/EEy
         R6/BMqMS89zUFehe/V4rBegZmHHtpETxez/fA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586693; x=1798191493;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4QYi/iMmyX5+l2UF3qra34kOfjJejSmPq7O3Bd+YzRg=;
        b=ATm+dSmzp+PS6/d0k9ngMB2tDyVX9bFWA+yDG2A1S+X0+8Mun/towvP7G9tYsm10XJ
         GmdVr4m60OFZOofTA4RiWqRoLuk7+vAsXA1VoXmV6IIy6tEE25zF8J56g+F2ePJewzOy
         9OP+jq54fwB7T0WJQf1eWx6jR937bt9N358AgAv7q03sX96fVDeMMFT9jbZ0d+sdbRTK
         FvxqqKlvgopbc/vcH15542c+L20emDBwk6xD3srW9Gk++bksmTI7f8O17Z+i7gMkq7fX
         iNSh3WycpVBIK1BHGwl+TyE23194dszQhygteWy8VGaX2tkwPRUtIYHGdKPYzhi6X7gp
         rHTw==
X-Forwarded-Encrypted: i=1; AL+hErFBC0Df8rDbgimgefAKMEfNM50v7PbOiIRFyxYMgwfBLKV1+hQvpOBJRIh3VdzQA/t+Lqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1gMuddiWg8EuJWLKt3sotoSlNtfkB3gdmFH/N+SP5813CDVrQ
	2UYwXxze6cOo5VRZKPQBJq5vg/pWLAisQgWHmOISQ+gBcNtSbTeWQAWGM0VdxiLLwMPoPm7n8lD
	x5HPwYwbiNlN0Ev1aNCmtNEa0o1sZQdrn54jgrvnN
X-Gm-Gg: AZFdTZflKzzMHoOEQvZ5d1rhi//CLBgmoldYFNV0C6e6jnFUTDmwE/ayYQE96ezHe3d
	gydrABQF3KiDtoS7GuGK5TZeVqPnMyxnRuN1gdYHCCbBwyuoHhiOVvyC1KVu+qSObHz66Wyea7H
	j4BQdM1q9CY29OTzSiy+VJdQvOSx0JMLpQ66t1242Q0SMyh6HwFH0M7Unmj+ozflVKq9/+R3KLT
	1DklnE6YwjA5CbMcYiDMaZQarJxRwMo19c/FNbHu4RX08nUim5KAuY7xyy9Yp8AUEJxc85umNS3
	k2kYrX1htmMFI5K11IDak5NQ9aD9QjLni2+SbweIjUy1EElum0BUz6nQNtUyHgjGDq3wU9tvpkC
	m8T0H9C4fa4+x7vBZCLgKV9AqSi4fHo3fwvYQ3jpWMYE26qnAGe7XtFjVYI78W8w1lpQHGEGrvF
	DtyqOM6Sa6RSdWnasFz+1NM2MAaQr8gmx7yuMbqWc3gF3RmH1ygwpzPKN0urqIc6BGSRiotxrMH
	xRuWMwTh60Rwk9ks/sNlLHeEpaz
X-Received: by 2002:a05:6a00:2308:b0:8e1:fe62:67d8 with SMTP id
 d2e1a72fcca58-8f187dfffaamr4122915b3a.10.1797586692415; Fri, 18 Dec 2026
 01:38:12 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217225712.4006907-1-hawk@kernel.org> <20261217225712.4006907-2-hawk@kernel.org>
In-Reply-To: <20261217225712.4006907-2-hawk@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Fri, 18 Dec 2026 04:38:00 -0500
X-Gm-Features: Aa3M54o5uGI9CqokQjUOroHR-ZT_ikX9K78Qbtxuak-dyUtTPWoSG0CsJ8WwYXg
Message-ID: <CAM0EoMmdp2QQHJFMvY5oUND5g8cc3TCfa9Rw5-fHTa3QMR6cUg@mail.gmail.com>
Subject: Re: [PATCH net-next 1/3] net: sched: limit dev_watchdog() scan to real_num_tx_queues
To: Jesper Dangaard Brouer <hawk@kernel.org>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	tianyi.gao@linux.dev, jiri@resnulli.us, willemb@google.com, ast@kernel.org, 
	daniel@iogearbox.net, john.fastabend@gmail.com, sdf@fomichev.me, 
	bpf@vger.kernel.org, kernel-team@cloudflare.com, 
	simon.schippers@tu-dortmund.de, j.koeppeler@tu-berlin.de, 
	toshiaki.makita1@gmail.com, mkroemeke@cloudflare.com, matt@readmodwrite.com, 
	alex.austin@amd.com, andy.moreton@amd.com, linux-net-drivers@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 5:57=E2=80=AFPM Jesper Dangaard Brouer <hawk@kernel=
.org> wrote:
>
> dev_watchdog() checks every allocated TX queue, but only the active
> queues can stall traffic. On devices with many unused queues, each
> watchdog run does unnecessary work.
>
> A device has two TX queue counts:
>
>  - num_tx_queues: the queues allocated when the device is created.
>    This number does not change.
>  - real_num_tx_queues: the queues in use. The driver sets it, for
>    example on an ethtool channel change. It is never larger than
>    num_tx_queues.
>
> Several drivers allocate queues for their largest configuration, and
> use far fewer by default:
>
>  - mlx5 allocates 8 TX queues per channel, one per traffic class, plus
>    up to 256 queues for HTB offload on devices that support it.
>    Without traffic classes and HTB, it uses one queue per channel.
>    With 64 channels, it allocates at least 512 queues and uses 64.
>  - bnxt allocates 8 TX queues per interrupt vector, one per traffic
>    class. Without traffic classes, it uses one queue per channel.
>  - veth allocates num_possible_cpus() queues and uses 1, since commit
>    9d3684c24a52 ("veth: create by default nr_possible_cpus queues").
>
> dev_watchdog() runs every watchdog_timeo (5 seconds by default) on
> each device that has ndo_tx_timeout and carrier. It runs in timer
> softirq context, under tx_global_lock, and reads one mostly cold
> cacheline per allocated queue.
>
> The netstack sends skbs only to the first real_num_tx_queues queues.
> The core TX path (netdev_core_pick_tx(), netdev_cap_txqueue()) limits
> the queue index, and netif_set_real_num_tx_queues() flushes the qdiscs
> above the limit when it shrinks. A stopped queue there holds back no
> packets. If the driver raises real_num_tx_queues again, the next
> watchdog run checks the queue, and its old trans_start makes it time
> out.
>
> One exception: sfc EF10 and Siena with the non-default module parameter
> efx_separate_tx_channels=3D1. They map each core_txq to its channel
> number without subtracting tx_channel_offset, so the queues they stop
> are at or above real_num_tx_queues, and dev_watchdog() no longer sees
> them. That mapping is an existing sfc bug; ef100 subtracts the offset.
>
> Scan only the first real_num_tx_queues queues.
>
> Suggested-by: Sashiko <sashiko-bot@kernel.org> # Running on a local machi=
ne
> Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
> ---
>  net/sched/sch_generic.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
> index d2e0d20f3ba1..2caff3468c38 100644
> --- a/net/sched/sch_generic.c
> +++ b/net/sched/sch_generic.c
> @@ -576,7 +576,7 @@ static void dev_watchdog(struct timer_list *t)
>                         unsigned long trans_start;
>                         unsigned long oldest_start =3D jiffies;
>
> -                       for (i =3D 0; i < dev->num_tx_queues; i++) {
> +                       for (i =3D 0; i < dev->real_num_tx_queues; i++) {
>                                 struct netdev_queue *txq;
>
>                                 txq =3D netdev_get_tx_queue(dev, i);

Probably already discussed - but why not just fix sfc driver?

--- a/drivers/net/ethernet/sfc/siena/tx.c
+++ b/drivers/net/ethernet/sfc/siena/tx.c
     @@ -350,7 +350,8 @@ void efx_siena_init_tx_queue_core_txq(struct
efx_tx_queue *tx_queue)
        /* Must be inverse of queue lookup in efx_siena_hard_start_xmit() *=
/
        tx_queue->core_txq =3D
          netdev_get_tx_queue(efx->net_dev,
     -            tx_queue->channel->channel +
     +            tx_queue->channel->channel -
     +            efx->tx_channel_offset +
                  ((tx_queue->type & EFX_TXQ_TYPE_HIGHPRI) ?
                   efx->n_tx_channels : 0));
      }

cheers,
jamal

> 2.43.0
>
