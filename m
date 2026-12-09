Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850418;
	b=A7IDPooynIDGA1ttk7BMFsaNnV3OHM5lqEjQIOEBBH75MBHTV//ZEFOuW8ge+pJb94Jt
	 YQgxGzP5cx6363Y2ai+PikSyWoFklWGxw2cVTLnM82vwHpm2GR1LblZ/NuEQEfaf7q77Z
	 wX4uVMXHHpzY89D0T4l80Y7ELJb/l1K1V39sPYci07PTs50EM3RtK2o43jwD5Shqdf6md
	 eD9+/QLj3lG5wVXSWWrHJxxLKZknnMNMSHYDa+HYFMeW3krgEz68fHra80zMGfRw6vcjy
	 i6H1Vf0u3V33SrB0DeUKkJ4JhVu78oXH2+kLSU/7tl8jeap7xzKS46Jr718Mg1JN4+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vOTHhWLKF8ZGYxSWb33+VD1sfC57cpNhGIVC5+Qv7to=;
	b=48TxBoGgEWtVlXWqugtkUVUgOs2cXa4wLm3qSMhaY6zW3Cbm5rLhqjbVczcqfYhvh8Qm
	 xJwLBlvQjRBbHTw/6EPpc6/D+N2Oy+yTSgWOvLLvETi+LZROY997sxENO1v1YS22GslVz
	 Vu9wWv5766XrwaJnFT9BoSyNjctKJkpx5H+30V4VecRtEaItmFDarTQVqqUImQe88hjLf
	 ug+M8oMI7sGzaC0Y1PtSFw8mHP1qrqY7u9KfVmVnXJu1CfiZk/Tak760+9rK3AabhbLZy
	 nbrw5/1M+n8zMh+d3PlYD8wSsXIP0AGNORB86lHwAEXJGkMFuvAR5JqdyplMGl9ecEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=ZaUXKJdX;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1F3606A325
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 21:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=ZaUXKJdX
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce16016c6faso794514a12.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 13:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1796850418; x=1797455218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOTHhWLKF8ZGYxSWb33+VD1sfC57cpNhGIVC5+Qv7to=;
        b=ZaUXKJdXAEBaT+NJkFdvjBuQIHMmtxq+soJKFaX+PmLUtOzQRl70dw6B6yj0G8q7k+
         Tqq4IREQ2aAuOnzK/ReLOH09DtIORlEh0MCBSJtPf2VAWH1r98fdaceLXwM8gWW+zfsx
         vV6yoHsuHy/BrN772Z5Nb4FNgEyvMURkklZ/BgDuazPx0n+xpYv4npBOGkDy0JPThhyM
         SMN6KGErgMbDOGyfXjsExLAvK8/qWlmOQCpphvSthR8UDpA+adg1HCWoAA/p/ViXpKQK
         BJPpb7duA3aSkJyTJasl3VX4PSdvAORFgNbUETNHGZzhWp4gfHdZnnMK/750IqcDnXMa
         TVGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850418; x=1797455218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vOTHhWLKF8ZGYxSWb33+VD1sfC57cpNhGIVC5+Qv7to=;
        b=EsMDw1HI1P1yTszQBu4bDGt5TszCxnUhjdlh/nMcl5eeSfBZY+FucgLHNZPbvuxEXT
         +fTqYkMEEdMtyK2LdP1Kzr/kc2WK5qOqr7ia1rkcLpHCbu/6r60nK8rviR5k6oSGZvNC
         4wHCzQhotbEilv6WauBCKbtN84ckbkyTv7921Apv7mCaRlKdvfkCYYxyGQWi9N4oAXar
         j+WAULChxntenXTAhUxnm9VJxQrXrLp7cTyFsVKUcEUY0vB0WY7/eKeSitgX4VDhqMQI
         SUEuEBYBculRKAtieKI1JI2OlYmXC9p6rgGOiBSlwsc5D6zaz4olS94+meb/vCMf7uMb
         ANjw==
X-Gm-Message-State: AB4q+uGBP3hWE1JfzEix2VM4gh5deT4dL3wg9MYKe1Sna/NMYIaeXk9g
	b+a6vVy3jxVpywfk6bCekA7ozuBtHeJ0qnCTBPDzfT2OQqnhxeS8smzFJ0W00D4W0mm5rLRIX03
	hTvCuT6Y=
X-Gm-Gg: AZFdTZdm3M2TQuIr7RhCnkVSyer0eaBreYJ1Yk7UrZwdLKUQg80OplgLCnTiaPRJ9/j
	hvG0Fa+HeBtMirIyADBXbP0uaUABMXvg8Tf03amkyX3eZluCpnHsLAWTiAdCyTAb8IkAXkE5smE
	YH64lLsSWg9hQIiQJzx2EIqGa/Cq1/e99tiwAgEeaDDgq0dA6QGXU0DxlUhc9wwps2RqzMv7Bk6
	+vI1fizcxZlFVVdTnypzH4SjVi6K8bRPLqx7c0rsN2ENcr4dBByiFKR5nvOEvdeQ6sBgbfCIlQ5
	RKCL/IWr62Xzi+duZzIcvuO7AghMyhYxvkmZ0WUxzC/x1KANr8ubCDnw+x0JmYES7Jor+nGMfUd
	UFaiWep+i0OMeYgvSgB8FdIe8c8LOvnQeZB4iR/5opoVHamu6Rj0Lxs7M9GJJCyt7br7jy+n9bL
	22pscz+xIZdr3KJKhtF2/OgbSvODQgcyx3Ah2DJW8yA3UrJ8G91/czUzKsc06q25ZWQeEnCySAt
	7op81DXVzTpqfbvy8q9B200zoCnPqgcJZi34Q9v8xKAmkQcJq3GLhtLk3hJirc2xoyv8fl0JSpA
	TnWhn08MOopwbmWo8iKOGFXsfGcWkHe0zwrg9N8gvjzWKsJwjgxlldG7DFQszHMoFb2NFfx8t+l
	ioJ0dkvi0CQHt8inlHyr+9sOcMoU=
X-Received: by 2002:a17:90b:5188:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b86f08fbbcmr4446249a91.0.1796850417720;
        Wed, 09 Dec 2026 13:06:57 -0800 (PST)
Received: from alpine05.ht.home (107-190-31-93.cpe.teksavvy.com. [107.190.31.93])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05289f6sm173105a91.3.2026.12.09.13.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:06:57 -0800 (PST)
From: Emil Tsalapatis <emil@etsalapatis.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	daniel@iogearbox.net,
	peterz@infradead.org,
	linux-kernel@vger.kernel.org,
	Emil Tsalapatis <emil@etsalapatis.com>
Subject: [PATCH bpf-next 1/2] rbtree_latch: Add lower-bound lookup
Date: Wed,  9 Dec 2026 21:06:52 +0000
Message-ID: <20261209210653.7460-2-emil@etsalapatis.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261209210653.7460-1-emil@etsalapatis.com>
References: <20261209210653.7460-1-emil@etsalapatis.com>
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

Key-ordered enumeration needs to find the next node even when the
search key falls in a gap.

Add latch_tree_find_ge() to find the smallest key at or above the
requested key using the existing latch retry protocol.

Signed-off-by: Emil Tsalapatis <emil@etsalapatis.com>
---
 include/linux/rbtree_latch.h | 43 ++++++++++++++++++++++++++++++------
 1 file changed, 36 insertions(+), 7 deletions(-)

diff --git a/include/linux/rbtree_latch.h b/include/linux/rbtree_latch.h
index b55a3a01bc8a..fcc48776a5a9 100644
--- a/include/linux/rbtree_latch.h
+++ b/include/linux/rbtree_latch.h
@@ -104,25 +104,28 @@ __lt_erase(struct latch_tree_node *ltn, struct latch_tree_root *ltr, int idx)
 
 static __always_inline struct latch_tree_node *
 __lt_find(void *key, struct latch_tree_root *ltr, int idx,
-	  int (*comp)(void *key, struct latch_tree_node *node))
+	  int (*comp)(void *key, struct latch_tree_node *node), bool lower_bound)
 {
 	struct rb_node *node = rcu_dereference_raw(ltr->tree[idx].rb_node);
-	struct latch_tree_node *ltn;
+	struct latch_tree_node *ltn, *best = NULL;
 	int c;
 
 	while (node) {
 		ltn = __lt_from_rb(node, idx);
 		c = comp(key, ltn);
 
-		if (c < 0)
+		if (c < 0) {
+			if (lower_bound)
+				best = ltn;
 			node = rcu_dereference_raw(node->rb_left);
-		else if (c > 0)
+		} else if (c > 0) {
 			node = rcu_dereference_raw(node->rb_right);
-		else
+		} else {
 			return ltn;
+		}
 	}
 
-	return NULL;
+	return best;
 }
 
 /**
@@ -207,7 +210,33 @@ latch_tree_find(void *key, struct latch_tree_root *root,
 
 	do {
 		seq = read_seqcount_latch(&root->seq);
-		node = __lt_find(key, root, seq & 1, ops->comp);
+		node = __lt_find(key, root, seq & 1, ops->comp, false);
+	} while (read_seqcount_latch_retry(&root->seq, seq));
+
+	return node;
+}
+
+/**
+ * latch_tree_find_ge() - find the first node at or after @key
+ * @key: lower bound for the search
+ * @root: trees to search
+ * @ops: operators defining the node order
+ *
+ * The caller must hold the appropriate RCU read lock.
+ *
+ * Return: The first exact match on the search path. If @key is absent,
+ * return the first greater node in tree order, or NULL if there is none.
+ */
+static __always_inline struct latch_tree_node *
+latch_tree_find_ge(void *key, struct latch_tree_root *root,
+		   const struct latch_tree_ops *ops)
+{
+	struct latch_tree_node *node;
+	unsigned int seq;
+
+	do {
+		seq = read_seqcount_latch(&root->seq);
+		node = __lt_find(key, root, seq & 1, ops->comp, true);
 	} while (read_seqcount_latch_retry(&root->seq, seq));
 
 	return node;
-- 
2.54.1

