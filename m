Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155633;
	b=RHX0fqRIgH1FspJoq76tIyC7JWA0EMC5Wj4Qsf27hS+RxRC9BFNotIBwvLCO2ZOQdw7i
	 iSRa8GcTIizxF1pTuoDR2o8q5n96w8x9w6I4oS0Yx7TyotvFeELzwiliveNtTkZpZqrfr
	 sF5GYt2lHWuG4t4K3ytKrV2DoxRiTundiNbKCIUb9tGxu6gwIv2JYXhZJmt9BFymowM15
	 9WZlM0Mbvkf39oftxpRNNzfMDf8wyjYVbzb2yBM/fOofRRIDyZKu3Hhkn4zPB/Vys+xtR
	 JWIKyNcL9YeMIfR5JqB04E9uwimqZu7ggdpjCHK54MfKcVgPQ9YUB/oaLfdwJeshNjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155633;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H6Iea+x33lw+qscn4sbA1mdoCpdeLZ3oFunWGI84Y+8=;
	b=NYE094GrTqAfRvSFxdStniKzLTm8YZbT+3d57v352GhzLXcO1w/IPVDyOHhchVEzfF7k
	 ovsHz+j2m2pI4shAJ8+Hlv32ZyBUVjNNqjHMFKasbJnX16fKb8fzXZTMl+UgievpMB8/O
	 UUZyhJJD5ZasPX/8NhbjMYX6/+Hr4dUvq1neW0t8weZ4g5dA42LypXPUcCU5W2Gb8kW3K
	 JjblOuteWCACG5VUYQBbV71kmEjwKyw6aQWXQv5kfnvIiDgN+M1MzmqwIBDYIj17ao1aJ
	 d+EVe1mHHCWuJQy/zGOZb9CTLrEbQkl5nPl8uYf8f0b/moMB/IjjYSFnbuQS0dc6+TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S18X2hJW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897F1606A33A;
	Sun, 13 Dec 2026 09:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S18X2hJW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82EEC1F01563;
	Sun, 13 Dec 2026 09:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155633;
	bh=H6Iea+x33lw+qscn4sbA1mdoCpdeLZ3oFunWGI84Y+8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S18X2hJWSkVwrd3nI8uGqzF/j3HDlKaGlx6kWMBlSfTHc9Y18KtZtOdow15ZxPH0Y
	 9Uh80m+byWyQs1M/70WClp0rqZdL6mBjFpgQoM8HcSH/Ww0GQaiv4Ofh4o8Ww05dyQ
	 vGC3B3aoB7OEEJgvyXFDKmnvSQlyovRh6HcybDxKZHt+BGi2V+Fqds+B6qu5KBxGMN
	 l9P8qJd4dCxD7EdX8EDh/d704l6+q6tz7ydjs0YxbngnmMn6NimXCn0grN0IY10xfW
	 OM7cNsFSgorDNqjq0BvwklnCPuZzIlBjcBC6BWLmEw0lpGLl1tns0esBvi0kHYafVd
	 WPCHoZkekzb5w==
Subject:
 Re: [PATCH 2/3] bpf, sockmap: Do not stop forwarding on a skb without data
From: netdev-bot+sashiko@kernel.org
To: yangfeng59949@163.com
Cc: john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, cong.wang@bytedance.com, ast@kernel.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Sun, 13 Dec 2026 09:53:52 +0000
Message-ID: <179715563205.3136.1949142947095247183@kernel.org>
In-Reply-To: <20261209093013.813650-3-yangfeng59949@163.com>
References: <20261209093013.813650-3-yangfeng59949@163.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] On the ingress side the fix is incomplete for redirect targets
  that are not UDP.
- [Low] The commit message only covers empty UDP datagrams, but the
  change applies to every zero-length skb in sk_psock_backlog(),…

--

bpf, sockmap: Do not stop forwarding on a skb without data

This patch changes sk_psock_backlog() so that a zero length skb counts
as fully processed instead of being treated as a hard error that
reports EPIPE and clears SK_PSOCK_TX_ENABLED. It also makes
sk_psock_handle_skb() return 0 straight away for a zero length egress
skb, so that an empty datagram cannot sit at the head of ingress_skb
spinning on -EAGAIN.

> diff --git a/net/core/skmsg.c b/net/core/skmsg.c
> index 4089901a95812..bb90e873d2bdb 100644
> --- a/net/core/skmsg.c
> +++ b/net/core/skmsg.c
> @@ -651,6 +651,8 @@ static int sk_psock_handle_skb(struct sk_psock *psock, struct sk_buff *skb,
>  			       u32 off, u32 len, bool ingress)
>  {
>  	if (!ingress) {
> +		if (!len)
> +			return 0;

[Severity: Low]
The commit message only talks about empty UDP datagrams. This change
also affects zero length TCP FIN skbs.

tcp_read_skb() unlinks FIN-only skbs with len == 0 and hands them to the
actor before it checks TCPHDR_FIN:

net/ipv4/tcp.c:tcp_read_skb() {
    ...
		tcp_flags = TCP_SKB_CB(skb)->tcp_flags;
		used = recv_actor(sk, skb);
    ...
		if (tcp_flags & TCPHDR_FIN)
    ...
}

A verdict program that redirects everything, as a typical TCP sockmap
proxy does, therefore queues the FIN on the target's ingress_skb:

tcp_read_skb()
  sk_psock_verdict_recv()
    sk_psock_skb_redirect()
target sk_psock_backlog()   /* len == 0 */

Before this patch, the egress path got 0 back from
skb_send_sock()->__skb_send_sock(). The backlog then reported EPIPE on
the target and cleared SK_PSOCK_TX_ENABLED whenever the source peer
closed.

With this patch the FIN is dropped silently and the target keeps
forwarding.

That may well be an improvement. Could the commit message describe this
change in TCP teardown behaviour for redirect targets, so that reviewers
and stable backporters know about it?

>  		if (!sock_writeable(psock->sk))
>  			return -EAGAIN;
>  		return skb_send_sock(psock->sk, skb, off, len);
> @@ -732,6 +734,8 @@ static void sk_psock_backlog(struct work_struct *work)
>  						schedule_delayed_work(&psock->work, 1);
>  					goto end;
>  				}
> +				if (!ret && !len)
> +					break;

[Severity: High]
Does this fully handle the ingress case when the redirect target is not
a UDP socket?

On ingress, sk_psock_handle_skb() still calls sk_psock_skb_ingress().
sk_psock_skb_ingress_enqueue() then puts an sk_msg with sg.size == 0 on
the target's ingress_msg and returns 0. The new check counts that as
success, dequeues the skb and keeps forwarding.

The only reader that drains an empty sk_msg seems to be
udp_bpf_recvmsg(), added by the earlier patch "bpf, sockmap: Fix
recvmsg() stall on an empty UDP datagram". tcp_bpf_recvmsg(),
unix_bpf_recvmsg() and vsock_bpf_recvmsg() all go through
sk_msg_recvmsg()->__sk_msg_recvmsg(). There, a zero length first
element hits this:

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

The message is not dequeued, so every later recvmsg() gets -EFAULT on
the same head message. tcp_bpf_recvmsg_parser() only special cases the
message when msg->skb carries FIN, and even then it returns 0 without
dequeuing.

sock_map_redirect_allowed() does not require the source and target to
use the same protocol. A UDP socket whose verdict program redirects with
BPF_F_INGRESS to a TCP, AF_UNIX or vsock socket could still be wedged by
one empty datagram from any peer:

udp_read_skb()
  sk_psock_verdict_recv()
    sk_psock_skb_redirect()           /* queued on target ingress_skb */
target sk_psock_backlog()
  sk_psock_skb_ingress()
    sk_psock_skb_ingress_enqueue()    /* empty sk_msg, returns 0 */
target tcp_bpf_recvmsg() / unix_bpf_recvmsg()
  __sk_msg_recvmsg()                  /* -EFAULT, msg stays at head */

Isn't this the outcome the commit message says is fixed ("one empty
datagram from any peer ends the redirection for good")?

The behaviour after the wedge is also different from before. Previously
the worker stopped with EPIPE. Now SK_PSOCK_TX_ENABLED stays set, so
later skbs are charged to the target through skb_set_owner_r() and pile
up behind a message the reader cannot get past.

Once sk_rmem_alloc exceeds sk_rcvbuf, sk_psock_create_ingress_msg()
returns NULL and the backlog gets -EAGAIN. From then on it reschedules
itself every jiffy through schedule_delayed_work(&psock->work, 1) for as
long as the socket stays in the map.

The SK_PASS path in sk_psock_verdict_apply() reaches
sk_psock_skb_ingress_self() with len == 0 as well, without going
through the backlog, and it has no zero length guard either.

Would it work better to avoid queueing the empty sk_msg on ingress, for
example by skipping the enqueue when len is 0? Or should
__sk_msg_recvmsg() handle empty messages for all of its callers?

>  				/* Hard errors break pipe and stop xmit. */
>  				sk_psock_report_error(psock, ret ? -ret : EPIPE);
>  				sk_psock_clear_state(psock, SK_PSOCK_TX_ENABLED);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209093013.813650-1-yangfeng59949%40163.com
