Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445428;
	b=efdqf6XXPSzFMaIsMTmEQIRULMGhSlQQDk4JyVloHhjf+SP4qVWnJ0Uwky/rH3/SnZ3z
	 RxHOC21kOLfy4eqzdCU/Nvt6R95o236BOGn39wZb1pTT4OTZPc9xiCyV8BpoeoPMNhNLa
	 twLHPqet7s9AtiageQUQLhspYOVDHHQ+iA3VsY/1Jsibn5PMnFbNtpC2Tw6f4uOHjiUzT
	 JV7cVl5lvT7wnOqDvW8Rm3M9IJDjOba13X7Z6+6WiE1VCRu6Wn4hCG/ylHZNbGgGIcwos
	 kmMhl9tn75cUWO3Ixd/nWC7eJEhH8fYQfKBusJGtKu0CKlL6NgOmbU7KZAxGMXIAcPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1AYzk6yVTedLn4bQ+hv5S43pBd07nDJDhvUuLiOH36I=;
	b=RHy4BX3IfzD6cE6pIa7OqyzNDmpVRER1f84XrufIW2kXM5m9Cz7CPy1PzryqAjqLokzI
	 TB5zfwzCGA01AxzfZrgtxNxXwv7j6Z+ix9A3S//JuNsCjtq8NmX80uhMUvgMms3hCKo9O
	 KPDpajl/JdiWAPONMaoBiEbBn4iCLRuzWNSP3Ti9mVhbTYWaU4LX80/2RUIMUYN3nY9Q7
	 +GAeS0d2xdu5QplIjgkmJlI43LSUZSASxw73J0n4Eq+dJbmo3G2PBQDNH4sxRPIyD+qNg
	 N5ApWFBLVqazZxpE8I2dFkA/aSQJ+RffP5dEWvQ9XvnXa4zzrleSh3P0etvAt+zPTMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2MiKp8V;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6254606A684
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 08:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6254606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2MiKp8V
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1babedddaso2334255a12.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 00:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445427; x=1799050227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AYzk6yVTedLn4bQ+hv5S43pBd07nDJDhvUuLiOH36I=;
        b=r2MiKp8Vs7pqBlPHzbGVA+BjoGKfIFU366VejABtYUG3PTkiZOFHsnRgQUgj3qnhtj
         T2GMqARl+IrCgVq9nmdIzKWr1wNyOM7tJTGzMq54vv+uRmMy8mYpPPfYPelrlan+w7ST
         oPNQc8lnq1XsGwebFg9JJVoO+QKu85/TnozTSuDcM+NCnUsaVvdXQcgqd2jwi/S0UpC0
         4GqZGMSPtxylETJG/PiaqyqKan10dLqN0bF8F3ZAnDWDYk2ONmRCJM6hBkb3qQ83wFzW
         STtDR/xmHzv/L9sSFYATnkPcAH4eGjQxmj99sOWKCjSBbin2Fwk17/v8UJ1L58yJ6LaC
         1EhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445427; x=1799050227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1AYzk6yVTedLn4bQ+hv5S43pBd07nDJDhvUuLiOH36I=;
        b=ba7HJH5wf6xyKf/G8pKLsJDLAiTViRSFOT0IkCl6Wnri4t5NOFa54LF+ZTcnbyR4wy
         JXbRuiSePnn0l6Hc8IJwWIHzU1LFdfwPIuafABX5hbHY85cc80kDKj3LivJMNhkmVNwq
         30+9oRTM1hEihAFs8DXQkmFouMF0MiFto0acX3mooh8z009pmrsrHbybtXB4yGsS9Pg8
         THTMenQNg8xF/9kv0n4SvBowP64VPw2jzQoWDz3Ao9wZ47j5ju25wFj7XRjUsOxU+2Gt
         K6ixrVNkF0WgfcLzA37T2ZrkxeC6oI1LWiIVqdJX5PgdkArxQFgmk4NMg6qd0V3S7x34
         Up4g==
X-Forwarded-Encrypted: i=1; AL+hErHfSi4tZvSxny/GvcYdqFj70tnHjcVhQlG2EVQKXtZWBriqnfGO3xLyCn+ObNS6CsYc5TY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfp5xHSgdUq6iXlBDE0arnhgn3CZv4iJH3+ySuiGjm25NDptar
	QAVTb2VDf48zpUsgjTjxAQ80+DwbMqFWBwShtNHu5UtWb9F/iGGK2J11
X-Gm-Gg: AZFdTZfMGvBBPZ+P5PxdT3+7KmQh7w9PdtTu6osSf4pAE2fXdi+Q1tXqKvTpO+mxTwX
	PubxQe+FMSUR1n4c5gy2k+KwM2ZvF5wTKReB6YoqTaMpXGadYI1QtQ5DJhwzlFyMul2evgtJT8I
	Oq97hf9uQ0ThpL5B1piixLXLJMRKNdBj44sL1sB9YzF1jg9876eE9vKNK214GL98vJknbxPPrh/
	NkUfUq4e4e8CRuB6SHRW5AVlCuTTvthm7vIbwLHQ5hluuftEebIKJoyW5VVmTxMRq6KAdw5yA1c
	n0Nci9wQpaBr6gTp7EAZICA9k/F1UcXtAbbHV9TouOvmXZHOVOSryLNAgkGgPNRbQXMJfyG8V+s
	eQ5+VgMIQxK+3XAR72dfkMb25cghAqzlNDnvQqZ+xUljsQg7iyFKQylaelNVmnheeZjzTamSc1D
	jbJTq9CH6voodhmzi7MWAvYADEGDqQLSFI8mzf+HKOif8CNHVOAoVQQLJ3z4eNYeKjy7q4kRBxu
	2mPpRMSC3LVMs204iy0r00uE9BxpgTbMY/S9A0pl2Zm49yQM92ujIL7QfOZEBSgLpB4/0hE7MUC
	fcq/xTKrM30Gp+T4r4Ga33ci7yiAXpxvEGhZcqhGzcsZQ7pzVSJZpvOuO5M=
X-Received: by 2002:a05:6a00:408e:b0:8e3:b266:c75c with SMTP id d2e1a72fcca58-8f274dbb6cbmr15180092b3a.50.1798445427015;
        Mon, 28 Dec 2026 00:10:27 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm19529339b3a.30.2026.12.28.00.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:10:26 -0800 (PST)
From: l1za0.sec@gmail.com
To: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	martin.lau@linux.dev,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Cc: jordanrhee@google.com,
	nktgrg@google.com,
	maolson@google.com,
	eddiephillips@google.com,
	kees@kernel.org,
	jeroendb@google.com,
	pkaligineedi@google.com,
	willemb@google.com,
	liuhangbin@gmail.com,
	toke@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>
Subject: [PATCH v2 3/3] xdp: do not release the ZC buffer when a frame redirect fails
Date: Mon, 28 Dec 2026 16:09:26 +0800
Message-Id: <20261228080926.1415359-4-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261228080926.1415359-1-l1za0.sec@gmail.com>
References: <20261228080926.1415359-1-l1za0.sec@gmail.com>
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

From: Haocheng Yu <l1za0.sec@gmail.com>

When a zero-copy buffer is redirected to a devmap, a cpumap or a
map-less target, xdp_do_redirect() converts it with
xdp_convert_buff_to_frame(). For MEM_TYPE_XSK_BUFF_POOL this calls
xdp_convert_zc_to_xdp_frame(), which copies the packet into a new
PAGE_ORDER0 frame and releases the original XSK buffer before
__xdp_do_redirect_frame() runs. If the redirect then fails, for example
with -EOPNOTSUPP, -ENETDOWN, -EMSGSIZE, -EINVAL or -ENOMEM, nothing
frees the copied page and the driver releases the XSK buffer a second
time. The copy leaks for every zero-copy driver; a driver that releases
the buffer later can also return a buffer that has been reallocated in
the meantime.

Keep xdp_convert_zc_to_xdp_frame() releasing the buffer for its XDP_TX
users. Add __xdp_convert_zc_to_xdp_frame() with a release argument and
use it from xdp_do_redirect() to copy a zero-copy buffer without
releasing the original. Release the XSK buffer only after the copied
frame has been redirected successfully, and release the copy if the
redirect fails. This leaves the caller owning its receive buffer on
error, as for XSKMAP redirects. Other memory types keep using
xdp_convert_buff_to_frame() and their existing cleanup.

Fixes: e624d4ed4aa8 ("xdp: Extend xdp_redirect_map with broadcast support")
Fixes: d53ad5d8b218 ("xdp: Move conversion to xdp_frame out of map functions")
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 include/net/xdp.h |  2 ++
 net/core/filter.c | 23 +++++++++++++++++++++--
 net/core/xdp.c    | 19 +++++++++++++++++--
 3 files changed, 40 insertions(+), 4 deletions(-)

diff --git a/include/net/xdp.h b/include/net/xdp.h
index 07231adfb..918867d66 100644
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
index 4e1e1b710..7520eb34e 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4784,12 +4784,31 @@ int xdp_do_redirect(struct net_device *dev, struct xdp_buff *xdp,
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
+		 * On error, the XSK buffer is still owned and freed by the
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
index 1d679e8fd..0466b1d62 100644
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
2.51.0

