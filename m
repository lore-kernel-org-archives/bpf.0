Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653235;
	b=Fnlko3TiB5fW8/zs9o6CblmzGS6em+yQlLM/5dTwtGFsdXAaFtl+gxaZVZGgsOzdbFRc
	 w/k0s1zCWffAW8D4S3yCpDkKwN0pUQDJmZft6rD23JoXX7xC65tC4BPPHYlJBVu1I+fNx
	 x9/zZw5h/pT3Zi+UmiygvPHSTwLNyeQdlJ/Uzf9WplYzc3uwNgZ7T9g2MLGC/jltIfVxw
	 t/PYeH+d2651ssTrkgi4HwkhF6d3s22g9CbD4Twu6L2m/rEb0fBzNZ58UyOVvpL6M9eIi
	 XHuvb33TTMYtNnlgZARUQdbJuEesnRzWjVcSAZyL+QmoeWWL3TrOC4Tz5Rtu8RXVH1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653235;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=SZSeRalmlWAkOhQtnZyGxmVfFXz1Lg4OHXGyuaE24oY=;
	b=tt7h8gDjxHZuuj1HeGoV7gXjmsovz3iliZNJa5M4RPLrnVAxFHKRGV5cueYJTGXeQmRH
	 Ay7/GFo7ZhMu33GZTvZsq2s3PxM7et7solMuufqJ8vFOey8TQvrWYL6wcge4nkHjgh6jT
	 7EJH/PvynEgDOLCu7J99q99CVltyCV4tw8DVwNvAvfsHP0OcIaK18kPSjBqsGTzmNE4Lu
	 iG9uOi/437HxeNnAKxy9IHnmwz4PgzWksmg5urtZDF6aXyU0K+WtVZFt0ABX/UsC/ijOH
	 fvruteO7gRzCi6qXn1mJvVVaTBLqb895zC/1oMCiA15M7L80xAgCvdsbg9Bi/MYCdrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSAbatuW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00E3606A31D;
	Mon,  7 Dec 2026 14:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSAbatuW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF80A1F0093B;
	Mon,  7 Dec 2026 14:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653234;
	bh=SZSeRalmlWAkOhQtnZyGxmVfFXz1Lg4OHXGyuaE24oY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=eSAbatuWch//YqIti2sWHSSd67NVBNT6L3UXlMr+RzeNqth86dnbR6z0Pm3lpxrLK
	 NbpTWstwSJridNHxGu6TNXVRhv3Ev/Bplt9tyijRLoa5NtILUlkWmfqh73IUomaH/u
	 JjJkxdUU96LbTThMOBiy0PUIWGSBhgP75XOUPu6foEwpl0pV9GjLfadpbfrmf1HHFP
	 aNPMFLHVu4FF/Y1BI9e9JZ6nUyiLSd0h1yyTcnXqfsdRlxkrg40oPGAuZ977mkA0Pc
	 aZ0JooMebNUU9kHlYT9TZbntiNUreRb+mIMNQxxmr3PogIlju0XyfsfU8GynT8i7Fa
	 aQ3si1I85IMxQ==
Content-Type: multipart/mixed; boundary="===============4956609476529714608=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <793dcf16ae45cd50439d18917481d4260e5e4806d83b053a0c68546f88a758bb@mail.kernel.org>
In-Reply-To: <20261206235046.15950-1-mason@kernel.org>
References: <20261206235046.15950-1-mason@kernel.org>
Subject: Re: [PATCH bpf] bpf: Restore transport_header from csum_start
From: bot+bpf-ci@kernel.org
To: mason@kernel.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,bpf@vger.kernel.org,netdev@vger.kernel.org
Cc: eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,sdf@fomichev.me,davem@davemloft.net,edumazet@kernel.org,kuba@kernel.org,pabeni@redhat.com,willemb@google.com,horms@kernel.org,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 14:20:31 +0000 (UTC)

--===============4956609476529714608==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Restore transport_header from csum_start

TL;DR: bpf_skb_adjust_room() fix only covers CHECKSUM_PARTIAL GSO skbs.
Non-partial ones (virtio-net GSO, LRO) may still get a wrong transport_header
and be dropped as bad GSO. If intended, the commit message should say so.

> diff --git a/net/core/filter.c b/net/core/filter.c
> --- a/net/core/filter.c
> +++ b/net/core/filter.c

[ ... ]

> @@ -4029,6 +4029,14 @@ BPF_CALL_4(bpf_skb_adjust_room, struct sk_buff *, skb, s32, len_diff,
>  	if (!ret && !(flags & BPF_F_ADJ_ROOM_NO_CSUM_RESET))
>  		__skb_reset_checksum_unnecessary(skb);
>  
> +	if (!ret && skb_is_gso(skb) && skb->ip_summed == CHECKSUM_PARTIAL &&
> +	    !skb->encapsulation) {
> +		int thoff = skb_checksum_start_offset(skb);
> +
> +		/* While the header is removed, csum_start is in front of off. */
> +		skb_set_transport_header(skb, max_t(int, thoff, off));
> +	}
> +
>  	bpf_compute_data_pointers(skb);
>  	return ret;
>  }

The commit message says "bpf_skb_adjust_room() corrupts a GSO skb's
transport_header if a program removes TCP header bytes and adds them back",
but the fix only applies when skb->ip_summed == CHECKSUM_PARTIAL.  Are GSO
skbs that are not CHECKSUM_PARTIAL still affected?

One source is __virtio_net_hdr_to_skb() (PACKET_VNET_HDR, tun/tap), which
accepts TCP GSO without VIRTIO_NET_HDR_F_NEEDS_CSUM, leaves ip_summed at
CHECKSUM_NONE and sets the transport header itself:

    } else if (gso_type) {
        /* gso packets without NEEDS_CSUM do not set transport_offset. ... */
        ...
        skb_set_transport_header(skb, keys.control.thoff);
    }

Another source is LRO skbs that arrive as CHECKSUM_UNNECESSARY.  With
BPF_F_ADJ_ROOM_NO_CSUM_RESET they stay CHECKSUM_UNNECESSARY, and otherwise
__skb_reset_checksum_unnecessary() turns them into CHECKSUM_NONE.

For such an skb the sequence from the commit message looks unchanged:

    bpf_skb_adjust_room(-8, NET)
      bpf_skb_net_hdr_pop()    /* transport_header = TCP header + 8 */
    bpf_skb_adjust_room(+8, NET)
      bpf_skb_net_hdr_push()   /* transport_header unchanged */
    new block skipped          /* ip_summed != CHECKSUM_PARTIAL */
    skb_do_redirect()
      qdisc_pkt_len_segs_init()

adjust_room sets SKB_GSO_DODGY, so qdisc_pkt_len_segs_init() would parse the
TCP header at the wrong offset.  th->doff is read from byte 20 of the real
TCP header, which is 0x01 for the usual NOP,NOP,TS option layout, giving
tlen = 0 < sizeof(struct tcphdr) and SKB_DROP_REASON_SKB_BAD_GSO.

There is no csum_start to recover the header from for these skbs, so the
scoping may be intentional.  If so, could the commit message say that
non-CHECKSUM_PARTIAL GSO skbs remain affected, or explain why they are not?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47836873091
--===============4956609476529714608==--
