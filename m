Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944183;
	b=aIxGdzYhN6dIglAKJXQtgRs16WCTOaXEiTma52fhGFsXNzCV0hPVs21r1tG46QrDxmnM
	 396HcD6wDuK61V6V4vO85LZh+UN3ihbKlY5mqS/vO7abeaIoazqPmrxQe4NLvdkpUDNgv
	 qSJiwtnIT8t8DC1aePqKE9jE3f3aEYGhKNJlGpBWjrijZsX2QD3In322JPNMn4Wpt7o4e
	 XlUkvdEO8ptb/7P6Or357MuVMWFZphe6zlxYo6ftGWh5fgez7FDNIWCLNurf22MMGuGAx
	 gRTltuYBRTzMm5++UcX2n1r/ljWFYznANgAjCIcYU/UWfPjGcCFhgWTLVmGEYJ/2t7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944183;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Gx/axhFMe/OwItBEka29D8R0YeN4Z22qoAdtFEuPSlc=;
	b=Sl+SI+PiAdHbMypxfpvcBjvDZi7QWAJZ417tncufjGIHnXKX+IeJWvQsFAncS4MJASpd
	 DBk1i77HYIdFq7o9gAMKZIZKf+NOni89+k0c3tUeyjrHq+cS6G9C7o8tUR36JUoNm52Dt
	 zkBpG1SsUGHxS7fh4HvoisSawlJYc1U/SxulbrStIBw+IS7svuC73Kti3Bsq3yYK4DW+l
	 XsvoBg6nvEXzaFTdAPuHaN3P+GOUL+BwGlUouxGq5K7YRBr1DH0W3oGcnBV2j4v41VvGy
	 UmVlCgAfsJHwyHZ9lWJevhRQuMZwQRXYE+/1feLjn+c+4XuezJd+4w1CFbr9r98elUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpqyvqRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE51606A327;
	Thu, 10 Dec 2026 23:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpqyvqRy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714BB1F0092B;
	Thu, 10 Dec 2026 23:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944182;
	bh=Gx/axhFMe/OwItBEka29D8R0YeN4Z22qoAdtFEuPSlc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SpqyvqRyGrl6eWiZXV3o9YWStVQhtPUsSyAbUlaUw9TWVFseSijmm1Wo9SA35kR71
	 DYYPH8AzhTx/56Ploq0G+j1yySbunYeFds0LGUwiKGf6uKl94jcwauZtLP4CCcCnhD
	 Z5uQ55obLqo4I7gg9to/BP4EOZwpDp+Nz2jN5h9xz4LBR0JdhpgZ0tXVC4MAC2kRXj
	 K1iv4zGCQzwmr314aAp6j7HR8llKjPYYHUngN1KK6zhidqD+xbMeymUt8Qr1Mi/42O
	 iRLiJI9M1bSTnEAicrBA9JAwzQQGGYjrAsqd/oIspiJcBQZPpsfpLzfsf2Mhv2TZbu
	 5rVeb4FBHsKtw==
Subject: Re: [PATCH net v2 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
From: netdev-bot+sashiko@kernel.org
To: tavip@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, sdf@fomichev.me, kaiyuanz@google.com,
 dsahern@kernel.org, idosch@nvidia.com, john.fastabend@gmail.com,
 jakub@cloudflare.com, jiayuan.chen@linux.dev, sd@queasysnail.net,
 ilias.apalodimas@linaro.org, hawk@kernel.org, herbert@gondor.apana.org.au,
 ecree.xilinx@gmail.com, bpf@vger.kernel.org
Date: Thu, 10 Dec 2026 23:09:40 +0000
Message-ID: <179694418097.3148.5600854632891493722@kernel.org>
In-Reply-To: <fa7f6e2bdd27a01981bcb64eb192c489822e02a5.1796673102.git.tavip@google.com>
References: <fa7f6e2bdd27a01981bcb64eb192c489822e02a5.1796673102.git.tavip@google.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch widens what skb->unreadable means, but only one
  consumer was updated to match.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is still
  reachable after it.

--

inet: frag: propagate unreadable flag during fragment reassembly

This patch makes reassembly copy fp->unreadable onto head->unreadable when
it chains an unreadable fragment onto head's frag_list. It also copies the
flag onto the wrapper clone in inet_frag_reasm_prepare(). Finally, it
updates validate_xmit_unreadable_skb() to handle a head whose own frags are
readable while the unreadable net_iovs sit in the frag_list.

> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f330d0a398233..0614d616569d0 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c

[ ... ]

> @@ -710,6 +711,7 @@ void inet_frag_reasm_finish(struct inet_frag_queue *q, struct sk_buff *head,
>  				head->data_len += fp->len;
>  				head->len += fp->len;
>  				head->truesize += fp->truesize;
> +				head->unreadable |= fp->unreadable;
>  
>  				*nextp = fp;
>  				nextp = &fp->next;

[Severity: Medium]
Does this change what skb->unreadable means in a way that other users of
the flag don't expect?

Suppose the first fragment is readable and a later fragment is a net_iov.
skb_try_coalesce() refuses to merge them, so fp is chained onto the
frag_list. Head then has unreadable=1, but every entry in head's own
frags[] is a struct page frag.

Before this patch, a set bit meant the skb's own frags were net_iovs. Only
validate_xmit_unreadable_skb() has been updated for the new meaning.

tcp_recvmsg_locked() chooses the dmabuf path from the head's flag alone:

net/ipv4/tcp.c:tcp_recvmsg_locked() {
    ...
				err = tcp_recvmsg_dmabuf(sk, skb, offset, msg,
							 used);
    ...
}

tcp_recvmsg_dmabuf() relies on the old meaning:

net/ipv4/tcp.c:tcp_recvmsg_dmabuf() {
    ...
			/* !skb_frags_readable() should indicate that ALL the
			 * frags in this skb are dmabuf net_iovs. We're checking
			 * for that flag above, but also check individual frags
			 * here. If the tcp stack is not setting
			 * skb_frags_readable() correctly, we still don't want
			 * to crash here.
			 */
			if (!skb_frag_net_iov(frag)) {
				net_err_ratelimited("Found non-dmabuf skb with net_iov");
				err = -ENODEV;
				goto out;
			}
    ...
}

A remote sender controls how its datagrams are fragmented. Can it now send
a MSG_SOCK_DEVMEM reader into this error path, so the reader gets -ENODEV
and the kernel logs a message meant to flag a stack bug?

__pskb_pull_tail() also gives up as soon as the flag is set:

net/core/skbuff.c:__pskb_pull_tail() {
    ...
	if (!skb_frags_readable(skb))
		return NULL;
    ...
}

Pulls that stayed inside head's own readable page frags used to succeed.
One example is an L4 header in the first fragment's page frags, on drivers
that keep only the Ethernet and IP headers in the linear area. Would those
datagrams now be dropped at pskb_may_pull()?

That would conflict with this part of the commit message:

    Unlike rejecting mixed-readability fragments outright, this preserves
    fragmented datagrams for consumers such as io_uring zcrx that handle
    readable and unreadable fragments individually.

skb_try_coalesce() enforces its no-mixing rule only through the flag:

net/core/skbuff.c:skb_try_coalesce() {
    ...
	/* All frags in an skb must either all be struct page-backed or all
	 * belong to the same memory provider instance; do not coalesce skbs
	 * that would mix them.
	 */
	if (skb_frags_readable(from) != skb_frags_readable(to))
		return false;
    ...
}

___pskb_trim() clears the flag only when both frags and frag_list are gone:

net/core/skbuff.c:___pskb_trim() {
    ...
	if (!skb_shinfo(skb)->nr_frags && !skb_has_frag_list(skb))
		skb->unreadable = 0;
    ...
}

A trim can drop the unreadable frag_list but keep the page frags, for
example sk_filter_trim_cap() called from tcp_filter() with a socket filter
attached. The result is an skb holding only page frags with unreadable=1.

Could tcp_try_coalesce() or tcp_add_backlog() then merge that skb into a
real devmem skb? That would mix page and net_iov frags in one skb, and a
later tcp_recvmsg_dmabuf() on that socket would fail.

The kernel-doc for skb_frags_readable() also no longer matches:

    /* Return true if frags in this skb are readable by the host. */

Should these users and comments get the same audit that
validate_xmit_unreadable_skb() got? Or could the reassembly side take a
different approach so the flag keeps its old meaning?

[Severity: High]
This isn't a bug introduced by this patch, but it is still reachable after
it. The IPv4 and IPv6 refragmentation slow paths never check
skb_frags_readable(), and they BUG when skb_copy_bits() fails:

net/ipv4/ip_output.c:ip_frag_next() {
    ...
	if (skb_copy_bits(skb, state->ptr, skb_transport_header(skb2), len))
		BUG();
    ...
}

net/ipv6/ip6_output.c:ip6_frag_next() {
    ...
	BUG_ON(skb_copy_bits(skb, state->ptr, skb_transport_header(frag),
			     len));
    ...
}

For an unreadable skb, skb_copy_bits() copies the linear part, then reaches
"if (!skb_frags_readable(skb)) goto fault;" and returns -EFAULT.

Take an unreadable skb from a devmem or io_uring zcrx RX queue that is
being forwarded. It has either been reassembled by conntrack, OVS/act_ct
or br_netfilter defrag, or it is an unfragmented datagram with DF clear
that exceeds the egress MTU. Can it reach the BUG through this path?

ip_forward()
  ip_output()
    __ip_finish_output()
      ip_fragment()
        ip_do_fragment()
          slow_path
            ip_frag_next()

For a reassembled skb, ip_do_fragment() skips the frag_list fast path
whenever the geometry check fails:

	if (first_len - hlen > mtu ||
	    ((first_len - hlen) & 7) ||
	    ip_is_fragment(iph) ||
	    skb_cloned(skb) ||
	    skb_headroom(skb) < ll_rs)
		goto slow_path;

That happens, for example, with a smaller egress MTU, or when the skb is
cloned because a packet tap is active. validate_xmit_unreadable_skb() runs
later, at dev_queue_xmit time, so it does not cover this path.

This patch fixes reassembled skbs for callers that check
skb_frags_readable(head), such as __pskb_pull_tail(). ip_frag_next() and
ip6_frag_next() never check the flag, and nothing later in the series
changes ip_output.c or ip6_output.c.

Should these refragmentation paths reject or drop unreadable skbs instead
of calling BUG()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796673102.git.tavip%40google.com
