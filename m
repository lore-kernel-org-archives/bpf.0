Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413210;
	b=XZWol7eImXWDXqtiq2RYOmfRCHJOVieGuLMJHPCZdT7twLHwHnJ1IJAPkRm2T9GCFBWl
	 UrL/EBGdx8x533zvNsj48EVcHxKjQA5uhGizXf2UPu0/RkB2bsZ8uf1GbMDOnNFtyhWFX
	 MiFJ9yQ++ScKwEplua1fOpRCYGh0lrtw8Y22fCjmckXMkXAMtXyoQhmsDpBwfNJthpHoz
	 Z9VfCLC0SHwC62P/+i+hf3wNLU90QtQgSs3v6cOtYenj5E8DhuNzAf7XvLGh3T4K4d7ct
	 ZAxnQmP/qU/z5Oso5o1OnzufS0yea4N0FCr1978+ZEoHv8U5HtYAXhZv5CWpLrXrIBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413210;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7GDv8Ffzrp9BFyAZl9/WX/FvYYv8yQ/6y0KkBxcigF0=;
	b=C40HondKMJfoL1erij8Sdauicx6G2TBKeJ0EEWn5wM8N5tAwH57Kc/FFLM12DfZxelOY
	 afUHnmEmDCFwH8taAf+jQMQwKqZf0c5ppG06WPWJcfwwc6qc0u87WAF8a+Y8g0IKMeYVf
	 lXuNkgWKvwseW2mJi5cgo8hgEkj/g2CYurbp/3JU1r2KrS1SQsYkyb95VgxdQi0tRnSlU
	 nV+woTbGtgUP5hZ/LW2XWxjThPF5511dWKn1CMJdAnzL+MmJZIJotj035dGyxOSDDwCdQ
	 JCTymq4sIDZmOzSYvCe8blUPZz8RprN0vF1z9l1qmdMAQJVk37eHrMkmDreaBspyNlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MERdX2LW;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F090C606A68C;
	Fri,  4 Dec 2026 19:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F090C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MERdX2LW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796413208; x=1827949208;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7GDv8Ffzrp9BFyAZl9/WX/FvYYv8yQ/6y0KkBxcigF0=;
  b=MERdX2LWGThYWRMLsZ1MW/uDf/yLk8+bS4FgvwhLeU6C/Vv+ZxhpKzPB
   erAc8u/63mZ1/BeIrMfowmRcU09bqmVrxQsBtcGl+EPdZ8aPJCpZBaiwH
   UBaTaXwgHw4Q+IUCrb8Hy18GBQTZGBNlADnwZGWfDR+3HZezm0AIRwAHj
   21D6GqZHmAGlfXv7j1O1sV1LKowMWgtco1g04MLoUJ4TRrbPLtLyK5VN0
   5rI/IkRQr4HhJIwJa3k6kBFW4aV9WK2d7eBFI4D03pD/GqNiLUWQLYBjr
   P7v+heseizNrvqu/0ANAKbWjDbydCx4Y9JYi12KT3I7UPTXj20PhD+jtX
   g==;
X-CSE-ConnectionGUID: 6xIEOXvsSkiT/n7n5hZikw==
X-CSE-MsgGUID: fxyh8mNCT+q7AbatgRzCQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5290986"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5290986"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:40:07 -0800
X-CSE-ConnectionGUID: /kudvzbERJujB6+2yxFOKQ==
X-CSE-MsgGUID: 3dzyMALHQr+XxJd07jZLig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14021424"
Received: from boxer.igk.intel.com ([10.102.20.173])
  by orviesa003.jf.intel.com with ESMTP; 04 Dec 2026 11:40:02 -0800
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	magnus.karlsson@intel.com,
	sdf@fomichev.me,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	jtollet@cisco.com,
	willemb@google.com,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Cc: bpf@vger.kernel.org,
	bjorn@kernel.org,
	kerneljasonxing@gmail.com,
	marcin.knap@vecima.com,
	joshwash@google.com,
	hramamurthy@google.com,
	sgoutham@marvell.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	toke@redhat.com,
	hangbin.liu@linux.dev
Subject: [PATCH net v6 2/2] xdp: Do not free ZC buffer when a frame redirect fails
Date: Fri,  4 Dec 2026 20:39:29 +0100
Message-Id: <20261204193929.1168874-3-maciej.fijalkowski@intel.com>
X-Mailer: git-send-email 2.38.1
In-Reply-To: <20261204193929.1168874-1-maciej.fijalkowski@intel.com>
References: <20261204193929.1168874-1-maciej.fijalkowski@intel.com>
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

When an XDP program redirects a zero-copy buffer to a devmap, a cpumap
or map-less target, xdp_do_redirect() copies it into a new frame with
xdp_convert_zc_to_xdp_frame(), which also frees the zero-copy buffer.
The redirect of the copy can still fail after that, e.g. with
-EOPNOTSUPP, -ENETDOWN or -EMSGSIZE from __xdp_enqueue(), -EINVAL for
an unknown ifindex or -ENOMEM when dev_map_enqueue_multi() fails to
clone the frame. Then:

- Nothing frees the copied frame, so its page leaks. This happens with
  every zero-copy driver.
- The driver sees the error and frees the zero-copy buffer once more.
  That is harmless when the driver frees it right away, as i40e, ice
  and most others do: xp_free() ignores a buffer that is already on
  the pool free list. It breaks when the driver does not give the
  buffer back to the pool right away, the same way as on the XSKMAP
  path: mlx5e releases it when the Rx WQE is refilled, by which time
  it can be in use again, and dpaa2 recycles it into its hardware pool
  while it is also on the pool free list.

Add __xdp_convert_zc_to_xdp_frame(), which frees the zero-copy buffer
after copying it only when asked to, and use it in xdp_do_redirect()
to copy the buffer without freeing it. Free the buffer only once the
copy has been redirected. If the redirect fails, free the copy and
leave the zero-copy buffer to the caller, as for a failed redirect to
an XSKMAP. Zero-copy drivers already free the buffer when
xdp_do_redirect() fails, as they have to when the copy itself fails,
so they need no changes.

Other memory types are not copied: their frame is built in place in
the buffer, which the caller already releases when xdp_do_redirect()
fails, so that path is unchanged.

xdp_convert_zc_to_xdp_frame() still frees the buffer on success, for
the zero-copy XDP_TX paths that rely on it, such as those of i40e,
mlx5e and stmmac.

Fixes: e624d4ed4aa8 ("xdp: Extend xdp_redirect_map with broadcast support")
Fixes: d53ad5d8b218 ("xdp: Move conversion to xdp_frame out of map functions")
Signed-off-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
---
 include/net/xdp.h |  2 ++
 net/core/filter.c | 23 +++++++++++++++++++++--
 net/core/xdp.c    | 19 +++++++++++++++++--
 3 files changed, 40 insertions(+), 4 deletions(-)

diff --git a/include/net/xdp.h b/include/net/xdp.h
index 07231adfb5f8..918867d6644f 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -381,6 +381,8 @@ void xdp_warn(const char *msg, const char *func, const int line);
 
 struct sk_buff *xdp_build_skb_from_buff(const struct xdp_buff *xdp);
 struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp);
+struct xdp_frame *__xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp,
+						bool release);
 struct xdp_frame *xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp);
 struct sk_buff *__xdp_build_skb_from_frame(struct xdp_frame *xdpf,
 					   struct sk_buff *skb,
diff --git a/net/core/filter.c b/net/core/filter.c
index b7d38b075ef3..98484ee96ad8 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4775,12 +4775,31 @@ int xdp_do_redirect(struct net_device *dev, struct xdp_buff *xdp,
 {
 	struct bpf_redirect_info *ri = bpf_net_ctx_get_ri();
 	enum bpf_map_type map_type = ri->map_type;
+	struct xdp_frame *xdpf;
+	bool zc;
+	int err;
 
 	if (map_type == BPF_MAP_TYPE_XSKMAP)
 		return __xdp_do_redirect_xsk(ri, dev, xdp, xdp_prog);
 
-	return __xdp_do_redirect_frame(ri, dev, xdp_convert_buff_to_frame(xdp),
-				       xdp_prog);
+	zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
+	if (unlikely(zc))
+		xdpf = __xdp_convert_zc_to_xdp_frame(xdp, false);
+	else
+		xdpf = xdp_convert_buff_to_frame(xdp);
+	err = __xdp_do_redirect_frame(ri, dev, xdpf, xdp_prog);
+	if (unlikely(zc)) {
+		/*
+		 * On error, the XSk buffer is still owned and freed by the
+		 * driver, only its copy has to be released here.
+		 */
+		if (!err)
+			xsk_buff_free(xdp);
+		else if (xdpf)
+			xdp_return_frame(xdpf);
+	}
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(xdp_do_redirect);
 
diff --git a/net/core/xdp.c b/net/core/xdp.c
index 1d679e8fd649..0466b1d62231 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -573,7 +573,8 @@ void xdp_attachment_setup(struct xdp_attachment_info *info,
 }
 EXPORT_SYMBOL_GPL(xdp_attachment_setup);
 
-struct xdp_frame *xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp)
+struct xdp_frame *
+__xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp, bool release)
 {
 	unsigned int metasize, totsize;
 	void *addr, *data_to_copy;
@@ -607,9 +608,23 @@ struct xdp_frame *xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp)
 	xdpf->frame_sz = PAGE_SIZE;
 	xdpf->mem_type = MEM_TYPE_PAGE_ORDER0;
 
-	xsk_buff_free(xdp);
+	if (release)
+		xsk_buff_free(xdp);
+
 	return xdpf;
 }
+
+/**
+ * xdp_convert_zc_to_xdp_frame - copy an XSk buffer into a new &xdp_frame
+ * @xdp: XSk buffer to copy, freed if the copy succeeds
+ *
+ * Return: new %MEM_TYPE_PAGE_ORDER0 frame, or %NULL if the data does not
+ * fit into a page or the allocation fails.
+ */
+struct xdp_frame *xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp)
+{
+	return __xdp_convert_zc_to_xdp_frame(xdp, true);
+}
 EXPORT_SYMBOL_GPL(xdp_convert_zc_to_xdp_frame);
 
 /* Used by XDP_WARN macro, to avoid inlining WARN() in fast-path */
-- 
2.43.0

