Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944185;
	b=GSjekCBuOPGZtHVcFk8bd8H9hLRaoFUITAaadLnoCP5Jjw9MrVOWrm1Q53Su3F78m6eb
	 bQ2UVPj7Yk6WbZia23F+dE7bLAdP6xAkOPx9SuIc+lKgWqXrDI/EABtjX2PunUsy7QZ8a
	 2rBa8yi+Jsn7JbbzY8X8XFnqBcUQm0LlOdoFmRTb/NPzx8xCvSIZTrhRTIIhDTkxH+axW
	 r7vq5vwZDk8J+QocNiRHw1oebCc6lrWy4/9x72EMwUZ475zpF3L1vzfUK5kQ7aOxnBAkE
	 fjIY7jr3INpdIpfQ0pdz5QroMWIvVEW2PIbHVSIf7lwbyTlnCDx62fMsxL9edD7hv5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944185;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3W8GXIySvo0xMTqTj/ssEFaanVBzzRJ1WMz8+/iZekU=;
	b=A3x+aqm4+zDApFExDvChhZ7YlIz7IrBwu/JZR4qRYmRWkczWiN7Xgut3R2cgaAcZmCIK
	 1mJyHxvmAWqfx7AEi/iQTMFhlp5tr/vYQd4mzGqhMF+0NsI354ch5bmOl0+8sSOt3ZSsE
	 B6bGE2nlR5cvbnUNk9+vjmo0yk4fePKxlXg37oPywtFJy1hUFDQ05L7FcfI6InLW5NL5V
	 u3yr2NBOBBBlLDwC5bfSFOYgPzW7PuQlw7KGcGgqZQWQYEN2TOI5k9vjuzaQs979136fE
	 Pgmk3cNzIhI3QdnC8p4xEu+Nia/kyzUemWspIM4SAwHOttdHuB+QiBqmiri8EXsUCHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CHNeL/hE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F47A606A325;
	Thu, 10 Dec 2026 23:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHNeL/hE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643471F0092B;
	Thu, 10 Dec 2026 23:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944184;
	bh=3W8GXIySvo0xMTqTj/ssEFaanVBzzRJ1WMz8+/iZekU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CHNeL/hE73WN3gfzFt7wdSCqlou5ZwxznwUahdVD49O7veBnRL2xQgHoPM3+dteGg
	 X++05wU7u6DFtOyT8fMEjT1At9e2/bkIEaF2L5AZOjEN7M3UCcuLzJFfLTcCBljwA7
	 GRjquP4OXPZoQOciWvZE37rc6RDuUW7hBZVpAWjRwY5q6l18k9vrRgmn/dDf6LjTeZ
	 YfuoWoFXutdA/7I4wQ/81ZjUrQ6PqlGcNa07wzZESuXgtBYl+xloHHJkeu0s0Bcden
	 3s3qNh+t8+CUOgecnn6PfhmHmH2zmq7HR/mfYr7cwjAnpk4wjORTjFGP4FCBHcV+As
	 B8k/G43BYeILA==
Subject:
 Re: [PATCH net v2 5/8] net: skbuff, skmsg, strparser: reject unreadable frags
From: netdev-bot+sashiko@kernel.org
To: tavip@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, sdf@fomichev.me, kaiyuanz@google.com,
 dsahern@kernel.org, idosch@nvidia.com, john.fastabend@gmail.com,
 jakub@cloudflare.com, jiayuan.chen@linux.dev, sd@queasysnail.net,
 ilias.apalodimas@linaro.org, hawk@kernel.org, herbert@gondor.apana.org.au,
 ecree.xilinx@gmail.com, bpf@vger.kernel.org
Date: Thu, 10 Dec 2026 23:09:42 +0000
Message-ID: <179694418293.3148.438133568979305428@kernel.org>
In-Reply-To: <3f5c2ab345245e8036dbd071a25c675b940356ca.1796673102.git.tavip@google.com>
References: <3f5c2ab345245e8036dbd071a25c675b940356ca.1796673102.git.tavip@google.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message describes the pre-patch sockmap impact as
  "BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter()" and…
- [Low] The patch adds two comments describing a return-code contract
  that __skb_to_sgvec() does not fully follow.

--

net: skbuff, skmsg, strparser: reject unreadable frags

This patch makes __skb_to_sgvec() and __skb_send_sock() return -EFAULT
when the requested range touches unreadable net_iov frags. It also makes
sk_psock_skb_ingress_enqueue() propagate hard errors instead of
linearizing. strp_recv() now aborts on pskb_pull() failures for
unreadable skbs and propagates the unreadable flag across frag_list
appends.

> - kTLS TLS_RX calls skb_to_sgvec() via tls_decrypt_sg().
> - BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter() via
>   __skb_send_sock().
> - BPF_SK_SKB_STREAM_PARSER hits skb_to_sgvec() and livelocks in
>   sk_psock_backlog(), which retries skb_linearize() on any negative
>   return.

[Severity: Low]
Does this list leave out the more direct ingress crash?

An unreadable net_iov skb can take the sockmap ingress path (__SK_PASS,
or a redirect with BPF_F_INGRESS). If its frags fit within
MAX_MSG_FRAGS, the old __skb_to_sgvec() did not fail. It stored a NULL
page and returned a positive count:

    sg_set_page(&sg[elt], skb_frag_page(frag), copy,
                skb_frag_off(frag) + offset - start);

because skb_frag_page() returns NULL for net_iov frags.

The resulting path looks like this:

tcp_read_skb()
  sk_psock_verdict_apply(__SK_PASS)
    sk_psock_skb_ingress_self()
      sk_psock_skb_ingress_enqueue()
        skb_to_sgvec()         <- NULL page stored in msg->sg
        sk_psock_queue_msg()

recvmsg()
  __sk_msg_recvmsg()
    page = sg_page(sge);
    copy = copy_page_to_iter(page, sge->offset, copy, iter);  <- NULL

The stream parser livelock only happens when skb_to_sgvec() returns
-EMSGSIZE. A message that fits takes this NULL page path instead.

The code change fixes this case, since __skb_to_sgvec() now returns
-EFAULT. Could the commit message also say that the ingress recvmsg()
path can oops, and not only the egress redirect? That would help stable
backporters and security triage for this Fixes: tagged change.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..0399b93509d3c 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c

[ ... ]

> @@ -5399,6 +5437,9 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
>  		end = start + skb_frag_size(&skb_shinfo(skb)->frags[i]);
>  		if ((copy = end - offset) > 0) {
>  			skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
> +
> +			if (unlikely(!skb_frags_readable(skb)))
> +				return -EFAULT;
>  			if (unlikely(elt && sg_is_last(&sg[elt - 1])))
>  				return -EMSGSIZE;
>  
> @@ -5453,8 +5494,8 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
>   *
>   *	Fill the specified scatter-gather list with mappings/pointers into a
>   *	region of the buffer space attached to a socket buffer. Returns either
> - *	the number of scatterlist items used, or -EMSGSIZE if the contents
> - *	could not fit.
> + *	the number of scatterlist items used, -EMSGSIZE if the contents
> + *	could not fit, or -EFAULT if the range touches unreadable fragments.
>   */

[Severity: Low]
Does __skb_to_sgvec() fully follow the contract documented here?

The new readability check is only in the frags[] loop. In the
skb_walk_frags() loop, the sg_is_last() test still runs before the
recursive call, and only that call would see frag_iter->unreadable:

    skb_walk_frags(skb, frag_iter) {
        ...
        if ((copy = end - offset) > 0) {
            if (unlikely(elt && sg_is_last(&sg[elt - 1])))
                return -EMSGSIZE;
            ...
            ret = __skb_to_sgvec(frag_iter, sg+elt, offset - start,
                                 copy, recursion_level + 1);

So if the sg table is already full when an unreadable frag_list member
comes up, the caller gets -EMSGSIZE, not -EFAULT.

The recursion_level >= 24 path also returns -EMSGSIZE whatever the
readability. The new list also leaves out -EINVAL, which the trailing
"if (unlikely(len))" path still returns.

The new comment in sk_psock_skb_ingress_enqueue() repeats this
contract, and that function branches on the error code. On -EMSGSIZE,
the only thing that keeps it from calling skb_linearize() is the check
on the head skb:

    if (!skb_frags_readable(skb))
        return -EFAULT;

This depends on head->unreadable covering every unreadable frag_list
member. If that ever fails, skb_linearize()->__pskb_pull_tail() would
reach BUG_ON(skb_copy_bits(...)) on the unreadable frag_list member.

GRO, IP defrag and strp_recv() (with this patch) appear to keep that
invariant, so this looks like a documentation and robustness gap rather
than a runtime bug today.

Would it make sense to check frag_iter readability before the
sg_is_last() test in the frag_list loop? The other option is to soften
both comments so they match the implementation.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796673102.git.tavip%40google.com
