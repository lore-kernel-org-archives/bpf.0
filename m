Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240961;
	b=wrNoeW8iDG+UOjOL14HoETLTJQvGLYZ1wAie78e6Q+R/k78WUKu2BhshE0Al7GisnLr7
	 P0HgHLuATd/nZB/qWoWvqNpGAP+T+0VCi529HZ+sHPzcKCbKFaAjarPUPpRHT5jmHMWXI
	 Nj4f3AKBeiuZRn22IscJwP6Lt8jkh6GJsUXBdhQNZU3Bhp6d/YJgCm/fcpu5upLJFOYs4
	 nSf9pGhVyRkmOwSA9qFboHDLoBhNJlYzkB88KrFaNCWpG6fSx5z9ChF1SAKSREKgbiVNK
	 jPhN92JT6jUa0siRd7hGHwXN/K6Fn0mWWzXvqUKi9d8X09ncwb2HPlANotfNADM71zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240961;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3l7rWgcG7kcZVeVzERa3heCRO05d/tVrM22YwFD/mIc=;
	b=eHZSYQXBXZ3coRU/5JEwfDtTM2JEnOvGVZCBSgGA9IR0S4R7kMdVdHYT/6jA9pnVK650
	 PRpTct/mt3BaH4+dHQmGlbFk/HlWYprKk+mctIaS10Qu57Yr72XH05CLoKpzL1RLOXmPs
	 KTHPPKtu/p+7bOAhmBYvPKrZwjsIQlvvD+dV2+ie7LIR6z/UhOA/r2aAupF91PBhjucqm
	 WNCX7ZjCP2oG3g5DRppZoLdb5aStWOXWlA7FGbs+wQj9uxmcneng83WG581IQRsiw19lu
	 oc9Xf4JoVTduVNgfA629jDjXx+wF40OS5QeAlcAX/jhW6xpCZhyKqOI1cZHq+hopWXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9OtIFeq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2E7606A688;
	Mon, 14 Dec 2026 09:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9OtIFeq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65CD81F01563;
	Mon, 14 Dec 2026 09:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240961;
	bh=3l7rWgcG7kcZVeVzERa3heCRO05d/tVrM22YwFD/mIc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J9OtIFeqOigOn8tYtOvUDllVZEJ+1rMrA7ZwMezWFZKqREUkFcOLphG8WgxlezEmQ
	 49Z8b4V7OfXb1oTqKlHAsAvW2HZC5T5l61xY6yjXlmgmgFchvyTOkFkgDROxAX88+I
	 6R2WN/a2zC+Wl4itNo9qs2zU8J/KNgHUQEQS8YRY8KA/0oSSkJ3arDMJF7GRowa9CA
	 Ll9U1OwtY8Gp3mIplWsuMYPmWJwD5VmisgOq8GmQldx3cRUCWiWiqxPcJsnh3ixFtg
	 Zms+srbasoLM3xVwJfAmIOB+hhExv96u5vtrBmRPImS90w0LJp7bMuOCyaRdFmK01k
	 2U2GCW+apC82w==
Subject:
 Re: [PATCH v2 2/3] bpf, sockmap: Fix recvmsg() stall on an empty UDP datagram
From: netdev-bot+sashiko@kernel.org
To: yangfeng59949@163.com
Cc: john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, cong.wang@bytedance.com, ast@kernel.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Mon, 14 Dec 2026 09:35:59 +0000
Message-ID: <179724095998.3136.15110620811826047@kernel.org>
In-Reply-To: <20261210080717.714793-3-yangfeng59949@163.com>
References: <20261210080717.714793-3-yangfeng59949@163.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 2 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is UDP-only, but the same stall is still reachable on
  AF_UNIX sockets, including through an empty UDP datagram.
- [High] An empty UDP datagram that a sk_skb verdict program redirects
  with BPF_F_INGRESS to a TCP socket in a sockmap still stalls that TCP…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the commit
  message relies on the same hazard.

--

bpf, sockmap: Fix recvmsg() stall on an empty UDP datagram

With this commit, udp_bpf_recvmsg() consumes a zero length sk_msg at the
head of psock->ingress_msg when sk_msg_recvmsg() returns -EFAULT, and
reports it as a zero length read. With MSG_PEEK the message stays
queued. sk_msg_recvmsg() itself is not changed, so the TCP FIN handling
keeps working.

> diff --git a/net/ipv4/udp_bpf.c b/net/ipv4/udp_bpf.c
> index ad57c4c9eaab6..454f2d1b56ff2 100644
> --- a/net/ipv4/udp_bpf.c
> +++ b/net/ipv4/udp_bpf.c
> @@ -84,6 +84,19 @@ static int udp_bpf_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
>  	lock_sock(sk);
>  msg_bytes_ready:
>  	copied = sk_msg_recvmsg(sk, psock, msg, len, flags);
> +	if (copied == -EFAULT) {
> +		struct sk_msg *msg_rx = sk_psock_peek_msg(psock);
> +
> +		if (msg_rx && !msg_rx->sg.size) {
> +			if (!(flags & MSG_PEEK)) {
> +				msg_rx = sk_psock_dequeue_msg(psock);
> +				kfree_sk_msg(msg_rx);
> +			}
> +			release_sock(sk);
> +			ret = 0;
> +			goto out;
> +		}
> +	}

[Severity: High]
The empty sk_msg is only handled in udp_bpf_recvmsg(). Can the same
stall still happen on AF_UNIX sockets in a sockmap?

unix_bpf_recvmsg() in net/unix/unix_bpf.c calls the same helper on the
same psock->ingress_msg queue. It only handles a zero return:

net/unix/unix_bpf.c:unix_bpf_recvmsg() {
    ...
msg_bytes_ready:
	copied = sk_msg_recvmsg(sk, psock, msg, len, flags);
	if (!copied) {
    ...
	mutex_unlock(&u->iolock);
	sk_psock_put(sk, psock);
	return copied;
}

So the -EFAULT from __sk_msg_recvmsg() goes straight back to userspace,
and the empty message stays at the head of the queue.

An empty sk_msg seems to have two ways to get there. First, a native
AF_UNIX SOCK_DGRAM sender can send len == 0. unix_read_skb() passes the
skb to the verdict path without checking its length:

unix_read_skb()
  sk_psock_verdict_recv()
    sk_psock_verdict_apply()     /* SK_PASS */
      sk_psock_skb_ingress_self(psock, skb, 0, 0)
        sk_psock_skb_ingress_enqueue()   /* sg.size == 0 */

Second, a remote peer can send an empty UDP datagram that gets
redirected with BPF_F_INGRESS to a connected AF_UNIX dgram socket.
bpf_sk_redirect_map() only requires TCP_ESTABLISHED for non-TCP
targets. sk_psock_backlog() then calls sk_psock_skb_ingress() with
len == 0, which queues the empty sk_msg on the unix socket. With the
preceding "bpf, sockmap: Do not stop forwarding on a skb without data"
patch, later datagrams keep queueing up behind it.

Either way, three things follow:

- the !sk_psock_queue_empty() check keeps __unix_recvmsg() from being
  used;
- sk_msg_is_readable() keeps poll() reporting POLLIN;
- nothing behind the empty message can be read until close().

The commit message says "UDP has no such convention". Doesn't that
reasoning apply to AF_UNIX as well?

vsock_bpf_recvmsg() in net/vmw_vsock/vsock_bpf.c has the same pattern:

	copied = sk_msg_recvmsg(sk, psock, msg, len, flags);
	while (copied == 0) {

That case is less certain. It would need a zero length virtio-vsock
OP_RW packet to reach virtio_transport_read_skb() on a stream or
seqpacket socket.

Would it make more sense to handle this once, instead of special casing
each protocol wrapper? One option is to handle it in __sk_msg_recvmsg()
with an exception for the TCP FIN case. Another is to not enqueue zero
length sk_msgs for datagram sockets at all.

[Severity: High]
The commit message says:

    sk_msg_recvmsg() is left untouched so the TCP is_fin handling keeps
    working.

Does that still hold when the empty message on a TCP socket came from a
UDP datagram through a sockmap redirect?

bpf_sk_redirect_map() allows a BPF_F_INGRESS redirect to any non-LISTEN
TCP socket. For a zero length UDP skb the path is:

sk_psock_skb_redirect()
  sk_psock_backlog()
    sk_psock_handle_skb(ingress)
      sk_psock_skb_ingress(psock, skb, 0, 0)
        sk_psock_skb_ingress_enqueue()  /* sg.size == 0, UDP skb */

With the preceding sk_psock_backlog() patch, this counts as processed:

				if (!ret && !len)
					break;

So later data queues up behind the empty message on the TCP socket.

If the target psock has no verdict program, tcp_bpf_recvmsg() is used.
It returns the -EFAULT from sk_msg_recvmsg() on every call and never
dequeues the message.

If the target has a verdict program, tcp_bpf_recvmsg_parser() relies on
is_next_msg_fin():

		if (skb && TCP_SKB_CB(skb)->tcp_flags & TCPHDR_FIN)
			return true;

For a UDP skb, that byte of skb->cb belongs to inet_skb_parm (or
inet6_skb_parm for IPv6), not to the TCP flags. On typical little endian
IPv4 the FIN bit would not be seen, so -EFAULT comes back on every call.

If the aliased bit does happen to be set, wouldn't recvmsg() return 0 (a
false EOF) on every call? Wouldn't it also advance tp->copied_seq for a
FIN that doesn't exist?

>  	if (!copied) {
>  		long timeo;
>  		int data;

[Severity: High]
This is a pre-existing issue and this patch didn't introduce it, but the
commit message depends on it:

    Without it an empty skb is left at the head of psock->ingress_skb
    with SK_PSOCK_TX_ENABLED cleared, and once the empty sk_msg is
    consumed here psock_has_data() stays true forever, so
    udp_msg_wait_data() reports data without ever sleeping and a
    blocking recvmsg() spins on msg_bytes_ready while holding
    lock_sock().

The preceding patch avoids this only for zero length skbs. Can other
hard errors in sk_psock_backlog() still leave an skb stuck in
psock->ingress_skb?

net/core/skmsg.c:sk_psock_backlog() {
    ...
				/* Hard errors break pipe and stop xmit. */
				sk_psock_report_error(psock, ret ? -ret : EPIPE);
				sk_psock_clear_state(psock, SK_PSOCK_TX_ENABLED);
				goto end;
    ...
}

The skb is not dequeued here. Once SK_PSOCK_TX_ENABLED is cleared, the
worker never drains it.

One way to get there is an egress redirect (flags == 0) to a connected
UDP socket where skb_send_sock() -> udp_sendmsg() fails. Some examples:

- -EMSGSIZE under IP_PMTUDISC_DO;
- -EPERM from a netfilter OUTPUT drop, an LSM denial or a cgroup hook;
- -ENETUNREACH after a route change;
- -EDESTADDRREQ after the target disconnects.

A blocking recvmsg() on that socket then loops:

udp_bpf_recvmsg()
  lock_sock(sk)
  sk_msg_recvmsg()            /* 0, ingress_msg empty */
  udp_msg_wait_data()
    udp_msg_has_data()        /* 1, ingress_skb not empty, no sleep */
  if (psock_has_data(psock))
      goto msg_bytes_ready;

The loop has no cond_resched(), no signal check and no sk_err check.
Wouldn't that leave the task spinning and unkillable?

close() would block as well, since sock_map_close() takes lock_sock().
Removing the socket from the map doesn't purge ingress_skb either,
because the spinning thread holds a psock reference from
sk_psock_get().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210080717.714793-1-yangfeng59949%40163.com
