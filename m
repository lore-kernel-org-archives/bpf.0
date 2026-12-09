Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798934;
	b=ZwD27MPmfQcZrnlYaXjilQxxVBXGrnWuQTfGfj5BIfaU5iJ8xkMVeE/027pDkjLFJ6Qf
	 V2JHTne9NgXnPwxg7gzbZPlWxCI7P1LT9oQVnznKtwa36ry/u0CvddzlVEwoWnsNSELl9
	 0pcQgQX9O31wvb3SrElJEQxRWn8tE+QUw6KycqXyrF5l0ajmDFZgfGP3qgn0mPutB8MEi
	 38jOvEk0Ndp1ydg8rDXDcbid1WrU3Bx43V8OG5+oE4lYB3LjQH7HSCq7lScB7imMcxG9k
	 UVmpwyf83tu6Mpzd4d5mFE//Tzgbz4Oq4JhbZgibIYZdpqCgDzqoCuAq8eF/KSXUxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JTvX/6m9UAFDYkYi24bGRlU3I9Xua0ym5GCbGJ+RvSM=;
	b=yLEsGDAYDBPEl6NKbl2UBPfWF5KTO7dlEyA/W+O6AT8Qvd+6M7UYO11uM8Y9LrxJlD9A
	 0bw90PgYhjzury3SEdjcqcMPhI+brHYb2Qku7+JjKY0UBennlakQlnvmGL6y0f7wLerFH
	 vnWqJbOMEPa0hgLX2Q8LbWLVzfIsTpa4h1R6xNdzm5OHD+IL+VSgw1SsMxDs/vOzam8Tr
	 xgre9dZk0MfCQseUmp+eiwatbbLmPeA2wCrSsX9hnU43WvcPn5pahuGb+xLdNENIO1U05
	 xC08+L6iLVeI+gcrVhi5NCjgsV3YQXhRAjag+V2EFvY/89B76yOaRa8Sxh+Q1/Z0C+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7RuI+N+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4C7606A32D;
	Wed,  9 Dec 2026 06:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7RuI+N+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FED71F00936;
	Wed,  9 Dec 2026 06:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798933;
	bh=JTvX/6m9UAFDYkYi24bGRlU3I9Xua0ym5GCbGJ+RvSM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=M7RuI+N+0Sxu3Kj1N6eH3+Ibd3NKMTjPwC8m5Q/+jnWkIQxUre/WbJfQxvDC2hqjC
	 HLI/M6U1zXZn+yhb2DB+abOSe/JA8iYC1v5DIoFbD9Bb/Hk6+SwaZyRWu+CrR5cdWk
	 xSZsm+f2eN+t635xubD8i1kDvJ1w4bDIDWZ0GgaKnbx1zPHvO4oJrMynqEQ1OKJERY
	 0ptNqOPIHqraq55fCic7GYNrTxVlPdStm4gXRPpBvCbbQiAKL1IiqIZOijErWREKt4
	 AR0Muat9tl1g2fB5AJEAFw5K8fpvihWBNZtz86JQRWXB335TDL8zhsvoXFX45OyQAn
	 wtK3aodSfwaQA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, sdf@fomichev.me,
 horms@kernel.org, jonathan.lemon@gmail.com
Subject: Re: [PATCH net] xsk: Annotate the lockless accesses of
 cached_need_wakeup
In-Reply-To: <179674903763.3148.13566808327437959843@kernel.org>
References: <20261207160128.3797634-1-bjorn@kernel.org>
 <179674903763.3148.13566808327437959843@kernel.org>
Date: Wed, 09 Dec 2026 07:48:51 +0100
Message-ID: <87mrqfx830.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 (1) =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [High] The patch assumes cached_need_wakeup has one writer at a time.
>
> Pre-existing issues:
> - [Medium] In xsk_set_rx_need_wakeup() and xsk_set_tx_need_wakeup(), the
>   user-visible ring flag (fq->ring->flags or xs->tx->ring->flags |=3D=E2=
=80=A6
>
> --
>
> xsk: Annotate the lockless accesses of cached_need_wakeup
>
> This patch changes the stores to pool->cached_need_wakeup in the set and
> clear need_wakeup helpers to WRITE_ONCE(). The readers in __xsk_sendmsg(),
> __xsk_recvmsg() and xsk_poll() now use READ_ONCE(), and xsk_poll() reads
> the value only once. It targets a KCSAN data-race report between igb's
> NAPI and xsk_poll().
>
>> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
>> index 48a835e535188..df195d31e11ff 100644
>> --- a/net/xdp/xsk.c
>> +++ b/net/xdp/xsk.c
>> @@ -54,7 +54,8 @@ void xsk_set_rx_need_wakeup(struct xsk_buff_pool *pool)
>>  		return;
>>=20=20
>>  	pool->fq->ring->flags |=3D XDP_RING_NEED_WAKEUP;
>> -	pool->cached_need_wakeup |=3D XDP_WAKEUP_RX;
>> +	WRITE_ONCE(pool->cached_need_wakeup,
>> +		   pool->cached_need_wakeup | XDP_WAKEUP_RX);
>>  }
>>  EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
>
> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch, but
> is there an ordering problem between these two stores?

[...]

Thanks. The ring flag is set before the cached state, which predates
this patch, and v2 leaves that as it is. I'll look at the wakeup
handshake separately.

>
> In xsk_set_rx_need_wakeup() and xsk_set_tx_need_wakeup(), the ring
> flag that user space sees is stored before cached_need_wakeup. Nothing
> like smp_wmb() orders the two stores:
>
>     pool->fq->ring->flags |=3D XDP_RING_NEED_WAKEUP;
>     WRITE_ONCE(pool->cached_need_wakeup, ...);
>
> On weakly ordered CPUs such as arm64, where the KCSAN report was taken,
> can another CPU see XDP_RING_NEED_WAKEUP in the ring before it sees the
> cached bit?
>
> If so, an application could see NEED_WAKEUP and enter sendmsg(),
> recvmsg() or poll(). It would then read a stale cached_need_wakeup
> without the bit and return without calling xsk_wakeup() or
> xsk_generic_xmit().
>
> Would storing the cached bit first, then smp_wmb(), then the ring flag
> close this? The commit message covers compiler tearing and repeated
> loads, so this may be outside the scope of this patch.
>
>> @@ -71,7 +72,8 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
>>  	}
>>  	rcu_read_unlock();
>>=20=20
>> -	pool->cached_need_wakeup |=3D XDP_WAKEUP_TX;
>> +	WRITE_ONCE(pool->cached_need_wakeup,
>> +		   pool->cached_need_wakeup | XDP_WAKEUP_TX);
>>  }
>>  EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
>
> [Severity: High]
> Does cached_need_wakeup really have only one writer at a time?

[...]

>
> The commit message says "Drivers set and clear the need_wakeup flags of
> a buffer pool from their NAPI". However, the early-return test and the
> load that feeds WRITE_ONCE() are still plain. That makes each helper a
> non-atomic read-modify-write of the same u8.
>
> On igb, IGB_FLAG_QUEUE_PAIRS can be clear. That is always the case on
> i211, and on other MACs when rss_queues <=3D max_rss_queues/2. Then
> igb_alloc_q_vectors() creates separate RX-only and TX-only q_vectors,
> each with its own NAPI:
>
> igb_clean_rx_irq_zc()
>     xsk_set_rx_need_wakeup(xsk_pool) or xsk_clear_rx_need_wakeup(xsk_pool)
>
> igb_clean_tx_irq()
>     xsk_set_tx_need_wakeup(xsk_pool)
>
> virtio_net looks similar. The same pool is installed in rq->xsk_pool and
> sq->xsk_pool. The rx NAPI goes through virtnet_add_recvbuf_xsk() and the
> tx NAPI goes through virtnet_xsk_xmit().
>
> Can one update be lost when these two NAPIs run at the same time on
> different CPUs?
>
> CPU0 (RX NAPI)                       CPU1 (TX NAPI)
> xsk_set_rx_need_wakeup()             xsk_set_tx_need_wakeup()
>   load cached_need_wakeup (0x00)       load cached_need_wakeup (0x00)
>   WRITE_ONCE(..., 0x01)
>                                        WRITE_ONCE(..., 0x02)
>
> The RX bit is now gone, but fq->ring->flags still has
> XDP_RING_NEED_WAKEUP. When user space then calls recvmsg() or poll():
>
>   __xsk_recvmsg() sees no RX bit and returns 0
>   xsk_poll() calls xsk_wakeup(xs, XDP_WAKEUP_TX)
>     igb_xsk_wakeup() kicks only the TX q_vector
>
> After that, xsk_clear_rx_need_wakeup() returns early, so the ring flag
> is never cleared.
>
> Would the RX queue then stall until something unrelated schedules the
> NAPI? On igb that would be the watchdog's EICS kick, and virtio_net does
> not seem to have an equivalent. A lost TX bit would stall sendmsg() in
> the same way.
>
> The plain loads in the writers also still race with the other NAPI's
> WRITE_ONCE(). For example, KCSAN could still report
> xsk_set_rx_need_wakeup() against xsk_set_tx_need_wakeup(), even though
> the subject says the lockless accesses are annotated.
>
> Would atomic bitops on cached_need_wakeup, separate per-direction
> fields, or a lock be needed here instead of more READ_ONCE() and
> WRITE_ONCE()?

Sent a v2:
https://lore.kernel.org/netdev/20261209062415.1395606-1-bjorn@kernel.org/

pw-bot: cr

