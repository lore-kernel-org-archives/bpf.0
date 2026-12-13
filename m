Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155632;
	b=zOb5O4xJhmDVw5kYjHGR7kg8vrUGUrqfyGDg92K2ucixg6B48/xk2/RXsUfJmMSG5AzB
	 5JzuFmI9EsMFcdgpQQlFPsb0Obtg+BVJEwDaoQne0sr7GFp9zouNItVvnypCEE0PJsqCA
	 XSHfdtO8p76GXRIsPwXMirp0TfiOgLffDl/RkuSVTLFdqU0mSLYI8Pl24PSQlh+qXvYDu
	 cBshKctAilkdglJDGElQKI2uyr4u/BDKSLyaFp3K+XRfnVpduximIG9rDglngwF0sRGtN
	 dc+OdJoHKjGTW/Ha3zs2zXQUfbKNviO0Uen2TiUQRX4uVQpvs6i7SW6ewCjFOIG5zHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155632;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vxUiDdCw+jEESTzrviCkCkfkKBMBVHCbSHADzgbypOg=;
	b=Qp/1VPdxXvc8EoxNFuoY0eK7Ox0r1ptZY4yo5Fm7972gR9nkuYf3KKOQW9Zs1FrYqL8H
	 dD9pnke1KzNT0OEQt6FezAgEhrEdEmuN32yrsB85eO9tz+4D5sKrC4LFkHUZZSUzP32zN
	 1f2+aES2du3fAw4CFYBEnI+1cr6j+2EN/A+knXk6Bdbs29MraMVSNV0wuo1UDu5uuo7zw
	 XiTMpSyckxgKyvIezAnLoX4H2XykR0/3NAJcaXJSks/+y/V1VLv4hIM1Sado0KKvEnuZ6
	 aLCe9+YUyMmq0VWMadi3whl+cDjg3lh+eF9hTUF0yM5s0b+fN7nlgqIPiZwA6hPqNeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXX7HcWX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4761C606A6A1;
	Sun, 13 Dec 2026 09:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXX7HcWX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214C91F01563;
	Sun, 13 Dec 2026 09:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155631;
	bh=vxUiDdCw+jEESTzrviCkCkfkKBMBVHCbSHADzgbypOg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AXX7HcWXwjW5OiIdk3IiGL79VntEjQs++bLgkeJRZ7pl0nc49Sy6CwKGzmvunY79n
	 mjJPdEQ7Vs06UtL+ja2Wa6VXKhLu9ywDleq87g9Johi1DjUmjx5sKWsR2QX4ZwfHKE
	 /LblKa30TSY8Z6+HSesXb5bOXGVw1sB1NEv9+TiJKqqYV7eB0+QmW4fLdMZly/p9bh
	 Ja1kY/JaXCNNZ+bHhqCAM60KkfrBPCB3Y7ps2lunXRQxbaqOsJOLrwtrNrYqddj2lM
	 Pk2Bc0Ga+TTbb3oY5U9+oABy6tT47MsrwB72OUIOJd2qyb5hJLirOZQUWjkiAs2nLT
	 I2iLxOurcl7FQ==
Subject:
 Re: [PATCH 1/3] bpf, sockmap: Fix recvmsg() stall on an empty UDP datagram
From: netdev-bot+sashiko@kernel.org
To: yangfeng59949@163.com
Cc: john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, cong.wang@bytedance.com, ast@kernel.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Sun, 13 Dec 2026 09:53:50 +0000
Message-ID: <179715563060.3136.14620761744593406551@kernel.org>
In-Reply-To: <20261209093013.813650-2-yangfeng59949@163.com>
References: <20261209093013.813650-2-yangfeng59949@163.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [High] Discarded: resolved later in the series.
- [High] Discarded for the empty-datagram trigger: resolved later in the
  series.
- [Medium] There is a TOCTOU race between the new zero-length check and
  the peek inside sk_msg_recvmsg().

--

bpf, sockmap: Fix recvmsg() stall on an empty UDP datagram

The patch makes udp_bpf_recvmsg() check the head of psock->ingress_msg
for an sk_msg with sg.size == 0. If it finds one, it dequeues and frees
it (MSG_PEEK leaves it queued) and returns 0. The goal is to stop the
-EFAULT from __sk_msg_recvmsg() from leaving the empty message stuck at
the head of the queue.

> diff --git a/net/ipv4/udp_bpf.c b/net/ipv4/udp_bpf.c
> index ad57c4c9eaab6..83f46cb39ec8a 100644
> --- a/net/ipv4/udp_bpf.c
> +++ b/net/ipv4/udp_bpf.c

[ ... ]

> @@ -83,6 +84,17 @@ static int udp_bpf_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
>  
>  	lock_sock(sk);
>  msg_bytes_ready:
> +	msg_rx = sk_psock_peek_msg(psock);
> +	if (msg_rx && !msg_rx->sg.size) {

[Severity: High]
Does this cover the other consumers of psock->ingress_msg? The empty
sk_msg comes from protocol-agnostic code. sk_psock_verdict_recv() and
sk_psock_verdict_apply() pass len = skb->len without filtering out zero,
and sk_psock_skb_ingress_enqueue() then queues a msg with sg.size == 0
on whatever socket type the target is:

net/core/skmsg.c:sk_psock_skb_ingress_enqueue() {
    ...
	copied = len;
	msg->sg.start = 0;
	msg->sg.size = copied;
	msg->sg.end = num_sge;
    ...
}

__sk_msg_recvmsg() then returns -EFAULT without dequeuing, whoever the
caller is:

			if (!copy) {
				/* The elements in front of i are used up */
				if (!peek)
					msg_rx->sg.start = i;
				copied = copied ? copied : -EFAULT;
				goto out;
			}

For AF_UNIX SOCK_DGRAM, unix_read_skb() passes empty datagrams straight
to the verdict path. unix_bpf_recvmsg() in net/unix/unix_bpf.c then
returns that -EFAULT to userspace:

	copied = sk_msg_recvmsg(sk, psock, msg, len, flags);
	if (!copied) {

Wouldn't one empty datagram from a local peer leave an AF_UNIX socket
stuck in exactly the way the commit message describes for UDP?

The cross-protocol case looks similar once the later series patch "bpf,
sockmap: Do not stop forwarding on a skb without data" is applied. An
empty UDP datagram redirected with BPF_F_INGRESS takes this path:

udp_read_skb()
  sk_psock_verdict_recv()
    sk_psock_verdict_apply()
      sk_psock_skb_redirect()
sk_psock_backlog()            (on the target psock)
  sk_psock_skb_ingress()
    sk_psock_skb_ingress_enqueue()

If the target is a TCP socket, tcp_bpf_recvmsg() returns -EFAULT on
every call. tcp_bpf_recvmsg_parser() only turns -EFAULT into 0 when
is_next_msg_fin() finds TCPHDR_FIN in TCP_SKB_CB(skb)->tcp_flags. For a
UDP skb that byte overlaps IPv4 opt.optlen (always a multiple of 4) or
IPv6 lastopt (always even), so FIN never looks set.

vsock_bpf_recvmsg() also skips its while (copied == 0) loop on -EFAULT,
so it returns the error with the message still queued.

The commit message says the socket "only recovers on close()" and that
"Any peer can trigger this". Could the zero-length sk_msg be handled in
the shared code instead, in sk_psock_skb_ingress_enqueue() or
__sk_msg_recvmsg(), rather than only in udp_bpf_recvmsg()?

> +		if (!(flags & MSG_PEEK)) {
> +			msg_rx = sk_psock_dequeue_msg(psock);
> +			kfree_sk_msg(msg_rx);
> +		}
> +		release_sock(sk);
> +		ret = 0;
> +		goto out;
> +	}
> +

[Severity: High]
With only this patch applied, what happens to an empty datagram that
goes through sk_psock_backlog()? That happens on a redirect, or on
SK_PASS while ingress_skb is non-empty. sk_psock_skb_ingress_enqueue()
returns 0 after it has queued the empty message successfully:

	sk_psock_queue_msg(psock, msg);
	sk_psock_data_ready(sk, psock);
	return copied;

sk_psock_backlog() treats ret <= 0 as a hard error. It reports EPIPE and
clears SK_PSOCK_TX_ENABLED, so all later traffic on that psock is
dropped.

The next patch in the series, "bpf, sockmap: Do not stop forwarding on
a skb without data", appears to fix this. It adds the following to
sk_psock_backlog():

				if (!ret && !len)
					break;

It also adds an early return for !len on the egress side of
sk_psock_handle_skb(). The selftest "selftests/bpf: Test empty UDP
datagram through sockmap" covers the redirect case. So this only
affects the intermediate state of the series.

[Severity: High]
With only this patch applied, can a blocking recvmsg() spin forever here?

Take the case above, where an empty datagram redirected with
BPF_F_INGRESS breaks the target's backlog. TX is cleared and the skb
stays on ingress_skb. Once this new block has consumed the empty msg,
the next blocking recvmsg() goes like this:

  - psock_has_data() is true because ingress_skb is non-empty.
  - sk_psock_peek_msg() returns NULL.
  - sk_msg_recvmsg() returns 0.
  - udp_msg_wait_data() returns 1 without sleeping, because
    udp_msg_has_data() is true.

udp_bpf_recvmsg() then does:

		data = udp_msg_wait_data(sk, psock, timeo);
		if (data) {
			if (psock_has_data(psock))
				goto msg_bytes_ready;

That loops under lock_sock() without sleeping, checking signals or
rescheduling.

The empty-datagram trigger looks fixed by "bpf, sockmap: Do not stop
forwarding on a skb without data" later in the series, because it
dequeues zero-length skbs in sk_psock_backlog().

Separately, this isn't a bug introduced by this patch, but the same loop
still seems reachable whenever sk_psock_backlog() hits some other hard
error and does goto end without dequeuing the skb. One example is an
egress redirect to an unconnected UDP socket, where udp_sendmsg()
returns -EDESTADDRREQ. ingress_skb then stays non-empty while
ingress_msg is empty, and the msg_bytes_ready / udp_msg_wait_data()
loop never blocks.

>  	copied = sk_msg_recvmsg(sk, psock, msg, len, flags);
>  	if (!copied) {
>  		long timeo;

[Severity: Medium]
Is there a window between the new sk_psock_peek_msg() check and the
second peek inside __sk_msg_recvmsg()?

ingress_msg is filled without lock_sock(). For example, this path runs
in softirq on another CPU:

sk_psock_verdict_data_ready()
  udp_read_skb()
    sk_psock_verdict_apply()
      sk_psock_skb_ingress_self()

sk_psock_backlog() also queues to ingress_msg while holding only
work_mutex. Each peek is protected only by ingress_lock.

The first peek can see a NULL head while lock_sock() is held. That
happens when psock_has_data() was true only because of ingress_skb,
after goto msg_bytes_ready, or when a concurrent reader drained the
queue before lock_sock(). If an empty msg is queued in that window,
__sk_msg_recvmsg() sees sge->length == 0 with copied == 0 and returns
-EFAULT. udp_bpf_recvmsg() treats any non-zero copied as final, so the
application gets that -EFAULT.

The next recvmsg() would recover through the new check. Should the
zero-length handling sit where the head is actually consumed, so this
path can't return a spurious -EFAULT?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209093013.813650-1-yangfeng59949%40163.com
