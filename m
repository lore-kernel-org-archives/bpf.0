Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370332;
	b=3U6xuuIr8pesLQft9BjzgMxKlYCqWfKqCNhzGGrlEUcMyAZo/+OxB78XTR5J4wu1vw9J
	 kvmCfn3sNco0mnuJV5E/tvpWqhaBPY+RCinQ1ZrI0DqZSKrm5d/3AhfP9xp5zNU4Iv0xu
	 OfiiS3LJr1YJi2n5j0iBAIyx+ALTu6Yi+KOj3OjJWK7yBRlce03YsPt+9vX1R8gHDLvxp
	 sY6xFuPCqRK1NVKA3n/KEhgHVbTp2qYpEZ+suTmvIFj/L1lnaxAVNV0XLFxOoUXnQVk2d
	 t5zoXRTOFArV8z7K4UplDubwHyqwvs2swpmNYGIY5LNcp6Sl6P91ioAAUYMHmFg4aAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R2+vRguWyJqY93HV8BBf3nbkPLRSKOzVf7dVn1risTw=;
	b=2ej6mTBAY7H27mKcFJPU8WDT5D480Fv7C4kY/FyGTZpMsq6vBwoL/xJCIpI47RfYm5oC
	 qE6ZcYtPogRBiuYnynOFoQ4w51sz/OYCUAVED3zPkP09cXurgFpN0GK718Qd42oTNZgg6
	 5R4ybYGf2+qjQaV3zsaWnQivFta0DaDPSVVyv9pvArvtgK6mB80aK9eUG+I1Rrkbar4qj
	 zjgtAwYz1N+xnC98LkO8XzlBvXjL1vubqEUI8nFi8esVfLMywY9yQU8yaeKY2HJUVhgeu
	 PInPqcWUv0pOP6FU7AUCn/xJRnSKm6GNVKCctXoxyxkBTvk3p5XnbtXUZdxAxrTjKjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Simpdi4m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36470606A31A
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 11:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Simpdi4m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3D9A1F000DA;
	Sun, 27 Dec 2026 11:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798370332;
	bh=R2+vRguWyJqY93HV8BBf3nbkPLRSKOzVf7dVn1risTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Simpdi4m6FyoC09IsmIx/ioljRxlQ/aNF8kb6UHDNf3kKIomhYc0YeJmNc5emdXMt
	 4Ei4vnMLv2cAZd1AzCaAiNPPLHExuAvvvJnCdVUrZiS7PEy/oX2Sppnue7vF24OS27
	 s0NEJhcr1mHyQ8HvJxBAuo2NR2rVQVFw9zf/r6W50jAaHRIDMA8RnzG9z9OSiKhZGv
	 xHXJfb4pbV4LbkLbQTkFQUoErd11yOgppPy9uAsKb6xISTRCPjBQEzhW0HjOvNQqSm
	 eE3MrbmF24CNotQvEGLk025Aa/jugR4zIPMYMJefDY2JiQYIhZdpBZy1XB62ydp1K2
	 9bcSAuu1nRPmw==
Message-ID: <sashiko-outbox-289546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] unix/bpf: fix wait loop and ingress_skb check in
 unix_bpf_recvmsg()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <179836951293.383.12356678661470254797.unix-bpf-wait-data-v1@b4>
References: <179836951293.383.12356678661470254797.unix-bpf-wait-data-v1@b4>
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
Date: Sun, 27 Dec 2026 11:18:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] unix/bpf: TOCTOU on sk_err peek in unix_rx_done() hangs
  __unix_recvmsg()
--

commit 4eccd57e37d64d06184c7e0e434e9eb5340c60f8
Author: Bin Luo <luob87709@gmail.com>

unix/bpf: fix wait loop and ingress_skb check in unix_bpf_recvmsg()

This commit removes psock->ingress_skb from unix_sk_has_data(), adds
unix_rx_done(), and converts unix_msg_wait_data() into a loop that tracks
the remaining timeout and returns error codes to unix_bpf_recvmsg().

> diff --git a/net/unix/unix_bpf.c b/net/unix/unix_bpf.c
> index f86ff19e9764d..9fcd44e8e6ce3 100644
> --- a/net/unix/unix_bpf.c
> +++ b/net/unix/unix_bpf.c

[ ... ]

> +/* __unix_recvmsg() doesn't wait in these states. */
> +static bool unix_rx_done(struct sock *sk)
> +{
> +	return READ_ONCE(sk->sk_err) ||
> +	       (READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) ||
> +	       sock_flag(sk, SOCK_DEAD) ||
> +	       (sk->sk_type =3D=3D SOCK_STREAM &&
> +		READ_ONCE(sk->sk_state) !=3D TCP_ESTABLISHED);
> +}

[ ... ]

> @@ -66,29 +82,30 @@ static int unix_bpf_recvmsg(struct sock *sk, struct m=
sghdr *msg,

[ ... ]

> +		do {
> +			copied =3D unix_msg_wait_data(sk, psock, &timeo);
> +			if (copied)
> +				break;
> +
> +			if (sk_psock_queue_empty(psock)) {
> +				mutex_unlock(&u->iolock);
> +				sk_psock_put(sk, psock);
> +				return __unix_recvmsg(sk, msg, len, flags);
> +			}

[Severity: Medium]
Can peeking sk->sk_err in unix_rx_done() without consuming it cause a
concurrent reader to block in __unix_recvmsg() and miss subsequent sockmap
ingress data?

Unlike RCV_SHUTDOWN or SOCK_DEAD, sk->sk_err is cleared on the first
sock_error(sk) read.  Paths such as unix_dgram_disconnected() set
sk->sk_err and wake all waiters without setting RCV_SHUTDOWN:

CPU0                              CPU1
unix_bpf_recvmsg()                unix_bpf_recvmsg()
  unix_msg_wait_data()              unix_msg_wait_data()
  /* sk->sk_err =3D ECONNRESET; sk_error_report() wakes both */
  unix_rx_done() /* sk_err !=3D 0 */
  mutex_unlock(&u->iolock)
  sk_psock_put(sk, psock)
                                    mutex_lock(&u->iolock)
                                    unix_rx_done() /* sk_err !=3D 0 */
                                    mutex_unlock(&u->iolock)
                                    sk_psock_put(sk, psock)
  __unix_recvmsg()
    sock_error(sk) /* clears */
                                    __unix_recvmsg()
                                      sock_error(sk) /* 0 */
                                      __skb_wait_for_more_packets()
                                        <-- sleeps, misses ingress_msg

Once CPU0 consumes sk->sk_err, CPU1 enters __unix_recvmsg() with an empty
sk_receive_queue, reloads the full sk->sk_rcvtimeo, and waits only on
sk_receive_queue.  Any later sockmap data queued to psock->ingress_msg is
invisible to CPU1, leaving it blocked until a signal or non-sockmap data
arrives.

Consuming sock_error(sk) directly in unix_bpf_recvmsg() while holding
u->iolock and psock when the queues are empty would avoid passing an
unconsumed transient error across the unlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179836951293.383.12=
356678661470254797.unix-bpf-wait-data-v1@b4?part=3D1
