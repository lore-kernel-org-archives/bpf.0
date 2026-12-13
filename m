Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132025;
	b=ahh2VDRmcZqRcaAnG8qqkIsycYmHRz33S5fUeqsmW4mVzjhRiBBF+0Lc+Cvl/h/K6Hhd
	 gOsyGBRU/K8KG0I2gUkKhZBcmpVUTF9fMLpEYoffQWdlz8V7opJPs5g0IsWZoC4t1/66k
	 mUOxcFLUPns6z/ASQ6w+AVi1leCUXB97zeWQe7U0iZVUg8eB8PAEZrkgux0nhjtNl3ECB
	 4r9lwhREaCkl0LC3pbeiSlr/KV37ChG3sjC2mvhEcrC6qRQA5vfMZ/4ONNIcARC0Nl8k3
	 pXzc8dTWaoKiB2/JvOlMZBT++HwCkbVc6sZXq1vs6nQsxvs7dl+3K3GHsuoXQOtlapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132025;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=amuMCRG2r5KjYGnXPujcSjgYARBmp/Jdh6mEo6H9a9Q=;
	b=0auffZOzGI7yGeHbTDAxdUIUcCdf045S0LZe2RYwKDlZlsxx6PYvBoNte57WAEtqb1cv
	 B83MpF1JWDr/mtR9F6zVpB2UnQTBr6+H4v00c4h0JHEenv4sZKT0WJV6m9wF+UkKE/t3L
	 2XRILdDBXZP2krslQ+jWWc6tFGGisdgscN6/+p4V+bCdPQ5NWWMH0VZ/p0tooPch40IKD
	 S2MXv0TA+Or4xEE2ETAQzFURUEu7ypbJMzByZ4Wn1vZqGTyUrXciTUnlH1jJ8do42NBZx
	 PnRJBMbEYeG+2SGrRJf60dPe15m9RLp82TFGTQD4/qh0h6qrbo5e7/1ByIETriaY9/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBFYkp2A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D315C606A31D;
	Sun, 13 Dec 2026 03:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBFYkp2A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FA191F01567;
	Sun, 13 Dec 2026 03:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797132025;
	bh=amuMCRG2r5KjYGnXPujcSjgYARBmp/Jdh6mEo6H9a9Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BBFYkp2A6frJAYpFc7zkZuZmtTGqbDEDcgTf3xD81TvKHU2zWPfhHXBtl437EfuT2
	 0cggFd9GzPFcLyAuUR+Daz22YZqUdm81v1mL6KwWndcHeG6SsGxx2iUVv3PnX34jl+
	 N48nZFII2YpXtcmdtpJ48Apcba6+Eyii0ywNmXPmG8g3xD14OydtCXB4TM8TyH5PUh
	 G8LiAJdozp5s4Wia1NOkkSySusk4RUwpgvYiaU+Jq2awhsiaETKkMreSMYERdLuGkw
	 A+CfI5rcYoqZRKSOqwmgs7x9MK6pCibxy29UujubGkA76HAuknCxoqo5J/BY4sttFa
	 8hYRnLGqRwmSw==
Subject: Re: [PATCH net v4 4/9] inet: frag: reject fragments with mismatched
 readability
From: netdev-bot+sashiko@kernel.org
To: tavip@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, narcisav.kernel@gmail.com, sdf@fomichev.me,
 kaiyuanz@google.com, dsahern@kernel.org, idosch@nvidia.com,
 john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 sd@queasysnail.net, ilias.apalodimas@linaro.org, hawk@kernel.org,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, bpf@vger.kernel.org
Date: Sun, 13 Dec 2026 03:20:23 +0000
Message-ID: <179713202362.3136.5850079906231045332@kernel.org>
In-Reply-To: <526b63a1e35cf690cd8219c928a135d89d18c902.1797037761.git.tavip@google.com>
References: <526b63a1e35cf690cd8219c928a135d89d18c902.1797037761.git.tavip@google.com>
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

- [Medium] inet: inet_frag_queue_insert() drops mixed-readability zcrx
  TCP fragments

--

> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c
> @@ -444,9 +444,15 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
>  {
>  	struct sk_buff *last = q->fragments_tail;
>  
> -	/* The reassembled skb keeps the first fragment's secpath. */
> -	if (last && !secpath_equal(last, skb))
> -		return IPFRAG_MIXED_SECPATH;
> +	/* The reassembled skb keeps the first fragment's secpath and
> +	 * readability state.
> +	 */
> +	if (last) {
> +		if (!secpath_equal(last, skb))
> +			return IPFRAG_MIXED_SECPATH;
> +		if (skb_frags_readable(last) != skb_frags_readable(skb))
> +			return IPFRAG_MIXED_READABILITY;
> +	}
>  
>  	if (skb->truesize > INET_FRAG_MAX_TRUESIZE - q->truesize)
>  		return IPFRAG_TOOBIG;

[Severity: Medium]
Does this regress io_uring zcrx for fragmented TCP? The check
rejects both directions of the mismatch, but the changelog only
describes one of them as the crash: a readable head with an
unreadable frag_list member.

The reverse case is common with zcrx. In the usual zcrx setup an
ntuple rule on the TCP dst port steers fragment 0, which carries the
TCP header, to the zcrx queue. It arrives with unreadable set. The
non-initial fragments have no L4 header, so they miss the filter and
land on a readable RSS queue.

The drivers can produce the same split on their own. fbnic clamps
hds_thresh to FBNIC_HDR_BYTES_MIN, and mlx5 SHAMPO behaves similarly.
Both can place a small trailing fragment entirely in the readable
header buffer while the large first fragment gets net_iov frags.

Before this patch those queues reassembled with head->unreadable set.
That meant:

- callers gating on skb_frags_readable(head) took the conservative
  path;
- CHECKSUM_COMPLETE was validated from the csum summed in
  inet_frag_reasm_finish();
- io_zcrx_recv_skb() walked the frag_list and copied the readable
  members through io_zcrx_copy_chunk() and io_zcrx_copy_frag().

With this patch inet_frag_queue_insert() returns
IPFRAG_MIXED_READABILITY. ip_frag_queue(), ip6_frag_queue() and
nf_ct_frag6_queue() then kill the queue. Retransmissions are
fragmented and steered the same way, so every retry is dropped too
and the connection stalls.

The changelog does not mention this behaviour change. Would it be
enough to reject only the readable-head plus unreadable-tail case?
Alternatively, could inet_frag_reasm_finish() mark the head with
head->unreadable |= fp->unreadable, alongside the clone fix in
inet_frag_reasm_prepare()? Or is there a reason that marking the head
unreadable is not safe here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797037761.git.tavip%40google.com
