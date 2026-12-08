Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745702;
	b=ks+M4qKC5B+OKqBSNQ5T9ggWrj+vpBIUJ8d/fMbsKnr1+T1emHaNjmXrL5mYwgqG5UTT
	 ul10NrzMQ7ZgU4++Pg97bjsWPk92x6e1dqtOfSMRr1O8dNxxvpsS2pWV5lXlSE6lcMjhn
	 GKICW0oliUN9nCjs7Vh5nDHhFrn1XeyMnhueaGRQNTn+VdQ2H8SMxgEP93TEcs8A6dVCQ
	 seXWYx1ZEMl6o1W13hNPCZ+3uwzxEliSJz2QqooeMT9QV1vjFiT/G0yiSH2JNEj//WCA7
	 wkY2/aG51rmsJtfk+miNi51X6qBgH2JX1u1X6ugnXul2k1B/UqPsrd+GtAdWbqiD9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=abRmEYxsAExtiUe7zovngRZPRUz0LZtGpo48ioV1TOg=;
	b=BXReJf7U/bO7F9hWWde9RMRZ+XfQhmAP7+xwIdNdSq/96eO+3ySWn/Mm61nBwzyk/TE4
	 PuPkr9aYFg5gQwTdqKXca6Z/7pg9rAOajeUYZGADy8h8lYoLRqSmwLzRJaTm6y0t+wg7I
	 Uoa6NVj+FyKPj1qkqpEReg0hgrEoyCQKftmTrHpq5CHLgjjOkJoE104GKx0kbH0FqR6cb
	 ASSG8kaR779uBE6aYbtAFo2kJ6B5jOS4pOdpxoNuymaAMAvtarZunS8mFSIBcTgwe5AxR
	 URZOY2GVvjurGirBkKXEQZHUHd1SmAxuo92G0K4wb9RejyCDwkK5jqFT8zGXX0u5KpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvLthKcZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AEF606A6A8
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 16:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvLthKcZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CE8B1F00A07;
	Tue,  8 Dec 2026 16:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745701;
	bh=abRmEYxsAExtiUe7zovngRZPRUz0LZtGpo48ioV1TOg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JvLthKcZWR8TH9nGX8C71okdszbDVzW1X4G1mzD43F2Ny9KN8/sdVZROUTTS70GLY
	 q0Aw0V/aOQNe6y55IJ+4oanL0DDmHrNhBgkTsx6dWnPUA4twk0nCLwkM3f7hxFK4qS
	 5JMrfCt0vAuHKRO5//US+VW71N5BIrMrkFm4o6sunrYH+v1t8giSTMQYuarwOg7EdN
	 5RB2B59kBcNezFLbjlJPNKd0vNJgbKIwY3k1Tx+WDjBYBToduD8aayTgeA1MuVw1FV
	 EWJobHmDu9IBNPWs4SYJpRJArV1Hf7c85AyZ6mDxGEdgZa+4F/QIreOmu0cw/ZdIUh
	 URUBw2IlZyuXw==
Message-ID: <sashiko-outbox-256977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] xsk: Annotate the lockless accesses of
 cached_need_wakeup
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
In-Reply-To: <20261207160128.3797634-1-bjorn@kernel.org>
References: <20261207160128.3797634-1-bjorn@kernel.org>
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
Date: Tue, 08 Dec 2026 16:01:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xsk: unannotated reads and non-atomic RMW on
  cached_need_wakeup across NAPIs
--

commit f7b6cbad687ef43b389221d9afcdf697d1684a85
Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

xsk: Annotate the lockless accesses of cached_need_wakeup

This commit annotates writes to pool->cached_need_wakeup with
WRITE_ONCE() in the xsk_{set,clear}_{rx,tx}_need_wakeup() helpers and
reads with READ_ONCE() in __xsk_sendmsg(), __xsk_recvmsg(), and
xsk_poll().

> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 48a835e535188..df195d31e11ff 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -54,7 +54,8 @@ void xsk_set_rx_need_wakeup(struct xsk_buff_pool *pool)
>  		return;
> =20
>  	pool->fq->ring->flags |=3D XDP_RING_NEED_WAKEUP;
> -	pool->cached_need_wakeup |=3D XDP_WAKEUP_RX;
> +	WRITE_ONCE(pool->cached_need_wakeup,
> +		   pool->cached_need_wakeup | XDP_WAKEUP_RX);
>  }
>  EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
> =20
> @@ -71,7 +72,8 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
>  	}
>  	rcu_read_unlock();
> =20
> -	pool->cached_need_wakeup |=3D XDP_WAKEUP_TX;
> +	WRITE_ONCE(pool->cached_need_wakeup,
> +		   pool->cached_need_wakeup | XDP_WAKEUP_TX);
>  }
>  EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
> =20
> @@ -81,7 +83,8 @@ void xsk_clear_rx_need_wakeup(struct xsk_buff_pool *poo=
l)
>  		return;
> =20
>  	pool->fq->ring->flags &=3D ~XDP_RING_NEED_WAKEUP;
> -	pool->cached_need_wakeup &=3D ~XDP_WAKEUP_RX;
> +	WRITE_ONCE(pool->cached_need_wakeup,
> +		   pool->cached_need_wakeup & ~XDP_WAKEUP_RX);
>  }
>  EXPORT_SYMBOL(xsk_clear_rx_need_wakeup);
> =20
> @@ -98,7 +101,8 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *po=
ol)
>  	}
>  	rcu_read_unlock();
> =20
> -	pool->cached_need_wakeup &=3D ~XDP_WAKEUP_TX;
> +	WRITE_ONCE(pool->cached_need_wakeup,
> +		   pool->cached_need_wakeup & ~XDP_WAKEUP_TX);
>  }
>  EXPORT_SYMBOL(xsk_clear_tx_need_wakeup);

[Severity: Medium]
Can pool->cached_need_wakeup still race between RX and TX NAPIs?

These helpers leave the early-return checks and the read operands inside
WRITE_ONCE() as plain reads, and update pool->cached_need_wakeup with a
non-atomic read-modify-write.

Zero-copy drivers do not always serialize RX and TX polling under one
NAPI.  igb itself runs RX and TX on separate NAPIs sharing the same
xsk_buff_pool when IGB_FLAG_QUEUE_PAIRS is not set (for example, when
rss_queues <=3D max_rss_queues / 2 in igb_set_flag_queue_pairs()).

CPU0 (RX NAPI)                     CPU1 (TX NAPI)
igb_clean_rx_irq_zc()              igb_clean_tx_irq()
  xsk_clear_rx_need_wakeup()         xsk_set_tx_need_wakeup()
    WRITE_ONCE(cached_need_wakeup,     if (cached_need_wakeup &
               ...)                        XDP_WAKEUP_TX) <-- data race

This leaves an active KCSAN data race between RX and TX NAPIs on
split-NAPI drivers.

Because XDP_WAKEUP_RX and XDP_WAKEUP_TX share one byte updated
non-atomically, a split-NAPI driver calling xsk_clear_tx_need_wakeup()
concurrently with RX updates can also lose a bit update, desynchronizing
pool->cached_need_wakeup from the ring flags and stalling wakeups.

Splitting RX and TX cached wakeup state into separate single-writer
fields accessed with READ_ONCE()/WRITE_ONCE() would eliminate both the
cross-NAPI data race and the lost-update hazard without adding atomic
overhead to the NAPI hot path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207160128.3797=
634-1-bjorn@kernel.org?part=3D1
