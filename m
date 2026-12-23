Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051794;
	b=hEwPoj5sTkiGh3Bv0l/006YV4/zGurR3I9qIlmjthLyNkxQS+FwE7prh2wa4BuT5/UdQ
	 O65IXked0yB/+Gh8qPGX0MsIBS4NK4PGkGeYzLjEBY8USqx2PBIsQWqfmzWWpBkP5+Iwz
	 AMwXWJ9Lt3j6NcMANd7hvBLYlsMsuZ1RseA2aPS4DnhVDbaYaY/jykrBo4ynlBkTMejbD
	 QXKLr2Kr7GbM/e2k/oMvD39a2G7ukfoITsUzgMIdMH9tfbuO5jHT7TbL5AjKfFWDeU4S+
	 TZw/kN397ku2raJ8kfkMvDbyCRzyZluiyaSyj6iEcTs9QkhPv5Rug1iXvp6UPquY2Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051794;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Q4zZiHJSj5YzOAsBWjP3tBRFYHXnTRcHtGNJsLobYYI=;
	b=c4hBkor/6tn59fg9lzDtHGxzd1Ih1mAYuciDer7cGp07/QNbDQso14lbMkQMolh0zNX0
	 /PxKPQwmah1JKGXTQ2m2jc0bnzZAazRdfdtSWIMQPqJHRygtT1oVXkE+YLib3HRCtt6Ve
	 4f9zDhR61Vk6uzDSpTHDk2od9Jv3+hyyhywt8/ODDrpLA7sUEZGoVQUx7nrtiA0PJdhR7
	 yLBO1dJmgU2R8WWn4xqFtAcTg16tuAeswzKv8X7oNZjnA0b9vqTaFgYNbBGRXQ94pdwHY
	 gncK+iKpvr2F1ON24DbgQNuo+fi4q8XRbBNT04DSlIFHVjnnQWpUOqNSGvtTsLJDTOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxsWmW1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45648606A31A;
	Wed, 23 Dec 2026 18:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxsWmW1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 109BB1F000DB;
	Wed, 23 Dec 2026 18:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798051793;
	bh=Q4zZiHJSj5YzOAsBWjP3tBRFYHXnTRcHtGNJsLobYYI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SxsWmW1hGWFPKeg7eEeNxsoxHKvSoPIu9Btn1b9kfNcdovsQ/7PK8FghY018NcBQb
	 VwZNRhUNUzD/qGIrLLSqZVBpjYV41ul2s5qUSyJsIQdKy2Qx2vHVecM8r3RpZjqWpb
	 OpPW/uHGruKbGWIraMmOzUOjSnEXuL4rdp7FZWPB78HoXwBfQyg0+0yVDcxLbreghk
	 fxQLhB1lFfWtM1OrYNUTC+FgH/80BAqFkAZhy1Ohlt6bJ39GRc4k1b+QljUp7jlmkC
	 yKeMNfr41Mo8YAZ3cnv2w92hyd5OSi5fsRw9PsLh1zhWNa+dZ5W270iTRcojN+Pcup
	 bU1tQurMym69g==
Subject:
 Re: [PATCH net] net: gro: do not inflate truesize of socket-owned skbs
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Wed, 23 Dec 2026 18:49:52 +0000
Message-ID: <179805179263.179043.13742712197042838189@kernel.org>
In-Reply-To: <20261222-gro-truesize-v1-1-614dfc9f072e@jamessawyer.co.uk>
References: <20261222-gro-truesize-v1-1-614dfc9f072e@jamessawyer.co.uk>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: gro: skb_gro_receive() guard still allows delta_truesize
  < len

--

> diff --git a/net/core/gro.c b/net/core/gro.c
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -135,6 +135,16 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
>  		if (nr_frags > MAX_SKB_FRAGS)
>  			goto merge;
>  
> +		/* all fragments truesize : remove (head size + sk_buff) */
> +		new_truesize = SKB_TRUESIZE(skb_end_offset(skb));
> +
> +		/* pskb_expand_head() does not grow the truesize of a socket-owned
> +		 * skb, so its head can be larger than what was charged for it.
> +		 * Stealing the frags would then uncharge more than was charged.
> +		 */
> +		if (unlikely(new_truesize > skb->truesize))
> +			goto merge;
> +
>  		offset -= headlen;
>  		pinfo->nr_frags = nr_frags;
>  		skbinfo->nr_frags = 0;

[Severity: Medium]
Is this check strict enough? It stops delta_truesize from wrapping, but
it still lets through the case where the expanded head only just fits
in skb->truesize, so that delta_truesize ends up smaller than len.

For example, take a sock_wfree() owned skb from AF_PACKET with a 14 byte
linear part and 32768 bytes of frags, so skb->truesize is 33536. If it
carries about 16 KB of IPv6 extension headers, ipv6_gro_pull_exthdrs()
makes pskb_expand_head() allocate a 32768 byte head without touching
skb->truesize. new_truesize is then 33024, the check does not fire, and
skb_gro_receive() moves about 16 KB of payload frags to the aggregate
while adding only 512 bytes to p->truesize. With a slightly different
linear/frag split the delta can be 0.

sk_wmem_alloc stays balanced in that case, but the aggregate's truesize
does not stay accurate as the commit message says. After a few segments
p->truesize can be smaller than p->len, so the receiving socket is
undercharged and sk_rcvbuf no longer bounds the memory really pinned.

If such an aggregate reaches a local TCP socket, tcp_try_coalesce() can
also pass it to skb_try_coalesce() as from, which does:

	if (WARN_ON_ONCE(delta < 0 || delta < len))
		return false;

That looks reachable from the same unprivileged userns + veth +
AF_PACKET setup described in the commit message, and it is fatal with
panic_on_warn=1.

Would it make sense to also take the merge path when
skb->truesize - new_truesize is less than len, in line with what
skb_try_coalesce() expects?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-gro-truesize-v1-1-614dfc9f072e%40jamessawyer.co.uk
