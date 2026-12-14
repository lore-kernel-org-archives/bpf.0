Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213849;
	b=q0RpIUVlaysijN42LnpuMsGBv1zyOOWOMSDvuFRqx4QED4XAjga1YS6gsC5CnA4Zy5OZ
	 RIpPz/kNTR1ZDKfOE99O7JI+R6lwpym0NF3T+gAzNmaL0Q3Zc5CPLWWxhzeUO3Li5E9XN
	 yJ1iKS17pPMyz60VNe9UO9i+3t/u+2KveFs5TybD6ypwb/2J3gdafe6fYcrC3Mx3BPHIZ
	 Evqh2NNSq4e94HKuM/G07KlB+Dv0YC4FurZIlXJkFNd6CJgaHsnUv9mP3UtEu7QyPdj95
	 EwZewZ/+Boxr+QwIjv4NoCY2CWw+c+kVejh/IlYMZul/R7N+6PRY4X87/q+0F4B41hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213849;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sEBXiPQygqv7eVrCfahVhxEi7RKtbozxMVeGu5mqYkk=;
	b=2rFCVRrC/LZxDlw9q+QnPbZB1TMx/2CtlqHtuSivwsmY0Op23G5vJU6gqesCEsHn7fXA
	 4Oyb5dsQHjWx1oqGEUxCsscsC5A4LUa9M3LXcAzY5jw/F2P53MclCPDus1PR6Uxq237gu
	 E0Fw6d8rhfT6gimgmu5RXddLGE/4V7x7I5921VkNhOFZs1qc0i7NZY5HAgFY93ujMdaXR
	 jhpG6MU3yqqqS66WUGvr22n1E6nr9u/DXF6XTeYmXV2dDlb2Y0LMM6P/dgKuJZQgpqro8
	 44u5pRUPFZA+C/34SHTlmaMZHmxEovXTfKYBbXxmTClYGlYtk1ChT7FtP/FUw6lBK9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iQ1LYqsJ;
	arc=none smtp.remote-ip=95.215.58.125
Received: from mta1.migadu.com (out-125.mta1.migadu.com [95.215.58.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DEE606A32D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 02:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0DEE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iQ1LYqsJ
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fnXj1ZvfXDK5gBxiMuvJhEc17Sl5kCldN/dXVyT+RXQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797213846; v=1; x=1797818646;
 b=iQ1LYqsJNxL2gMkW0Gf017UTYsZuKy7IQF6fQSgE7k7cONcileIBSXg2i/PlDgNnGyv9mrw8
 oDXX+xZxwWNQPXyUCqXXXvloVAnor85gNs2lxc0XecsdHsIY+LXp9uvVdC643TReenOTda/IGO5
 dDPh9CJS0Cz0+djW2/HDB/bE=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 362e49f6c4b41570;
	Mon, 14 Dec 2026 02:04:06 +0000
X-Mizu-Trace-ID: 362e49f6c4b41570
X-Migadu-Flow: FLOW_OUT
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
To: netdev@vger.kernel.org,
	Simon Horman <horms@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	Gang Yan <gang.yan@linux.dev>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mptcp@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Subject: [PATCH net-next v2 4/6] net: avoid stack canaries in skb_try_coalesce() callers
Date: Mon, 14 Dec 2026 11:01:41 +0900
Message-ID: <20261214020143.1677305-5-xuanqiang.luo@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214020143.1677305-1-xuanqiang.luo@linux.dev>
References: <20261214020143.1677305-1-xuanqiang.luo@linux.dev>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

skb_try_coalesce() returns the stolen head indication and the truesize
delta through pointers to locals of its callers.

With CONFIG_STACKPROTECTOR_STRONG=y, this forces a stack canary in
all of them, some are in TCP receive fast paths.

Rename it to __skb_try_coalesce(), and return its results by value in
a small structure, following commit 7a4cd71fa451 ("net: add
vlan_get_protocol_offset_inline() helper"). On ABIs that do not return
8-byte structures in registers, the compiler uses a hidden stack return
slot instead of passing two out-pointers.

skb_try_coalesce() is now an inline wrapper, callers do not change.

A successful merge never has a negative delta, so that a negative value
can be used to report a failure.

$ scripts/bloat-o-meter -t vmlinux.old vmlinux.new
add/remove: 2/2 grow/shrink: 2/4 up/down: 1085/-1323 (-238)
Function                                     old     new   delta
__skb_try_coalesce                             -    1005   +1005
tcp_data_queue                              4393    4425     +32
skb_copy_ubufs                              1629    1661     +32
__pfx___skb_try_coalesce                       -      16     +16
__pfx_skb_try_coalesce                        16       -     -16
tcp_try_coalesce                             386     359     -27
tcp_add_backlog                             1576    1527     -49
mptcp_try_coalesce                           235     168     -67
inet_frag_reasm_finish                       672     598     -74
skb_try_coalesce                            1090       -   -1090
Total: Before=24076795, After=24076557, chg -0.00%

Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
---
 include/linux/skbuff.h | 35 ++++++++++++++++++++++++++--
 net/core/skbuff.c      | 52 +++++++++++++++++++++++-------------------
 2 files changed, 61 insertions(+), 26 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14..7b1f559ddd22 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -1370,8 +1370,39 @@ void __consume_stateless_skb(struct sk_buff *skb);
 void  __kfree_skb(struct sk_buff *skb);
 
 void kfree_skb_partial(struct sk_buff *skb, bool head_stolen);
-bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
-		      bool *fragstolen, int *delta_truesize);
+
+/* Result of __skb_try_coalesce(). */
+struct skb_coalesce_res {
+	int	delta_truesize;	/* negative if not coalesced */
+	bool	fragstolen;
+};
+
+struct skb_coalesce_res __skb_try_coalesce(struct sk_buff *to,
+					   struct sk_buff *from);
+
+/**
+ * skb_try_coalesce - try to merge skb to prior one
+ * @to: prior buffer
+ * @from: buffer to add
+ * @fragstolen: pointer to boolean
+ * @delta_truesize: how much more was allocated than was requested
+ *
+ * Return: true if @from was merged into @to, false otherwise.
+ */
+static __always_inline bool skb_try_coalesce(struct sk_buff *to,
+					     struct sk_buff *from,
+					     bool *fragstolen,
+					     int *delta_truesize)
+{
+	struct skb_coalesce_res res = __skb_try_coalesce(to, from);
+
+	*fragstolen = res.fragstolen;
+	if (res.delta_truesize < 0)
+		return false;
+
+	*delta_truesize = res.delta_truesize;
+	return true;
+}
 
 struct sk_buff *__alloc_skb(unsigned int size, gfp_t priority, int flags,
 			    int node);
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 07405863676a..1161793fd8bc 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6629,24 +6629,27 @@ void kfree_skb_partial(struct sk_buff *skb, bool head_stolen)
 EXPORT_SYMBOL(kfree_skb_partial);
 
 /**
- * skb_try_coalesce - try to merge skb to prior one
+ * __skb_try_coalesce - try to merge skb to prior one
  * @to: prior buffer
  * @from: buffer to add
- * @fragstolen: pointer to boolean
- * @delta_truesize: how much more was allocated than was requested
+ *
+ * Helper for skb_try_coalesce(), returning its results by value so that
+ * callers do not need a stack canary.
+ *
+ * Return: &skb_coalesce_res.delta_truesize is negative if @from was not merged.
  */
-bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
-		      bool *fragstolen, int *delta_truesize)
+struct skb_coalesce_res __skb_try_coalesce(struct sk_buff *to,
+					   struct sk_buff *from)
 {
+	const struct skb_coalesce_res fail = { .delta_truesize = -1 };
 	struct skb_shared_info *to_shinfo, *from_shinfo;
 	unsigned int len = from->len;
+	bool fragstolen = false;
 	bool cloned;
 	int delta;
 
-	*fragstolen = false;
-
 	if (skb_cloned(to))
-		return false;
+		return fail;
 
 	/* In general, avoid mixing page_pool and non-page_pool allocated
 	 * pages within the same SKB. In theory we could take full
@@ -6655,14 +6658,14 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 	 * rare, so not worth dealing with.
 	 */
 	if (to->pp_recycle != from->pp_recycle)
-		return false;
+		return fail;
 
 	/* All frags in an skb must either all be struct page-backed or all
 	 * belong to the same memory provider instance; do not coalesce skbs
 	 * that would mix them.
 	 */
 	if (skb_frags_readable(from) != skb_frags_readable(to))
-		return false;
+		return fail;
 
 	if (len <= skb_tailroom(to) && skb_frags_readable(from)) {
 		if (len) {
@@ -6670,41 +6673,40 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 						   skb_tail_pointer(to),
 						   len))) {
 				DEBUG_NET_WARN_ON_ONCE(1);
-				return false;
+				return fail;
 			}
 			skb_put(to, len);
 		}
-		*delta_truesize = 0;
-		return true;
+		return (struct skb_coalesce_res){ .delta_truesize = 0 };
 	}
 
 	to_shinfo = skb_shinfo(to);
 	from_shinfo = skb_shinfo(from);
 	if (to_shinfo->frag_list || from_shinfo->frag_list)
-		return false;
+		return fail;
 	if (skb_zcopy(to) || skb_zcopy(from))
-		return false;
+		return fail;
 
 	if (skb_headlen(from) != 0) {
 		if (to_shinfo->nr_frags +
 		    from_shinfo->nr_frags >= MAX_SKB_FRAGS)
-			return false;
+			return fail;
 
 		if (skb_head_is_locked(from))
-			return false;
+			return fail;
 
 		delta = from->truesize - SKB_DATA_ALIGN(sizeof(struct sk_buff));
 	} else {
 		if (to_shinfo->nr_frags +
 		    from_shinfo->nr_frags > MAX_SKB_FRAGS)
-			return false;
+			return fail;
 
 		delta = from->truesize - SKB_TRUESIZE(skb_end_offset(from));
 	}
 
 	/* @from claims more data than it has memory for.  Leave @to alone. */
 	if (WARN_ON_ONCE(delta < 0 || delta < len))
-		return false;
+		return fail;
 
 	if (skb_headlen(from) != 0) {
 		struct page *page = virt_to_head_page(from->head);
@@ -6713,7 +6715,7 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 		offset = from->data - (unsigned char *)page_address(page);
 		skb_fill_page_desc(to, to_shinfo->nr_frags,
 				   page, offset, skb_headlen(from));
-		*fragstolen = true;
+		fragstolen = true;
 	}
 
 	/*
@@ -6723,7 +6725,7 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 	 */
 	cloned = skb_cloned(from);
 	if (cloned && !skb_frags_try_ref(from))
-		return false;
+		return fail;
 
 	memcpy(to_shinfo->frags + to_shinfo->nr_frags,
 	       from_shinfo->frags,
@@ -6739,10 +6741,12 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 	to->len += len;
 	to->data_len += len;
 
-	*delta_truesize = delta;
-	return true;
+	return (struct skb_coalesce_res){
+		.delta_truesize = delta,
+		.fragstolen = fragstolen,
+	};
 }
-EXPORT_SYMBOL(skb_try_coalesce);
+EXPORT_SYMBOL(__skb_try_coalesce);
 
 static void skb_ext_scrub(struct sk_buff *skb)
 {
-- 
2.43.0

