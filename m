Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621941;
	b=Fe6pECie8Y5b2iBPXRwHIoSYKgJn7UXWTwNAGO75uP5ok9I7sUZPvhrtScgKaXCKPxIg
	 MIJpLpSe2UMmA54He/Haocg3eg4CXaEQjxeVHh6QEuyRJxb5p//ZUZmVHSq/FoMk68CRO
	 RF8hCGq8aKSRvxjKdhAomGaXtvvL94P6eMlF9DFuG8kdbDM0qMsYZYXX695rLOBdfHT0j
	 ByTG1JrpgbKlcu+LDE8Toh9MdKKrdU3p2dHys5TDi0xysgiqbgPBufcpM5KZ8W6G0W1wb
	 lAkscIpqcLLpp2uYGs5aQU40rgCq4MhKqJvwdPaJGV+NYQTBmF25o0FJ7jwTvoMQfwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621941;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=+Gr0j6S1Sha+2XDqMR77p69D4TrwkiKDyA/LINMSgMo=;
	b=zxe4qGzsk8a0tg+5ciA49fzIk3zzF1zJdgnmpKjrpc5CSoX5SBo0biP3nHUhP29fIuqw
	 G3/U4jMUW1BWuTfIGXyCSj1MaxyD8kBgrnOdl8I1nVB9ZtYbFSDwuRWJrzYyoS7UABT8C
	 diumM2mXXEsZ72I8A8Ux96pZZZkikk6UW4wYAvgEKLUVnv2OAxzFWrUmqvQhnNyoTlQaT
	 +kZO48frf645Wer0UKXU/2d2LWQkAYVYgry3VyQ8xwk2oYhmSNq1+OsnLqRAW0/WWFFsy
	 uIoxXq8K1MHX0BtHSp/w3nh5TbgFuJCh0q6wuhV+AJlpk5FRHNWWRLIcxGfVlzwp1mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Djbmh3oH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CBA608575A;
	Fri, 18 Dec 2026 19:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Djbmh3oH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54731F000DA;
	Fri, 18 Dec 2026 19:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621941;
	bh=+Gr0j6S1Sha+2XDqMR77p69D4TrwkiKDyA/LINMSgMo=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Djbmh3oHU0IfPDj8nEyPWk1N/xVNz297s40qvqzjqVbDgQUzMUNzDDEhRsj8NhIwI
	 VPZ8flQnW0/21mdPyWu1oJJRBoVqwaggRqFbU8PZlxMK5tXe58RVY0+cXdRVRXEsNq
	 uGQJrTHGs1GeZq+EpIx3Kf+FyIrlXdSXoULN5xapUfqCPw4ZyIIRAYXz2dBO24BAzb
	 WxWM7X5rRY5H8VnNlE9ECQPc0lN/xDHIqR+tU2OJe8JOtdZ38CY2v5RFhSYYm+xj7d
	 dv2DaSRVI9yJu4h1oKM3udn1/DTrSbNdviz5xbIXS9/sCbMcyeYCW7xLGZUNAaK1rO
	 orNZpxaHzpZTw==
Content-Type: multipart/mixed; boundary="===============7868336666976745024=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <97c179d18686bbd5c4ab307d935bf7808e3ccb804d09d6c1c42abfb136890b6d@mail.kernel.org>
In-Reply-To: <20261218184532.1340667-3-julius@bairaktaris.de>
References: <20261218184532.1340667-3-julius@bairaktaris.de>
Subject: Re: [PATCH bpf-next 2/3] bpf: lwt: keep the inner transport header of an encapsulated packet
From: bot+bpf-ci@kernel.org
To: julius@bairaktaris.de,bpf@vger.kernel.org
Cc: davem@davemloft.net,edumazet@kernel.org,kuba@kernel.org,pabeni@redhat.com,horms@kernel.org,willemb@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org,posk@google.com,dsahern@gmail.com,netdev@vger.kernel.org,linux-kselftest@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 19:25:38 +0000 (UTC)

--===============7868336666976745024==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: lwt: keep the inner transport header of an encapsulated packet

TL;DR: Keeping inner_transport_header in bpf_lwt_push_ip_encap() may drop
forwarded IPIP/SIT/GRE fraglist-GRO TCP packets (BAD_GSO in qdisc), since that
header is never set for them and stays 0.

> diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
> --- a/net/core/lwt_bpf.c
> +++ b/net/core/lwt_bpf.c
> @@ -685,11 +685,18 @@ int bpf_lwt_push_ip_encap(struct sk_buff *skb, void *hdr, u32 len, bool ingress)
>  	if (unlikely(err))
>  		return err;
>  
> -	/* push the encap headers and fix pointers */
> -	skb_reset_inner_headers(skb);
> +	/* push the encap headers and fix pointers; a packet that is
> +	 * encapsulated already keeps the transport header of its innermost
> +	 * packet as inner transport header
> +	 */
> +	if (skb->encapsulation) {
> +		skb_set_inner_network_header(skb, skb_network_offset(skb));
> +	} else {
> +		skb_reset_inner_headers(skb);
> +		skb->encapsulation = 1;
> +	}

Is it safe to assume that an encapsulated GSO packet always has
inner_transport_header on its innermost TCP header?

For fraglist GRO packets this does not hold.  ipip_gro_complete(),
sit_gro_complete() and gre_gro_complete() set skb->encapsulation = 1, but
tcp4_gro_complete() and tcp6_gro_complete() return before
tcp_gro_complete() when is_flist is set:

    if (unlikely(NAPI_GRO_CB(skb)->is_flist)) {
            skb_shinfo(skb)->gso_type |= SKB_GSO_FRAGLIST | SKB_GSO_TCPV4;
            ...
            return 0;
    }

and tcp_gro_complete() is the only place on this path that does:

    if (skb->encapsulation)
            skb->inner_transport_header = skb->transport_header;

So inner_transport_header stays 0 for these packets.  With a forwarded
IPIP or SIT TCP packet received on a device with rx-gro-list, an lwt
program calling bpf_lwt_push_encap(BPF_LWT_ENCAP_IP) is accepted by
handle_gso_encap() because gso_type has SKB_GSO_TCPV4.  After this patch
inner_transport_header stays 0 (plus whatever nhead skb_cow_head() adds),
which is in front of skb->data.

Then in __dev_queue_xmit():

    qdisc_pkt_len_segs_init()
        hdr_len = skb_inner_transport_offset(skb);   /* negative */
        if ((int)hdr_len < 0 || ...)
                return SKB_DROP_REASON_SKB_BAD_GSO;

Can every such packet now be dropped?  Before this patch, the reset put
the field on the middle IP header, and packets whose middle source address
was at or above 80.0.0.0 (for example 172.16.0.0/12 or 192.168.0.0/16)
passed qdisc_pkt_len_segs_init() and were segmented.  The same applies to
GRE over IP fraglist GRO packets.

The commit message says "A forwarded IPIP or SIT packet that is GSO
already has its inner transport header on its innermost TCP header", and
the new comment says the same.  Does that hold for these packets?

Would it be better to keep the field only when it is set and lies after
the network header, and reset it otherwise?  bpf_skb_net_hdr_pop() in
net/core/filter.c uses an (s16) offset check that would also catch a
wrapped offset, for example:

    (s16)skb_inner_transport_offset(skb) > skb_network_offset(skb)

Alternatively, the inner transport header could be set on the fraglist GRO
path.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50365768449
--===============7868336666976745024==--
