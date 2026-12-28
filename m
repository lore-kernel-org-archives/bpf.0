Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432781;
	b=ZGHj+PWiIWEBxFhxi80cDg/RY8V9DIHa3wsQJJBcJU9nAZmp3lj3sHr5TeKgvc8GKCdj
	 Rsnzc9xQsk2PunHRd/WFHYBiARP8ayWFWsN4XMMWAG8ieV/YuDQz6ppQjsZgxtcKbdzGt
	 zjoufKjhUCzGK3H6OtDDDqR5lg1ZFQLrQIQmww4LaaZH6hhjOU/nubsF5iyaEHnUXfBmr
	 DhhwMtK7vjvHJs+HTElFazDCc+f25BnL6DmhE+E2X3zQrdltqUXRVQaVRXtghNOoRsfh/
	 4ShHRjULLD3KxvbKhysAcRh901elxtaIHYdt63Bz2dJJ4QuXCrRsL3cQ8taSQHKa3Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nu5OAEpAjLwe30KK1iBWkp9kC8YKv8ZOOKtaABkQlYI=;
	b=UyDfUaT2n4w+CNpGOuc57qUuPcWZa909RtWP1b7yoNNznyImpvaadbae4yGOF2llRfPI
	 WsYOWr/xsvo2aYzFd5P0m9+UujbtiVELf5OeE4PaQ7+reld5QBiQNKzjr0culDF8AaDSS
	 JhgfLH4prrIuS7x9W0Xikv2Oz9BMahccmfD1bE4MQ+8l/VtcDHHknbWMKOHn/jZSFLUhj
	 4DndJf/P7X1ruU14QZYg5sCZb7eMSh7Lt2HuQgwema2YBz+U67mmlOd8nCJOuahI9enAd
	 cJM5o5et7OnyO1O8Ky8PaRyhXfMBO2RO6PtASDLAgeFYjQaQj2qPpQ+vobt+mVMZBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XffpOBwi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CF0606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 04:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XffpOBwi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29B0F1F000D9;
	Mon, 28 Dec 2026 04:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432781;
	bh=nu5OAEpAjLwe30KK1iBWkp9kC8YKv8ZOOKtaABkQlYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XffpOBwixBtrNokCtv9TRX/yN1IK74MV3owaOhISn/vz+9IxgjHreNCp8Gw5uLLXQ
	 J79Np6ocv7QXGSPy8EGtv8/jc/EM+grS/2VQxiMu1uR2V2HjdYfEzuFnc6RSec615z
	 n9wIOjNs953X9Blq/D16wyg1aPO6LCPoSunE4qhDbuCe4fdH+co/jbmu/BhBO68wk5
	 Ixr0RYX+BxU7rGHab4bfhvt0wZlDOMdLYQ9qkBEdzOcAMRshiBECtnCV3V8OuChnS9
	 4frrbeNitJSghgCUMWchGd+ogwTKS08YFje/vAvs7sWkDkFfZ1wHMCfeb9UKnKll+3
	 N2t7bPtx0X5Bg==
Message-ID: <sashiko-outbox-289973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf v2] unix/bpf: fix wait loop and ingress_skb check in
 unix_bpf_recvmsg()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
References: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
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
Date: Mon, 28 Dec 2026 04:39:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] unix/bpf: missing smp_mb() after add_wait_queue() in
  unix_msg_wait_data()
--

commit eae1ea5992e92d0e93d3b2628c70b5edded24100
Author: Bin Luo <luob87709@gmail.com>

unix/bpf: fix wait loop and ingress_skb check in unix_bpf_recvmsg()

This commit stops counting psock->ingress_skb in unix_sk_has_data() and
rewrites unix_msg_wait_data() to loop until data arrives, the socket is
done receiving, an error or signal occurs, or the timeout expires.

> diff --git a/net/unix/unix_bpf.c b/net/unix/unix_bpf.c
> index f86ff19e9764d..82d6b396509e9 100644
> --- a/net/unix/unix_bpf.c
> +++ b/net/unix/unix_bpf.c
> @@ -8,31 +8,53 @@

[ ... ]

>  	add_wait_queue(sk_sleep(sk), &wait);
>  	sk_set_bit(SOCKWQ_ASYNC_WAITDATA, sk);
> -	if (!unix_sk_has_data(sk, psock)) {
> +	while (!unix_sk_has_data(sk, psock) && !unix_rx_done(sk)) {
> +		ret =3D sock_error(sk);
> +		if (ret)
> +			break;
> +		if (!*timeo) {
> +			ret =3D -EAGAIN;
> +			break;
> +		}
> +		if (signal_pending(current)) {
> +			ret =3D sock_intr_errno(*timeo);
> +			break;
> +		}
>  		mutex_unlock(&u->iolock);
> -		wait_woken(&wait, TASK_INTERRUPTIBLE, timeo);
> +		*timeo =3D wait_woken(&wait, TASK_INTERRUPTIBLE, *timeo);
>  		mutex_lock(&u->iolock);
> -		ret =3D unix_sk_has_data(sk, psock);
>  	}

[Severity: Medium]
Can the first iteration of this loop miss a wakeup due to a missing
smp_mb() after add_wait_queue()?

add_wait_queue() only releases the waitqueue spinlock, and sk_set_bit()
returns early without a barrier when SOCK_FASYNC is unset.  On the first
iteration, the loads in unix_sk_has_data(), unix_rx_done(), and
sock_error() can reorder ahead of the waitqueue store.

On the waker side, sock_def_readable() and the other sock_def_*()
callbacks gate wakeups on skwq_has_sleeper(), which relies on a paired
smp_mb() on the waiting side before checking waitqueue_active():

CPU0                                 CPU1
unix_msg_wait_data()
  add_wait_queue()
  /* no smp_mb() when !SOCK_FASYNC */
  unix_sk_has_data() -> false
  (reordered before waitqueue store)
                                     queue data
                                     sock_def_readable()
                                       skwq_has_sleeper()
                                         smp_mb()
                                         waitqueue_active() -> false
  wait_woken()  <-- lost wakeup

Without smp_mb() after add_wait_queue(), a blocking recvmsg() can sleep
until SO_RCVTIMEO expires or a signal arrives even though data, peer
close, or sk_err is already pending.  Adding smp_mb() right after
add_wait_queue() closes the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179843191967.388.78=
07124409604389024.unix-bpf-wait-data-v2@b4?part=3D1
