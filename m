Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739151;
	b=d9Q8erEAZkSNfierkwGuvSnBdoeAC7unPDhxBxeZa8WiCcrniBvgHaxsEHchhFu7t5GD
	 8lpjXnMbxD58JRTuK2kKtFiFC6ChLgI18+NTWEvcJdoz70nSsQjnjohnEd9y3dWfO/oih
	 +tFUpcyCf/DfBENT/tTTnT31yzaV2zhv7yL4NJm10D2/KGE/T9n4/YLGcQ6SVbZbua4gA
	 2LunAnxaAtlCVZqIWaXip6/TjlYhb4duxC7lTHaST9gU3wcepkjRFK79/pP0Hr9w/3STT
	 cIeGr5kN4VZPfjStYU0gMBT5RObtov9pMRruRx6xluBISuRG7l8JMFYNsg0zIsSw+OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739151;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oRobFvcAiwurvLYz0l6rqO38AmwgnIzxdNMtbQbF+tk=;
	b=PxesyrzW7Mk73L0703HtqqYVGA92F8w6hJciUgMZKG6i42MMGXRmZxb+hlFXspWpWiFK
	 HJNWmdLW4xonFPAla4rE79dXy5CmsbRCdXY8uL41kYAE6UReiZPyDKb03JYlo6299I1pl
	 fQv6ggq+WVRWBvtAY0sQdXq8Y/6aZMB3+R83478tIMxve7UGVzqC4e7fL4GdfAuqcDNe7
	 rsNSlOUaLaHa4l8mrAHIpuw7SObzIMelMMSxamunj9ujKIFMryBiPhhQh2GZ1tWk/R+/w
	 o9gthOxTg9y6X/C7snbcHdr6OwaFFfBrt+TYMTTXmpxeNL0x7EX73uOt7aOb00Oj8gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6Gm50bP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D248D606A31F;
	Thu, 31 Dec 2026 17:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6Gm50bP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FF2F1F000C4;
	Thu, 31 Dec 2026 17:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739151;
	bh=oRobFvcAiwurvLYz0l6rqO38AmwgnIzxdNMtbQbF+tk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k6Gm50bPt1qi7Lug3nPuHc2KQsRKo5kaHq920E82QsAg0b6JD3mOymxQ9AWWTyhmc
	 fyBIcVxpSuMLdqaSHKg6/+1ewGHISI7zyhRo4bO2GkX7pA2AiiGMAH6RWJOWZTz9/E
	 v7JfY7n3GBpFRIcpypBuOBIdAnLmYHV4GckFwFMCz6sIFcAMUcFCUSdLZiXDEzVNrd
	 wLak3RdklOQ+8ewObQp00Z36tBKWspPXqS1tqpDJGkj1wf459fDj6I5Gk10z3zwbnS
	 IP2x/6yTrBF+C0fTTfHXRnKI6KV9hyR5O4pW9TzHrPA99RToG3NJXhUN8y+4ram442
	 4XaURcmlacxIQ==
Subject:
 Re: [PATCH net v2] net: gro: do not inflate truesize of socket-owned skbs
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Thu, 31 Dec 2026 17:45:50 +0000
Message-ID: <179873915018.2435140.7396886698341555945@kernel.org>
In-Reply-To: <20261229-gro-truesize-v2-1-b507997b07dc@jamessawyer.co.uk>
References: <20261229-gro-truesize-v2-1-b507997b07dc@jamessawyer.co.uk>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The fix is incomplete.
- [Low] The author knows that the skb_try_coalesce() 'delta < len'
  warning stays reachable after this patch, but says so only below the…
- [Low] The debug output quoted in the changelog (truesize=37760
  new_truesize=65792 skb_end_offset=65216) does not match the packet it…

--

net: gro: do not inflate truesize of socket-owned skbs

This commit makes skb_gro_receive() fall back to the frag_list merge path
when the truesize of an incoming skb does not cover both its head and its
payload. This can happen when GRO pulls headers into the head of a
socket-owned skb, because pskb_expand_head() does not update truesize in that
case. The change avoids a delta_truesize wrap and the resulting sk_wmem_alloc
underflow.

> net: gro: do not inflate truesize of socket-owned skbs

[ ... ]

> socket. An IPv6 packet carrying a few KB of extension headers, sent
> from an AF_PACKET socket with a 14 byte linear part over a veth with
> GRO enabled and a jumbo MTU, gets its extension headers pulled by
> ipv6_gro_pull_exthdrs() and hits this. A debug print in this branch
> showed, at MTU 65535:
> 
>         truesize=37760 new_truesize=65792 skb_end_offset=65216

[Severity: Low]
This isn't a bug in the code, but do these numbers match the packet described
just above them?

A skb_end_offset of 65216 is a 64K kmalloc head minus skb_shared_info. For
__pskb_pull_tail() and pskb_expand_head() to pick that bucket, more than about
32 KB has to sit between skb->head and the end of the pulled headers, which is
well beyond a few KB of extension headers.

A single extension header chain also can't get there on this tree, since
net/ipv6/ip6_offload.c:ipv6_gro_pull_exthdrs() stops after 12 headers of at
most 2048 bytes each, or 24576 bytes in total:

	if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
		break;

Were these values taken on a kernel without that limit, or with nested
encapsulation? Could the changelog name the kernel and packet layout used, or
quote values from the current tree?

[ ... ]

> 7.0.0-48-generic kernel as root. With this patch the reproducer gives no
> refcount warning and no KASAN report, TCP trains of such packets no
> longer trigger the skb_try_coalesce() warning, and a GRO fuzzer still
> sees aggregation with all stream data verified. A reproducer is available
> to the maintainers on request.

[Severity: Low]
This isn't a bug in the code, but should the commit message also record that
the skb_try_coalesce() warning can still be reached after this patch?

The note below the --- line says that a single packet whose headers GRO pulls
while a socket still owns it keeps a truesize that is too small, and that TCP
then still triggers the delta < len warning, with or without this patch.

That text is dropped when the patch is applied. What stays in git history
mentions the warning only as resolved, and doesn't say that the underlying
behaviour in net/core/skbuff.c:pskb_expand_head() is unchanged:

	if (!skb->sk || skb->destructor == sock_edemux)
		skb->truesize += size - osize;

Could the remaining limitation and its cause be moved into the commit message
body, so that stable backporters can see it?

> diff --git a/net/core/gro.c b/net/core/gro.c
> index c093fe388dfe8..a529d2dbec940 100644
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
> +		 * skb, so what is left for the frags can be less than their size,
> +		 * or even negative. Keep the skb and its whole charge then.
> +		 */
> +		if (unlikely(skb->truesize < new_truesize + len))
> +			goto merge;
> +

[Severity: High]
Can the aggregate still end up undercharged when the held packet p, rather
than the incoming skb, is the one whose head was enlarged by the GRO header
pull?

This check in net/core/gro.c:skb_gro_receive() only looks at the charge of the
incoming skb. If p already has a truesize that is too small, a correctly
charged follow-up skb passes the check and its frags are spliced into p. Then
truesize and len grow together:

	p->truesize += delta_truesize;
	p->len += len;

so the existing deficit in p can carry over to the aggregate.

A mixed train from one AF_PACKET socket over veth looks like it can do this,
because net/packet/af_packet.c:packet_snd() takes the linear size from each
send:

	linear = __virtio16_to_cpu(vio_le(), vnet_hdr.hdr_len);
	linear = max(linear, min_t(int, len, hard_header_len));

first segment, 14 byte linear part:
  ipv6_gro_pull_exthdrs()
    __pskb_pull_tail()
      pskb_expand_head()
        head grows, truesize is not updated
  dev_gro_receive() holds it as p

second segment, hdr_len covering exactly all headers:
  skb_gro_receive()
    skb->truesize covers head and payload, so no goto merge
    frags are moved into p

For example, with 4K pages, four 2048 byte extension headers and a 20 byte TCP
header, the head of p lands in the 16K bucket and SKB_TRUESIZE(head) is 16640.
The charge for p is then short by at least about 3.3 KB. If the second payload
is a multiple of the page size, that deficit is unchanged after the merge.

The resulting aggregate has no frag_list, so the early return for frag_list
skbs in net/core/skbuff.c:skb_try_coalesce() doesn't apply. Once TCP has
pulled its header, would tcp_try_coalesce() reach this warning?

	delta = from->truesize - SKB_TRUESIZE(skb_end_offset(from));
	...
	if (WARN_ON_ONCE(delta < 0 || delta < len))
		return false;

The commit message describes this symptom as part of what is being addressed,
and the note below the --- line says that only packets GRO does not merge
remain affected. It looks like merged packets can be affected too, and that an
unprivileged user could trigger this from a user namespace. This comes from
reading the code and was not reproduced at runtime.

Would it work to charge the head growth to the socket where GRO pulls the
headers, as net/core/skbuff.c:skb_expand_head() already does for wmem-owned
skbs?

	if (sk && is_skb_wmem(skb)) {
		delta = skb_end_offset(skb) - osize;
		refcount_add(delta, &sk->sk_wmem_alloc);
		skb->truesize += delta;
	}

That would cover p, the incoming skb and the single packet case, and the check
added here might then no longer be needed.

>  		offset -= headlen;
>  		pinfo->nr_frags = nr_frags;
>  		skbinfo->nr_frags = 0;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-gro-truesize-v2-1-b507997b07dc%40jamessawyer.co.uk
