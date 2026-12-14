Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240960;
	b=cG6bOEfNIFewsb1Rrul8oflR5Fnz2/bHd4g9vCAQQtBATS+yK2uP4Bg8P7XEaWsI8n6B
	 BXllrdUDYqlSO0Pqfhfe2nya9vSRxu1KXt+zOtnMmSYfhHH2wEMdjQHBxbfs2K2YWX00M
	 eJvD/QuI4KSPbM3n4hRYXQCRYILBsg6tq+4TzA/dNT0011kVS5oDQY4dIheLB5Adjy+/n
	 /1n4keWh3UI77id3sMggJFEd9ypbKSXAuUP5WilPJBkaXnNC3I25UllirXgTH8/kqONDz
	 vKNoRnzLNzrPdlzL6dQ/JrVUliPMQODZQoUmWlxANCbIu4qTjmooOGmU57RYy83dZZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240960;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oRekbZm+A47FeIOTyMtO4Vk5pzwdyOF7bwlcgJuoNLY=;
	b=SiZLLzwWjDYLHSBIaOSwz0kBWseKiwpnJ0VvjVDvev40zamo3VUvx1u2nDMDOm6PQiSB
	 RldiOvAb3OS001EC2iIia0yCoPzu7FC9MTQE6EpfgwK3ck5qhGAVEXNuBXXLTQ/cnztKE
	 l2d3LlBHv5m6qVT8uN+1w5nS8/JUj28OEl7ikYhBLvRlV++yAegk5HSs5IDC84DvYbT2s
	 O4n580mPBByDO4Tjz29xW+PY9AZyGF4OhOIv1vmMMTAi8LhPNP6j1vbp9Oia/n+89p8p/
	 x65o9tjNiT4UnFohiQ5Z+Jw/v8d/FdT3dj0WJIwUBnk8FWKC83MLGPciMJPkdlcsdyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSxMJfR0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B892606A33E;
	Mon, 14 Dec 2026 09:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSxMJfR0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 229A61F00936;
	Mon, 14 Dec 2026 09:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240959;
	bh=oRekbZm+A47FeIOTyMtO4Vk5pzwdyOF7bwlcgJuoNLY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lSxMJfR0wjZWTlnoiaEtQ1V8DQ/e++6k/al11X0t9AInx0NlNfWtyJ87fGLCcn0wv
	 gX5JykI6Lq9q5l9wWq9iNay3zvwPGPCQJILjwQEJMauG9ik36/Ilr1AUaN7UeeLbn/
	 yvLjQ+z5nywNPA7fLl3PR7Rhx1/F8xWuV7zfGSU2o7KoZ47NYXp5KPZYVvLtfIeM3I
	 zn+sLUn4M7Flh8flbVStj+T6nOWPln/CY+UCtYTVG812dmTbhdgZLAh6fJEDpIEEbV
	 OztRp98IcrTgwuVvxBuo06Zsa985X2jKygePPOgbMCysiecP1uyB7S9abb43dU6dm4
	 /3Co3WjxmhPcA==
Subject:
 Re: [PATCH v2 1/3] bpf, sockmap: Do not stop forwarding on a skb without data
From: netdev-bot+sashiko@kernel.org
To: yangfeng59949@163.com
Cc: john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, cong.wang@bytedance.com, ast@kernel.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Mon, 14 Dec 2026 09:35:58 +0000
Message-ID: <179724095867.3136.18098237721197863079@kernel.org>
In-Reply-To: <20261210080717.714793-2-yangfeng59949@163.com>
References: <20261210080717.714793-2-yangfeng59949@163.com>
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

- [Medium] The ingress direction is still only partly fixed once the
  whole series is applied.
- [Low] The commit message presents the trigger as UDP only ('For UDP a
  single empty datagram is enough to trigger this').

--

bpf, sockmap: Do not stop forwarding on a skb without data

This commit makes sk_psock_backlog() treat a zero length skb as fully
processed instead of a hard error, so the psock is no longer stopped with
EPIPE. It also skips the egress send for such skbs, so they cannot spin on
-EAGAIN while the target send buffer is full.

> For UDP a single empty datagram is enough to trigger this.

[Severity: Low]
Should the commit message mention TCP here too? The most common zero
length skb on this path looks like the TCP FIN-only segment.

tcp_read_skb() unlinks every skb, including the FIN-only one with
skb->len == 0, and passes it to the verdict actor:

net/ipv4/tcp.c:tcp_read_skb() {
    ...
		tcp_flags = TCP_SKB_CB(skb)->tcp_flags;
		used = recv_actor(sk, skb);
    ...
		if (tcp_flags & TCPHDR_FIN)
			break;
    ...
}

sk_psock_verdict_recv() does not filter on length. So in any skb_verdict
redirect setup, every peer FIN goes through sk_psock_skb_redirect() into
the target's ingress_skb.

Before this patch, an egress redirect of that FIN set sk_err = EPIPE on
the target and cleared SK_PSOCK_TX_ENABLED on every connection close.
After this patch, the egress FIN is dropped without any report. An ingress
FIN redirect now leaves an empty sk_msg queued while forwarding continues.

This patch has a Fixes: tag. Could the commit message also describe this
change in TCP close behaviour, so stable backporters know about it?

> diff --git a/net/core/skmsg.c b/net/core/skmsg.c
> index 4089901a95812..bb90e873d2bdb 100644
> --- a/net/core/skmsg.c
> +++ b/net/core/skmsg.c

[ ... ]

> @@ -732,6 +734,8 @@ static void sk_psock_backlog(struct work_struct *work)
>  						schedule_delayed_work(&psock->work, 1);
>  					goto end;
>  				}
> +				if (!ret && !len)
> +					break;
>  				/* Hard errors break pipe and stop xmit. */
>  				sk_psock_report_error(psock, ret ? -ret : EPIPE);
>  				sk_psock_clear_state(psock, SK_PSOCK_TX_ENABLED);

[Severity: Medium]
On ingress, does this break leave a zero length sk_msg on the target's
ingress_msg that no reader can consume?

For an ingress skb with len == 0, sk_psock_handle_skb() still calls
sk_psock_skb_ingress(). sk_psock_skb_ingress_enqueue() then queues a msg
with sg.start == sg.end == 0 and sg.size == 0:

net/core/skmsg.c:sk_psock_skb_ingress_enqueue() {
    ...
	copied = len;
	msg->sg.start = 0;
	msg->sg.size = copied;
	msg->sg.end = num_sge;
	msg->skb = take_ref ? skb_get(skb) : skb;

	sk_psock_queue_msg(psock, msg);
    ...
}

When a reader reaches that msg, __sk_msg_recvmsg() gets copy == 0 and
returns -EFAULT without dequeuing it:

net/core/skmsg.c:__sk_msg_recvmsg() {
    ...
			if (!copy) {
				/* The elements in front of i are used up */
				if (!peek)
					msg_rx->sg.start = i;
				copied = copied ? copied : -EFAULT;
				goto out;
			}
    ...
}

The follow-up commit "bpf, sockmap: Fix recvmsg() stall on an empty UDP
datagram" handles this only in udp_bpf_recvmsg(). The other readers still
stall:

  - tcp_bpf_recvmsg() and unix_bpf_recvmsg() call sk_msg_recvmsg() with no
    equivalent handling, so they return -EFAULT on every call.

  - tcp_bpf_recvmsg_parser() returns -EFAULT, or a false EOF when
    is_next_msg_fin() matches on TCP_SKB_CB() of the redirected skb.

bpf_sk_redirect_map() rejects BPF_F_INGRESS only for vsock targets. So an
empty UDP datagram from a remote peer, or a TCP FIN-only skb, can be
redirected with BPF_F_INGRESS to a TCP or AF_UNIX socket in the map.

The head-of-line stall itself predates this patch. Before it, though, the
backlog stopped after the zero length skb. With the new break, the backlog
keeps queuing later redirected skbs behind the stuck head. Each one is
charged to the target's sk_rmem_alloc by skb_set_owner_r().

Once rmem exceeds sk_rcvbuf, sk_psock_create_ingress_msg() returns NULL:

net/core/skmsg.c:sk_psock_skb_ingress() {
    ...
	msg = sk_psock_create_ingress_msg(sk, skb);
	if (!msg)
		return -EAGAIN;
    ...
}

sk_psock_backlog() then reschedules itself every jiffy until the socket is
closed. sk_msg_is_readable() also keeps reporting the socket as readable,
so poll/epoll would spin.

For non-UDP ingress targets, is the redirection still unusable after one
empty skb? If so, the kernel now also pins up to sk_rcvbuf of memory and
runs the work every jiffy.

Would it be better not to queue a zero length sk_msg on ingress_msg at
all? The TCP self-ingress FIN marker that is_next_msg_fin() relies on
would still need to be kept.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210080717.714793-1-yangfeng59949%40163.com
