Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648274;
	b=tiFV5VxCdHAiPRCOipbBzRNvs3VgCdAtmQ3kAukZBFY2ywGrprkcYjKAUBUUHysJ5wJ3
	 eUU01t1LSmYTAQz4BiSnOUsYW+sYVNTPTasRIiSkFX1KK9Xgt9bC56uCXdW/egp2T0YWr
	 +1tXi496N9z88hTLtqjQOiSSmtOweEIdbqDDvIIeng6VAG2wmkdlWxq+DvzXgnbzRS46J
	 ExW4KNTy6MJ5Li8fCIlU0R88lgvMrfYV+0wNrxm66lA9uQPD5smTN2UrTbZPoiNALZDNa
	 PA+JqCj053ddKwlxHeHt/vWsYbvT8cbxZ5KkULi2Rpwc8JLIR+F1H41TS04yMBvY7Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=9Ak8yq5i1mKX75lcf+tavXmAsZWPnrXovqkNp0w1g+U=;
	b=wqsncEkYfnPXSgHNEXzqFDKWjpCsY09TxvWDxjHrt6O7cyYD5tQ8D3q7fvBiofIRhJdy
	 R2C91PoIyM9+ZQH6A7Ls5D+/mmw6W3KqyMM/lnDw0mBhjDMi+PVhrmzJLKCEpfFakMKpH
	 jHtKXPRgDHPfY/jBbuDMrLYsy8qHjEvmmg3I+ZSrGqbYReTxTi18o+S5NlSMmmQMSyLix
	 T2fmNoINYWpLjYR9Gei8yONYknCa9vhO/NuAKmTkw9qpDPA97JSBew1xsVQOmaltFBlp8
	 ABEtOoxMeQ1RQ4iX61mPNUkk2cvITpAUdnXLENK6b5C5m608OKeupKE0ROKaz4FUyPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Yl1obCil;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F77D606A326
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F77D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Yl1obCil
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c527383d51eso357946966b.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 04:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648273; x=1797253073; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Ak8yq5i1mKX75lcf+tavXmAsZWPnrXovqkNp0w1g+U=;
        b=Yl1obCilFzRl875DKuzkBk76LyW4ug6TGRObPu/grfa8kx9yGjRRpHj/HNhSkqOI0c
         HFyK7G/c9S/tD8fhQ7lfnU9AWUe8WLIN4Tn9agu1J0AUfhwH0lQAaEVtzb0IGWL3l1cS
         k4dSVPRvWIL899eeTh8dhUUKvWjSlvLNjP7ECvCjGR/0i1NE652Qf+pDJa3/7OKvcUkQ
         058q+qXsX3yHG8odi0o3nrKbcL+JyLF1D3vn38gL0yVlmFG1jOyoGHR5rQ5SQKFPd91L
         kmPlYe6+yMX/pH1yU/aQR3Ij6T1NmW0dcIoMSWWrLJS2+BpypL1h9kevmsSSfGF5GPOj
         9NBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648273; x=1797253073;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Ak8yq5i1mKX75lcf+tavXmAsZWPnrXovqkNp0w1g+U=;
        b=v7r7i2JO7wqiOXEsM0z6AAk+s0V9Gnbc1pHId8vZIZJ5vCGEK/dVFSKQiiVTGxh6PZ
         V8QDcrrPrMR4tncLWqWJU8IpEHZ044kwY43AhvT5wFQBCARdZy93i1kqqKCTBcXwpELi
         VmK6eqKCPIP5JDtxWSJHTTtQEDaD+zlF7aDuOvKljU/VVlKW3zA2v8gzIyMaO4t2MKt1
         GAok0fSuA6Vm/3P4Tys2IeWYJTY3a+syRbmpMfwq/xYAr4EFm/tgvTNkxKvQ/8itsmLJ
         YKPVxGPh/cq11Xvvw359BDhLQUDL3g42vN0/xHUZXaIC5sPliMRevGWxXPToSAR5aOT9
         9FQQ==
X-Gm-Message-State: APuU4Z/ohObwLq93ZeGxxnkT/mBXb62aayzY9Qs/PGDJENwRlUhTsBIQ
	v3tk5nQZ0IlgAj7bP9y6ViR7o4lxhd969+EzDze+LWOCTVsIpGvdgb11cAPghqzrLVs=
X-Gm-Gg: AZFdTZe5h/FYHx6gUR9sC/Dd0CqB22ottkne0DTGNNa4a3q1GCcBd/6k1C60up0zLLU
	2SmFqErcHDwA1ZWglY664yjUMLjQFoNxMWk/i55GAOQcOIvCmFEq0b8YAWGO7ZX0TMqgy5GhqJE
	Z8/+FTFIVZoWV2WQ9Z2Zw1gx8o/1TbjwaXwULqs6PiFuEkceWMuHuuq+JqLgbqwbZIVldDrGHrv
	tWXWgQKwgj8oQjBEuyGU+LmS5NCzXTNMDsc1xAeNvKq/nOuuQGIcQo0jRjipUIyKlYHyJAh2Ss7
	rcxXOaSn4tYm83p2sjBnOsw8UFzF8NJ5Nzjdhcj4n2cX/Lr5QxAlHkv+222uHe0vFuZBxGV6Ipo
	fW3nQ+Lj4KNaz3XccBKF0nUZJJUPtp8TERFKOhJdi1ZV6mOX7F+Rbmv/Hij3qjU1DCn2AojKCwP
	5BB0mEnEScfy4I9ff+cC5kTFwA5CcCQwkcDvw2brg42bEZaJNzjeVi/Ba5GZkrhX99DWgalUqRJ
	1atSpE61RRYMpBo+9MMfhMJAcbG22c/pMnO3e2uhhz70VCmjKpnWOO89u0jQgu8J3CkGZ7nwWAh
	87FbTM/uwulxl5ds3wq4yaASkhsvLopsNCuqCo0elnNo2uwWYqsJZrcU7L+ZnsbTuM2wOQG+uzo
	onVbHuPgB8Zpq77KG7y1x0kYa9FoplCYKTIqJrf/FXw0b1vc3AEPjaVNtcj1YLPCT
X-Received: by 2002:a17:906:4fd4:b0:c42:4557:4532 with SMTP id a640c23a62f3a-c524906286bmr1003016766b.5.1796648273117;
        Mon, 07 Dec 2026 04:57:53 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe4570sm3157278a12.20.2026.12.07.04.57.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:57:52 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:38 +0100
Subject: [PATCH net-next v2 01/10] bpf: Add a conditional skb_release
 tracepoint for per-packet metadata
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-1-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
To: netdev@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
 Paolo Abeni <pabeni@redhat.com>, Stanislav Fomichev <sdf@fomichev.me>
Cc: bpf@vger.kernel.org, kernel-team@cloudflare.com, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 "David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
 Eric Dumazet <edumazet@kernel.org>
X-Mailer: b4 0.16.0

BPF programs attached at different points in the network stack have no way
to pass data between each other on a per-packet basis. xdp/skb->data_meta
works for XDP-to-TC handoff, but is not available to programs running at
later hooks like cgroup/skb, sock_ops, socket filters, tracing or LSM.

Enable programs to keep per-packet metadata in a shared BPF map keyed by
the skb address and efficiently manage their life-time. The skb now carries
a marker: a new skb->traced flag. The flag gates a new skb_release
tracepoint, which fires when an skb is dropped or consumed, or when its
shell is reused. This lets programs reap address-keyed map entries.

The new skb_release event is emitted from:

1. skb_release_head_state() - this covers most of the paths - ordinary free
   and consume paths and direct __kfree_skb() callers,
2. __consume_stateless_skb() to cover the stateless udp skb free path, and
3. napi_skb_free_stolen_head to cover NAPI skb reuse.

The flag is armed by calling bpf_trace_skb(). It must be called from a hook
that owns the skb - the flag is updated without locking - and it refuses to
tag shared skbs (users > 1).

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 include/linux/skbuff.h     |  2 ++
 include/trace/events/skb.h | 28 ++++++++++++++++++
 net/core/filter.c          | 72 ++++++++++++++++++++++++++++++++++++++++++++++
 net/core/net-traces.c      |  1 +
 net/core/skbuff.c          |  6 ++++
 5 files changed, 109 insertions(+)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14..24ba2a18c317 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -871,6 +871,7 @@ enum skb_tstamp_type {
  *	@napi_id: id of the NAPI struct this skb came from
  *	@sender_cpu: (aka @napi_id) source CPU in XPS
  *	@alloc_cpu: CPU which did the skb allocation.
+ *	@traced: tag for gated life-cycle tracepoints
  *	@secmark: security marking
  *	@mark: Generic packet mark
  *	@reserved_tailroom: (aka @mark) number of bytes of free space available
@@ -1101,6 +1102,7 @@ struct sk_buff {
 	); /* end headers group */
 
 	u16			alloc_cpu;
+	__u8			traced:1;
 
 	/* These elements must be at the end, see alloc_skb() for details.  */
 	sk_buff_data_t		tail;
diff --git a/include/trace/events/skb.h b/include/trace/events/skb.h
index 2945aa7fe9a7..cebae2adbd9f 100644
--- a/include/trace/events/skb.h
+++ b/include/trace/events/skb.h
@@ -92,6 +92,34 @@ TRACE_EVENT(skb_copy_datagram_iovec,
 	TP_printk("skbaddr=%p len=%d", __entry->skbaddr, __entry->len)
 );
 
+/*
+ * Gated lifecycle tracepoint. It fires when an SKB is dropped or consumed, or
+ * when its shell is reused. It can fire before the shell is destroyed and more
+ * than once for the same shell.
+ */
+
+TRACE_EVENT_CONDITION(skb_release,
+
+	TP_PROTO(struct sk_buff *skb, void *location),
+
+	TP_ARGS(skb, location),
+
+	TP_CONDITION(skb->traced),
+
+	TP_STRUCT__entry(
+		__field(void *,	skbaddr)
+		__field(void *,	location)
+	),
+
+	TP_fast_assign(
+		__entry->skbaddr = skb;
+		__entry->location = location;
+	),
+
+	TP_printk("skbaddr=%p location=%pS",
+		  __entry->skbaddr, __entry->location)
+);
+
 #endif /* _TRACE_SKB_H */
 
 /* This part must be outside protection */
diff --git a/net/core/filter.c b/net/core/filter.c
index 88b8604133da..c29f52866a75 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -12594,6 +12594,48 @@ __bpf_kfunc int bpf_dynptr_from_skb(struct __sk_buff *s, u64 flags,
 	return 0;
 }
 
+/**
+ * bpf_trace_skb() - Opt an skb into gated lifetime tracepoints
+ * @skb_: socket buffer to tag
+ * @flags__k: future use, must be zero
+ *
+ * Tag the skb as traced so that the gated skb_release tracepoint fires for it
+ * when the skb is freed or stolen. Programs can use this to reap per-packet
+ * metadata kept in a BPF map keyed by the skb address. skb_release carries the
+ * release location.
+ *
+ * Return:
+ * * %0         - skb tagged or already tagged
+ * * %-EINVAL   - nonzero flags
+ * * %-EBUSY    - skb is shared
+ */
+__bpf_kfunc int bpf_trace_skb(struct __sk_buff *skb_, u64 flags__k)
+{
+	struct sk_buff *skb = (struct sk_buff *)skb_;
+
+	if (flags__k)
+		return -EINVAL;
+	if (skb_shared(skb))
+		return -EBUSY;
+
+	skb->traced = 1;
+
+	return 0;
+}
+
+/**
+ * bpf_skb_is_traced() - Check whether an skb is tagged
+ * @skb_: socket buffer to query
+ *
+ * Return: true if the skb was tagged with bpf_trace_skb().
+ */
+__bpf_kfunc bool bpf_skb_is_traced(struct __sk_buff *skb_)
+{
+	struct sk_buff *skb = (struct sk_buff *)skb_;
+
+	return skb->traced;
+}
+
 /**
  * bpf_dynptr_from_skb_meta() - Initialize a dynptr to the skb metadata area.
  * @skb_: socket buffer carrying the metadata
@@ -12976,6 +13018,11 @@ BTF_KFUNCS_START(bpf_kfunc_check_set_skb_meta)
 BTF_ID_FLAGS(func, bpf_dynptr_from_skb_meta)
 BTF_KFUNCS_END(bpf_kfunc_check_set_skb_meta)
 
+BTF_KFUNCS_START(bpf_kfunc_check_set_skb_tracepoints)
+BTF_ID_FLAGS(func, bpf_trace_skb)
+BTF_ID_FLAGS(func, bpf_skb_is_traced)
+BTF_KFUNCS_END(bpf_kfunc_check_set_skb_tracepoints)
+
 BTF_KFUNCS_START(bpf_kfunc_check_set_xdp)
 BTF_ID_FLAGS(func, bpf_dynptr_from_xdp)
 BTF_ID_FLAGS(func, bpf_xdp_pull_data)
@@ -13007,6 +13054,11 @@ static const struct btf_kfunc_id_set bpf_kfunc_set_skb_meta = {
 	.set = &bpf_kfunc_check_set_skb_meta,
 };
 
+static const struct btf_kfunc_id_set bpf_kfunc_set_skb_tracepoints = {
+	.owner = THIS_MODULE,
+	.set = &bpf_kfunc_check_set_skb_tracepoints,
+};
+
 static const struct btf_kfunc_id_set bpf_kfunc_set_xdp = {
 	.owner = THIS_MODULE,
 	.set = &bpf_kfunc_check_set_xdp,
@@ -13050,6 +13102,26 @@ static int __init bpf_kfunc_init(void)
 	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS, &bpf_kfunc_set_skb);
 	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_SCHED_CLS, &bpf_kfunc_set_skb_meta);
 	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_SCHED_ACT, &bpf_kfunc_set_skb_meta);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_SCHED_CLS,
+					       &bpf_kfunc_set_skb_tracepoints);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_SCHED_ACT,
+					       &bpf_kfunc_set_skb_tracepoints);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_CGROUP_SKB,
+					       &bpf_kfunc_set_skb_tracepoints);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_SK_SKB,
+					       &bpf_kfunc_set_skb_tracepoints);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_SOCKET_FILTER,
+					       &bpf_kfunc_set_skb_tracepoints);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_LWT_OUT,
+					       &bpf_kfunc_set_skb_tracepoints);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_LWT_IN,
+					       &bpf_kfunc_set_skb_tracepoints);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_LWT_XMIT,
+					       &bpf_kfunc_set_skb_tracepoints);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_LWT_SEG6LOCAL,
+					       &bpf_kfunc_set_skb_tracepoints);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_NETFILTER,
+					       &bpf_kfunc_set_skb_tracepoints);
 	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_XDP, &bpf_kfunc_set_xdp);
 	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_CGROUP_SOCK_ADDR,
 					       &bpf_kfunc_set_sock_addr);
diff --git a/net/core/net-traces.c b/net/core/net-traces.c
index f2fa34b1d78d..60afe43fce06 100644
--- a/net/core/net-traces.c
+++ b/net/core/net-traces.c
@@ -57,6 +57,7 @@ EXPORT_TRACEPOINT_SYMBOL_GPL(neigh_event_send_dead);
 EXPORT_TRACEPOINT_SYMBOL_GPL(neigh_cleanup_and_release);
 
 EXPORT_TRACEPOINT_SYMBOL_GPL(kfree_skb);
+EXPORT_TRACEPOINT_SYMBOL_GPL(skb_release);
 
 EXPORT_TRACEPOINT_SYMBOL_GPL(napi_poll);
 
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 07405863676a..a072565bd4d5 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1181,6 +1181,8 @@ static void kfree_skbmem(struct sk_buff *skb)
 
 void skb_release_head_state(struct sk_buff *skb)
 {
+	trace_skb_release(skb, __builtin_return_address(0));
+
 	skb_dst_drop(skb);
 	if (skb->destructor) {
 		DEBUG_NET_WARN_ON_ONCE(in_hardirq());
@@ -1473,6 +1475,7 @@ EXPORT_SYMBOL(consume_skb);
 void __consume_stateless_skb(struct sk_buff *skb)
 {
 	trace_consume_skb(skb, __builtin_return_address(0));
+	trace_skb_release(skb, __builtin_return_address(0));
 	skb_release_data(skb, SKB_CONSUMED);
 	kfree_skbmem(skb);
 }
@@ -1510,6 +1513,8 @@ void __napi_kfree_skb(struct sk_buff *skb, enum skb_drop_reason reason)
 
 void napi_skb_free_stolen_head(struct sk_buff *skb)
 {
+	trace_skb_release(skb, __builtin_return_address(0));
+
 	if (unlikely(skb->slow_gro)) {
 		nf_reset_ct(skb);
 		skb_dst_drop(skb);
@@ -1642,6 +1647,7 @@ static struct sk_buff *__skb_clone(struct sk_buff *n, struct sk_buff *skb)
 	C(pp_recycle);
 	n->destructor = NULL;
 	C(alloc_cpu);
+	n->traced = 0;
 	C(tail);
 	C(end);
 	C(head);

-- 
2.43.0

