Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929138;
	b=N18slQz8Pirde1V8m3/pOqSJvXl1TjrQ++jOLARjIgrdUQbsAjcRoEYJfnjhxYm1qIYu
	 WDdUoYDCXtNAsZ8JSLX/hEZMphWzTE2dfxpzPhfZSZlcZ/gxlLgCF7MXJ/OeD6Z3yYPVZ
	 lKudZQHLFE+cEkc2Tg51VIvDAvV65uOKAdgQHWFC1Qhen1rTghh0Fu9oANbQ9H4eKss5W
	 Zx1xS/nEkMXyQNITQ/BJpODwpmynanSgiDxaJjHwZuuFr3mwXNFLoL7zmUWv2B17jt+TR
	 VfDNi6gLAknUTaS30Ur23DDqlJahixSVmkItezahMicEJ7RdIM8eG9Xe/UXTJPDI72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929138;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Hp2VjfZ3KPPzqPldknyW4ScXv39SjTZgkVMkTsvBfDg=;
	b=39+PTlnm5Y/DIzr85H1NcvQsjDCj4PMKkzCW8GDAj4Blw5Ig0pYLmRcm2yqE1C5zLajO
	 ZlVtRE/0uthgvRIET91F10GSXN866UZ4cPPYVwWcm5vUj/3VgK2z0mn+QT5rNGOAaKx9L
	 ae7akVN2ztjKxaOD5qn9Wy89nWIjOt1tBObhxypJpzhb0f/OvUdxUyKF2xrsaihhdWc8u
	 KFJFPIub7KC8r8VQHd7EewVFpt0T82TnVioKE03fIFaXTypf99JI/0Cru2BoZl/rLZlo/
	 a/HO6xO1n5wJTNommz4/hyFYj881yZ6rf9CxImZ2zK5x4VcCq4c6Z8LkGvym9HadEiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDdCjO2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8776606A32F;
	Thu, 10 Dec 2026 18:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDdCjO2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 788A41F0092B;
	Thu, 10 Dec 2026 18:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929138;
	bh=Hp2VjfZ3KPPzqPldknyW4ScXv39SjTZgkVMkTsvBfDg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aDdCjO2SjuvCyq4kaBbg9aZ4pB2lL3Fc/BR75Tr+s8NCKrqTUvB/tL94LvdcnWfBT
	 P1NaIY4yAmGJfIpVIvuCtYPcgkAWe5wKSReBgCMsvzobDkK2/l9p1miGH5XJ7Ssl7i
	 tGNHtLxcq6l4e90w5CgCZOBaF6uUysjac/sTRutTfgzoapUPMqLSxjRrX5qqjTUGLa
	 lKPZTj0/1t1upUIgdj6pLZs9rhWAAwKlQaPIpfPkxxIwY9ZxvxZP3Q25ph5X86wPzV
	 fA6CZvhG8HnA8BiX/2WqPAXsLvyOCdMFD/F0tzvst9bA/CpxONhbDiV1RBTlcAC8bk
	 J9j5Szx5OcDUQ==
Subject: Re: [PATCH net-next v2 01/10] bpf: Add a conditional skb_release
 tracepoint for per-packet metadata
From: netdev-bot+sashiko@kernel.org
To: jakub@cloudflare.com
Cc: netdev@vger.kernel.org, ast@kernel.org, kuba@kernel.org, kuniyu@google.com,
 pabeni@redhat.com, sdf@fomichev.me, bpf@vger.kernel.org,
 kernel-team@cloudflare.com, daniel@iogearbox.net, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, davem@davemloft.net, horms@kernel.org, hawk@kernel.org,
 willemdebruijn.kernel@gmail.com, edumazet@kernel.org
Date: Thu, 10 Dec 2026 18:58:57 +0000
Message-ID: <179692913703.3148.4542186090408911248@kernel.org>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-1-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-1-2a3082d3420e@cloudflare.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Use-after-free exposed to verified BPF programs: the new
  trace_skb_release() call in napi_skb_free_stolen_head()…
- [Medium] skb_release fires for skbs that are still in use.
- [Low] The location field of skb_release does not give the release call
  site, although the bpf_trace_skb() kernel-doc says 'skb_release…
- [Low] The bpf_trace_skb() kernel-doc (net/core/filter.c:12608) says it
  returns '%0 - skb tagged or already tagged', but the code checks…

--

bpf: Add a conditional skb_release tracepoint for per-packet metadata

This patch adds an skb->traced flag, armed by a new bpf_trace_skb() kfunc.
The flag gates a new skb_release tracepoint emitted from
skb_release_head_state(), __consume_stateless_skb() and
napi_skb_free_stolen_head(). BPF programs can then reap per-packet
metadata kept in a map keyed by the skb address.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 88b8604133da1..c29f52866a754 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -12594,6 +12594,48 @@ __bpf_kfunc int bpf_dynptr_from_skb(struct __sk_buff *s, u64 flags,
>  	return 0;
>  }
>  
> +/**
> + * bpf_trace_skb() - Opt an skb into gated lifetime tracepoints
> + * @skb_: socket buffer to tag
> + * @flags__k: future use, must be zero
> + *
> + * Tag the skb as traced so that the gated skb_release tracepoint fires for it
> + * when the skb is freed or stolen. Programs can use this to reap per-packet
> + * metadata kept in a BPF map keyed by the skb address. skb_release carries the
> + * release location.
> + *
> + * Return:
> + * * %0         - skb tagged or already tagged
> + * * %-EINVAL   - nonzero flags
> + * * %-EBUSY    - skb is shared
> + */
> +__bpf_kfunc int bpf_trace_skb(struct __sk_buff *skb_, u64 flags__k)
> +{
> +	struct sk_buff *skb = (struct sk_buff *)skb_;
> +
> +	if (flags__k)
> +		return -EINVAL;
> +	if (skb_shared(skb))
> +		return -EBUSY;

[Severity: Low]
Does this match the kernel-doc above? The doc says 0 means "skb tagged or
already tagged". The code checks skb_shared() first and never looks at
skb->traced.

Suppose an skb was already tagged and later gained extra users, for
example through skb_get() by a packet tap. It gets -EBUSY here instead
of 0. A program that follows the doc could decide the skb is not
tracked and skip storing its metadata, but skb_release will still fire
for it.

Should an already-tagged skb return 0 before the shared check, or should
the doc describe this case?

> +
> +	skb->traced = 1;
> +
> +	return 0;
> +}

[ ... ]

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 07405863676a9..a072565bd4d58 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -1181,6 +1181,8 @@ static void kfree_skbmem(struct sk_buff *skb)
>  
>  void skb_release_head_state(struct sk_buff *skb)
>  {
> +	trace_skb_release(skb, __builtin_return_address(0));

[Severity: Medium]
Can this fire for an skb that is still live? skb_segment_list() releases
the head state of each frag_list member and then keeps using the same
shell as a segment:

net/core/skbuff.c:skb_segment_list() {
    ...
		skb_release_head_state(nskb);
		len_diff = skb_network_header_len(nskb) - skb_network_header_len(skb);
		__copy_skb_header(nskb, skb);
    ...
}

When the member is not shared, nskb is the original list_skb. The traced
bit sits outside the headers group, so __copy_skb_header() leaves it at 1.

Consider a tagged skb that becomes a fraglist GRO member, for example on
veth or tunnel gro_cells with NETIF_F_GRO_FRAGLIST. It would get one
skb_release event in __udp_gso_segment()->skb_segment_list(), or in
skb_gso_segment() when forwarded to a device without fraglist support.
The skb then continues to delivery or transmit, and it gets a second event
when it is actually freed.

A reaper that deletes the map entry on skb_release, as the commit message
describes, would drop the metadata before later hooks such as socket
filter, cgroup_skb ingress or LSM run. bpf_skb_is_traced() would still
return true for that skb.

The tracepoint comment in include/trace/events/skb.h says it "can fire
before the shell is destroyed and more than once". The commit message
says it fires "when an skb is dropped or consumed, or when its shell is
reused". The event has no field that tells a final release apart from an
early one. Is this case intended?

[Severity: Low]
What location does this report? The bpf_trace_skb() kernel-doc says
"skb_release carries the release location". Here,
__builtin_return_address(0) is taken several frames below the real
caller:

sk_skb_reason_drop() / consume_skb()
  __kfree_skb()
    skb_release_all()
      skb_release_head_state()

Most frees would report an internal skbuff.c address. Which one depends
on inlining, since skb_release_head_state() is not noinline or
__fix_address. Other paths report kfree_skb_add_bulk(),
__napi_kfree_skb(), napi_consume_skb(), kfree_skb_partial() or
skb_segment*().

The kfree_skb and consume_skb tracepoints use __always_inline plus
__fix_address on sk_skb_reason_drop(), so their location is the external
caller. skb_release and kfree_skb/consume_skb would therefore report
different locations for the same skb.

Should this follow the same convention, or should the doc be adjusted?

>  	skb_dst_drop(skb);
>  	if (skb->destructor) {
>  		DEBUG_NET_WARN_ON_ONCE(in_hardirq());

[ ... ]

> @@ -1510,6 +1513,8 @@ void __napi_kfree_skb(struct sk_buff *skb, enum skb_drop_reason reason)
>  
>  void napi_skb_free_stolen_head(struct sk_buff *skb)
>  {
> +	trace_skb_release(skb, __builtin_return_address(0));

[Severity: High]
Can a tp_btf program read freed memory through this skb? By the time
napi_skb_free_stolen_head() runs, skb_gro_receive() has already moved the
skb head, and the skb_shared_info inside it, to the aggregate skb p:

net/core/gro.c:skb_gro_receive() {
    ...
		memcpy(frag + 1, skbinfo->frags, sizeof(*frag) * skbinfo->nr_frags);
		/* We dont need to clear skbinfo->nr_frags here */
    ...
		NAPI_GRO_CB(skb)->free = NAPI_GRO_FREE_STOLEN_HEAD;
    ...
}

Only truesize is adjusted. skb->head, skb->data, skb->len and
skb->data_len still describe the stolen buffer.

If the merge forces a flush (PSH/FIN/URG, or len < mss in
tcp_gro_receive()), pp == p and p is completed before dev_gro_receive()
returns:

dev_gro_receive()
  gro_complete(gro, pp)
    gro_normal_one()
      gro_normal_list()   /* once rx_count >= gro_normal_batch */

On the error path p is freed with kfree_skb(). Either way, p can be
delivered and freed, which drops the reference on the stolen head page.
Only after that does gro_skb_finish() (and the napi_gro_frags()
completion path) do:

		if (NAPI_GRO_CB(skb)->free == NAPI_GRO_FREE_STOLEN_HEAD)
			napi_skb_free_stolen_head(skb);

tp_btf arguments are PTR_TRUSTED (prog_args_trusted() for
BPF_TRACE_RAW_TP). bpf_kfunc_init() registers bpf_dynptr_from_skb() for
BPF_PROG_TYPE_TRACING, and test_dynptr_skb_tp_btf in dynptr_success.c
already uses it from tp_btf/kfree_skb.

A tp_btf/skb_release program could call bpf_dynptr_from_skb(skb) and
then bpf_dynptr_read() or bpf_dynptr_slice(). These would use the stale
skb->len and read skb->data in the released head. Through
skb_copy_bits(), they would also walk nr_frags and frags[] in the
released shinfo and kmap those pages.

This looks reachable when a SCHED_CLS program tags an RX skb that has a
page-frag head, and the skb re-enters GRO. That can happen via gro_cells
after vxlan/geneve/ip_tunnel decap, or via veth NAPI GRO.

Before this patch, napi_skb_free_stolen_head() only touched fields inside
struct sk_buff and did not pass the skb to any tracepoint. Is it safe to
pass a trusted skb pointer to programs at this call site?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e%40cloudflare.com
