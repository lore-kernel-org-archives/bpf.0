Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496503;
	b=aURmQFQscsYAr5J+UmCWD6NlnTshRbawCVHyLfld5LVCJegFXtvd5MMMsyXLBmKxjjy/
	 qLgk+q4bWCQg/0vzBB9bU+0a1n7YIPjveuOMNMsXEBCZeA/Vo5gCkb//Q4pcfikUW76NF
	 iust4nYpo7jJrC5qjg6DSO02Nin+Q4VoSpQwEAVLdqNEfvMojMO0AcPBinC/IpblM3PWC
	 9BkFklR4CNV9zcVNPazl1tqYqsbg7KLn5Y8WmIjM6NTQsQJnQEhxpilx3NXD10D77DN0b
	 YO7HPpgy9wNUdwAxLEraEAvI0/kJqx460tXm0Xh+rwtHY81xmUBBzyaJ7blbOXO7PUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=41Eu0cnyaxFgKcJlbPSBa9TFLQdNpo8vUQ9qAuFcxhM=;
	b=YkCPIpAzW8iAiIoOVEf7maAjCeb56LNGZ19gzMVenskfULnzX7LejR3E2syEAquQZ3c2
	 8boGoHsr/1y5qB2T3zpXN5LugXf014JSeSIxuvBy82X5CHkSalQkLSDjGXp4ZGiT28kDi
	 AKun9v5z5x88+V3s9pA0ajd7ywoD5I/+CTc3TJ5Ph9FFuPx/9Z3K/zrXsqiC5UY/g9kuE
	 xg/jYxfTKP5bGobBzjC40qG2KF0mn4rTqzMl4HlS03kLPqPQMQJm04q3jGE96coFA3u0g
	 KJt9gsuB9UdjWcDaFkIyrfGI5PQmucFGax9yXxO4Lbs+5R70qI/drQP/A+iWsF3v21Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="C8mFf/I0";
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BEF606A681
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 18:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BEF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C8mFf/I0
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd77f53db5so986527a12.2
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 10:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796496502; x=1797101302; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=41Eu0cnyaxFgKcJlbPSBa9TFLQdNpo8vUQ9qAuFcxhM=;
        b=C8mFf/I0unWzDenRA0+BZugMU/bJt/CWWI8Q6gVf+t2255SMo2ypn5L8HUpb/RrLkn
         Pfqlo4gur7qpBfUMmlskCfAqhbSvVrFXFhoIvf7FcrgRnVXXRVP8qLwdvFOybaUra4N3
         5OpB/AnutjxFHURz+4uiS5mmIqYF7zmUCLl1GLyeceE1P7GWeveTz08XMWASBiMRF70D
         hDLjciyMuvpZCTwf4W3Qi5dYsIHHBd5PiIALDy/0/asH4ogYsBC8avB6anRiFdAzx9T2
         zIwC4de7b60hqSXmefHs5+cqVfsEQub8mPWKKmJkNcFQnH4qjY9/UVUuuTtVZFy6Prhg
         3I+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496502; x=1797101302;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=41Eu0cnyaxFgKcJlbPSBa9TFLQdNpo8vUQ9qAuFcxhM=;
        b=ZXZWN5+k0drQ3VQJ4Vf1pNHWSzTQzANDvl44R0iH082yOx5EBoUzyIGKdgYPJiXmkE
         y69nc/JVQt9bRTI9N9SwkkQW1+UiZ2QvixnNc/NMf5H/sga1UZEEEAVDHVniWYBs0tOc
         fdcxHZqxRejDtLUnlXwcdtJWCc0OT1tXZXvyj6qb7zSMl2usRPBrdZS/9qE6kKyb41gZ
         NxH90ODCHQ3zIQIe+ETEHjWs+RpOXeS4JSnDmxuzrSDAyW+R4CxntjXFHc92EE+7eqcM
         qil+FU8QWMtmGs0zhMyiIVPs252/wUyaFWwwYLIbnnYVt/ZyjnQpJlUL8WmbSGNy7E64
         ycfw==
X-Gm-Message-State: APuU4Z+0xPtxRIA1R8OYZjanmvulhSeDktQtwZq7vc9+GORjp+Hy9D9L
	Qn22THWEetNQvW4lHKR3sUM9U+cDH75Sv/H6T2gdHpjzWUCjTP/CHI5Xi0pNKD+m/ks+k9HxppY
	MQCsFo7T1usRzb5db5Mt7zO1glgqv8ui1+rDOiSIgZOef6k9X37nacqNRfwu2Z4KkrOc556xoaC
	eFRk7dhZyk1Aia6zSNJlstkAnRAmIecSRoySKwnm3uWQstzCTia70cgODnozILxyqv
X-Received: from pgjk13-n1.prod.google.com ([2002:a05:6a02:81cd:10b0:cc7:9d5b:c2ac])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:138f:b0:3f9:5c09:fc9b with SMTP id adf61e73a8af0-4156242fcdemr5673963637.54.1796496501937;
 Sat, 05 Dec 2026 10:48:21 -0800 (PST)
Date: Sat,  5 Dec 2026 18:48:20 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205184820.667739-1-zhenwenliang@google.com>
Subject: [PATCH bpf] bpf: Clear rb node owner with release in bpf_rbtree_remove
From: Zhenwen Liang <zhenwenliang@google.com>
To: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Kaitao Cheng <kaitao.cheng@linux.dev>, Kaitao Cheng <chengkaitao@kylinos.cn>, 
	Dave Marchevsky <davemarchevsky@fb.com>
Content-Type: text/plain; charset="UTF-8"

bpf_rbtree_remove() clears the node's links with RB_CLEAR_NODE() and
then sets node->owner to NULL with WRITE_ONCE(), which does not order
the two stores. On weakly ordered CPUs __bpf_rbtree_add() on another
tree can then see owner == NULL, link the node, and have the late
RB_CLEAR_NODE() store make the node its own parent, corrupting the tree.

This needs verifier-accepted programs that move a refcounted node
between two trees; the corruption is derived from the code and was not
reproduced on hardware. Use smp_store_release(), as bpf_rb_root_free()
does and as commit cb339ac61d72 ("bpf: refactor __bpf_list_del to take
list node pointer") did for __bpf_list_del().

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: c3c510ce431c ("bpf: Add 'owner' field to bpf_{list,rb}_node")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
Compile-tested only (arm64, W=1). In an arm64 build the two stores are
adjacent plain str instructions; smp_store_release() is a plain store
on x86, so only weakly ordered architectures pay for the change.

 kernel/bpf/helpers.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index cebf9d8..e042cd1 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -2784,7 +2784,8 @@ __bpf_kfunc struct bpf_rb_node *bpf_rbtree_remove(struct bpf_rb_root *root,
 
 	rb_erase_cached(n, r);
 	RB_CLEAR_NODE(n);
-	WRITE_ONCE(node_internal->owner, NULL);
+	/* Ensure __bpf_rbtree_add() sees the node as unlinked. */
+	smp_store_release(&node_internal->owner, NULL);
 	return (struct bpf_rb_node *)n;
 }
 
