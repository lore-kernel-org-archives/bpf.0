Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434771;
	b=nXglruB2b01VEHE0xIDCekS6Wzm/Emp4HWhmlA+dwyexWuo9FPijzlDLnghySw+41x1S
	 +GzJEhlh/YDyscuRuRDNUVI8/kqZdLnsoxZat24U2qRnb7tc2yOqJE2odgCUawWmcIFoi
	 1K1L1b3EfmLwNFrBx5pAC1PojzYV5HMGvefT2sPsqSuJAUHNKUdydUzG7+ACfRO8FXFlE
	 qRtEQeXoQI9q72pbPhc9Ded+0fgvLyClvGVYtXoe5LGR6pgnkpiUjmHoH0d9Wzz7OzZkJ
	 1rKtO3e24c9S8wMvLr2sAstPKb8cw5pIIHeoPylR640FSNUEKqY+cnKgDk6cMksJc1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434771;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Ypim/7cee+zv/+nq/7vPtg+r3gtq9Wma9H9HE9PqQCQ=;
	b=L38UQwgR0k+vTVQVMFQxIdC0M9tB897SLJ5ZCArThxFUCURRVFYMO1mQqdYMteQlw4j/
	 MuCcy72OzWngHjXc042dkc7Gkam6Pf/0Q+DI1m1ThyyTAFscjgNjdm9MqJfpDwXoAG2C4
	 vH6Nq4XLXb4MOCn5jZjFQ9HkYYCE3CoQiq8IEliifRYHsIbDo8XB52dltcrxbCTrOtISz
	 4WMzKVbaTw9Sw7vf6mZQH+1U35shDDdrh6D7HjNo3EBXUEBo6txZ5GgFVd8EvlKw3B4st
	 rEE+nQU91m1Rx7uMbisil9vzUe9HXn1pfAoNTMy1NeWmZIogOd9wJcHO+oCBPXMad4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxRE8fKX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C63D606A31F;
	Mon, 28 Dec 2026 05:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxRE8fKX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4971F000D9;
	Mon, 28 Dec 2026 05:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798434770;
	bh=Ypim/7cee+zv/+nq/7vPtg+r3gtq9Wma9H9HE9PqQCQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=IxRE8fKXiJoHctqpj1SShGtRpaOdN79nxH5ljsa9Glk0+DJ4tL7mm4KAKFjM7KAvM
	 U5faPN8AVDhd2GCuHXeE0tSJ65ydSsak4R6h4Dwo2tjUbYLS8PPWC2bUoTsgVYnmK0
	 YRfQ/zXCNuDPvcgkZgGX/55O5waJmzKGjt7pZUuHzP4vjMII+lTvOQSg8N/UtrE+LE
	 THS+DunKVegTPJcOztmAKdRt695x9Cl/nnNHse+QZ0BXmU5artrjyAPDUvr2aQR0y4
	 3QJq9u8h6ZmINMcDfPLQNR/eSyxyloRinUkwKtYhfdrIPiTC9EQmsIlzplM6w3WGUA
	 Kq17AtGYGGDGQ==
Content-Type: multipart/mixed; boundary="===============8142006705280487511=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <a7e97d45e5b91b363c9b38e672de61914cb0e3364969973ada45330a4b7de4c4@mail.kernel.org>
In-Reply-To: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
References: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
Subject: Re: [PATCH bpf v2] unix/bpf: fix wait loop and ingress_skb check in unix_bpf_recvmsg()
From: bot+bpf-ci@kernel.org
To: luob87709@gmail.com,john.fastabend@gmail.com,jakub@cloudflare.com,jiayuan.chen@linux.dev,kuniyu@google.com,davem@davemloft.net,edumazet@kernel.org,kuba@kernel.org,pabeni@redhat.com,horms@kernel.org
Cc: netdev@vger.kernel.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org,stable@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 28 Dec 2026 05:12:48 +0000 (UTC)

--===============8142006705280487511==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> unix/bpf: fix wait loop and ingress_skb check in unix_bpf_recvmsg()

TL;DR: In unix_msg_wait_data(), an skb still in transit to a sockmap verdict
program may make unix_bpf_recvmsg() fall back to __unix_recvmsg(), where a
blocking recv() could sleep indefinitely or bypass the verdict.

> diff --git a/net/unix/unix_bpf.c b/net/unix/unix_bpf.c
> --- a/net/unix/unix_bpf.c
> +++ b/net/unix/unix_bpf.c

[ ... ]

>  static int unix_msg_wait_data(struct sock *sk, struct sk_psock *psock,
> -			      long timeo)
> +			      long *timeo)
>  {
>  	DEFINE_WAIT_FUNC(wait, woken_wake_function);
>  	struct unix_sock *u = unix_sk(sk);
>  	int ret = 0;
>  
> -	if (sk->sk_shutdown & RCV_SHUTDOWN)
> -		return 1;
> +	if (unix_sk_has_data(sk, psock) || unix_rx_done(sk))
> +		return 0;

With a stream_verdict or skb_verdict program attached, can an skb in
sk->sk_receive_queue be in transit to the verdict program here, so that
returning 0 sends the caller to __unix_recvmsg() and the reader sleeps there?

The sender queues the skb, drops the state lock and then calls sk_data_ready(),
which is sk_psock_verdict_data_ready().  Its read_skb callback takes u->iolock
to dequeue the skb and move it to psock->ingress_msg:

unix_stream_sendmsg():
	__skb_queue_tail(&other->sk_receive_queue, skb);
	spin_unlock(&other->sk_receive_queue.lock);
	unix_state_unlock(other);
	READ_ONCE(other->sk_data_ready)(other);

unix_stream_read_skb():
	mutex_lock(&u->iolock);
	spin_lock(&queue->lock);
	skb = __skb_dequeue(queue);

unix_bpf_recvmsg() holds u->iolock from the entry check, through
sk_msg_recvmsg(), up to this new unix_sk_has_data() test.  A sender that
queues in that window blocks on the iolock, and its skb stays visible in
sk_receive_queue.

Before this patch, finding unix_sk_has_data() true on entry made
unix_msg_wait_data() return 0 and unix_bpf_recvmsg() return -EAGAIN.  Now it
returns 0 and unix_bpf_recvmsg() takes the fallback:

	if (sk_psock_queue_empty(psock)) {
		mutex_unlock(&u->iolock);
		sk_psock_put(sk, psock);
		return __unix_recvmsg(sk, msg, len, flags);
	}

Once the iolock is dropped, the blocked sender dequeues the skb, runs the
verdict and queues the data to ingress_msg:

sk_psock_skb_ingress_self()
  sk_psock_skb_ingress_enqueue()
    sk_psock_data_ready()

The reader in __unix_stream_recvmsg() -> unix_stream_read_generic() then finds
sk_receive_queue empty and sleeps in unix_stream_data_wait(), which wakes up
only when the tail changes:

	tail = skb_peek_tail(&sk->sk_receive_queue);
	if (tail != last ||
	    sk->sk_err ||
	    (sk->sk_shutdown & RCV_SHUTDOWN) ||
	    signal_pending(current) ||
	    !timeo)
		break;

sk_psock_data_ready() wakes it, but read_skb has already dequeued the skb, so
the tail is still NULL and the reader sleeps again.  Later messages follow the
same enqueue, read_skb dequeue and ingress_msg sequence.  A blocking recv()
without SO_RCVTIMEO would then stay asleep until a signal arrives, while data
piles up in ingress_msg where the native path cannot see it.  Dgram sockets
behave the same way, since __unix_dgram_recvmsg() loops in
__skb_wait_for_more_packets() until queue->prev changes.

If the reader wins the iolock instead, unix_stream_read_generic() reads the skb
straight from sk_receive_queue and bypasses the verdict program (SK_DROP or
redirect).  In the old code that window returned -EAGAIN.

The commit message names this hazard as the reason for handling sk_err under
the iolock ("end up sleeping in __unix_recvmsg() where sockmap ingress data is
not visible").  Doesn't this early return add another route into the same
hazard for data that arrives right after sk_msg_recvmsg()?

The comparison with tcp_bpf and vsock_bpf also doesn't seem to carry over,
since AF_UNIX dequeues for the verdict in a separate u->iolock section after
the enqueue, so the reader can see the in-transit skb while holding the lock.

Should the sk_receive_queue part of unix_sk_has_data() be excluded when a
verdict program is attached, or should the loop keep waiting while ingress_msg
is empty and the queued skb is pending verdict processing?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52225416519
--===============8142006705280487511==--
