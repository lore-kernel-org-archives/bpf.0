Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184959;
	b=LvEjAprda6stqnVrSNugbG1aj3uYBQrKcWihEYNgjnMxbP939RGk/8KAFG5HY8I+u8qB
	 Aqm09jbOUZ98Ssm8Vtc8sGjU9fezK3ssP6vqkkV2OGEjXq+uTI+v0PBms3SUJ5DPMSf/h
	 9+ynoMHEq22Gs+Wo6i32mpLRmC5ruH54YW3JiHArWb8b+tEhEYl9pRL7lV10bsm/e3m+Z
	 4F+bfIZWYzkX22zyr2gORweyvANfKry3YbUCnEhPJW2NDlRPmeAVohYvrWK3QHPS2Bp25
	 6dKScIZt0q5bz50pVinZYLaSpYGLEJXgSKP9Zyr4/QMwot+h0b4XLLYGbHYGfZoFuvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=8RrelaRy1iDiyIUqKPjDtcj7SsvqOqaL+oUNnnnlbWM=;
	b=JRS8+KFaEiVsK91/ceoTflq3E2ByKpBWCZ5U1UDWcqYhD16bCrWsBR1Cas34stG93hqw
	 7ZeZN0gUPTeaZmaZgtCcQ2FJ2yg8x3EQwBqXm34XvJXSB7zZ/yjj1Lg/QOcd9Rtxs3OBY
	 SVmvVu4YrW0qcV/wi2mkOn3DrzrkDxSEEVQTEapOlF3RfmMRSNUD5UIFoY/ONjCMjwsiK
	 +rz1KIv4pELrmxBxUg2hxL8YcXcx1s+EvP/usov/VfFHnMK683awGDSqGRw4f6nhl4WKZ
	 73Zs382TreMbkgugwSHCDdgl0QFoVaXAJ/Ujam+EGgkmk6of+Q+25KIo3tgUkN9oSXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWU5xE8o;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B07D606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 18:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B07D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWU5xE8o
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1a4443407so10991435ad.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 10:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797184959; x=1797789759; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8RrelaRy1iDiyIUqKPjDtcj7SsvqOqaL+oUNnnnlbWM=;
        b=KWU5xE8oanwqNXuU6PO1cfHZH3UV/ap0Z+MdWiwb7FaNHBrs3J9UaJfUmULrcBXVnk
         QdgYgbiAq5WsQ8q4TDk/39m1lHnCXL4LtA7aXITTSutEK2kdezZNFEnlD7JhMHJl1s+u
         jt3TeERxGp1jrSLXWHNh6k04dhQtpLuAavkZQ2H3jI6uTb/5Fs5w6FtpUSs+48pmocm9
         okTB2+bQAWti2UY2nr0nUm9SAtlkfAss4DzMeIwVZqnlRy2v4o2x1692srp16dKqkID2
         F3JSTtbHE+YQKOKCt5m33dRu3lr4jmtrljIdPSDZUE5UD10Q+Xe9vwzwdmKD+ZWrM7a7
         /qYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184959; x=1797789759;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8RrelaRy1iDiyIUqKPjDtcj7SsvqOqaL+oUNnnnlbWM=;
        b=JMeizFJYhjucKeB90cncG+3DEnpqQ5Jqhy1xG7+DUD4VLqeQMudEjyzoxBZjD3G3s4
         4vn3w/Av47gjkBT4YjN5fc1X9ot1zQpDbw8Qghj8WHQES0ByOh6bCXz1+/5oJZsMlCkC
         zDlzI4dwXYE8lJfmLw5/sSkafnw43tNcbexjEKfCbQyZmbLzlBCNcQblpi9ZRTOvJ+8k
         9iXti8HK9y/2Pp4sZD+jkwNNDwDCyT4MSaO20sydKgkNY8AHGj6hWehF6E6Eo/1bcxFc
         2ZegQWQd24eqPEynoUcIfW+rRyL51RIeTHnCETT00s8Tvl6NEOZA3iZiang/hO9xkaZ3
         rqsQ==
X-Forwarded-Encrypted: i=1; AL+hErHs9vI3QqzLqSsyiQKfB3ZwOW4e7MdGKae0S4E/qbiGWHmKSGvac5o33j9ULTAGE7v98Wo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ1cFGRSCj5JPNDQmEI6m4bUkuPuNnAnY+AYOBJwzNYy8Gfc1Z
	MS42IiixtpyPjk1t0GIod9ihue6a9qOOxTNME73fRDduOWwA5Hyq/0s4
X-Gm-Gg: AZFdTZdgu6eZhQqT9JXKMVSXPAs9Er5ts7tccsN9rO1ILDciPd4KaRQpjARBDFbP4Id
	bJOodCQS4FP6MGusyAC6S6sbDcw1LIsKBFLamlTKAMBb3ELBxcFk1W5AZJvNRx0oZcC3xBEiiG3
	WTDcFGh3DqQyZL2gXhR3dtJfcDoqk8wXk4ys0uEQIwXNCQXjMcfJrmt0acRJLxzU8eFyxIN9cha
	ptgfgsGiOaNiTIIfVFiB5JmpNXGLy75Jg6stCQeMB0YQGSdSS1aoaPcrJaADt5l4DcnPskIiHTo
	0hxSbIuFYXmWMIyl79Cd45d0yKks7bV7wo5W12IGK187CZWlk4WWZYwbe9yS6hAtGoTkLBzObmV
	qnPZ+BbH7+3qsygNu8onmTF4yPujF0p5sADy7F/pOQuGvMtbRm761YxuUdNGEZq421wq7fVk6vu
	NCFppdLiC6jSQt6huLOSwFvYI0Q1yR6WkRvkalc+/qIhnZKnaynFopUvmeiI7CWVhteEjvGhuSR
	lINK2vNIOJuOpnFymmNRyOigNkHD3Xd5IYzerYrWz1VKB3x9ODhwk0YcfSOjUKFBTeaEc3Tf9L7
	Sjn92a3qN/LPw7iL50K5SarwobGZiWxNp9BG/4gKfcJMTXNn4x05hQQBpygvi/E76ZqG2MgCLxO
	+SvCOrHpDTilFoqvJJXrQt4/LO6PkeBKJ+NhbSvm3El0Lu2qoYuzn8W0=
X-Received: by 2002:a17:903:1b46:b0:2f1:6bb:55e3 with SMTP id d9443c01a7336-2f4a94f0e7bmr33065495ad.46.1797184958491;
        Sun, 13 Dec 2026 10:02:38 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c058sm20519675ad.63.2026.12.13.10.02.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 10:02:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 18:02:37 +0000
Message-Id: <DNJSWBIYB2TT.2380X63HKL3JL@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <mfleming@cloudflare.com>
Subject: Re: [PATCH bpf-next] bpf: Free LPM trie nodes in a single traversal
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Roman Kvasnytskyi" <roman@kvasnytskyi.net>, <bpf@vger.kernel.org>
In-Reply-To: <20261213144023.2317395-1-roman@kvasnytskyi.net>
References: <20261213144023.2317395-1-roman@kvasnytskyi.net>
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

On Sun, Dec 13, 2026 at 06:40 AM Roman Kvasnytskyi <roman@kvasnytskyi.net> wrote:
> trie_free() starts at the root each time it looks for a leaf to
> free. This makes teardown quadratic in the worst case. For a single
> path covering all prefixes from /0 through /2048, it takes over two
> million node visits to free 2,049 nodes.

Not quite. A path has at most max_prefixlen + 1 nodes,
so it's O(n * depth). An IPv4 trie is at most 33 nodes deep.

> Only nodes with two children need to be revisited. Once we descend
> into the left subtree, we no longer need the pointer to it. Use
> child[0] to link these nodes into a stack of pending right subtrees.

No need for the stack.
Rotate the node to the right until it has no child[0]:

       node            next
       /  \            /  \
    next   C    ->    A   node
    /  \                  /  \
   A    B                B    C

Then free it and go to child[1].
Every rotation adds one node to the chain of child[1].
No node leaves that chain. So n nodes take less than n rotations.

That is up to 2n steps. The patch takes n steps plus one step
per node with two children. I expect kfree() to hide the difference.

Pls put it through the same benchmark:

diff --git a/kernel/bpf/lpm_trie.c b/kernel/bpf/lpm_trie.c
index 72084ac..70c30b1 100644
--- a/kernel/bpf/lpm_trie.c
+++ b/kernel/bpf/lpm_trie.c
@@ -620,42 +620,28 @@ free_out:
 static void trie_free(struct bpf_map *map)
 {
 	struct lpm_trie *trie = container_of(map, struct lpm_trie, map);
-	struct lpm_trie_node __rcu **slot;
-	struct lpm_trie_node *node;
-
-	/* Always start at the root and walk down to a node that has no
-	 * children. Then free that node, nullify its reference in the parent
-	 * and start over.
+	struct lpm_trie_node *node, *next;
+
+	/*
+	 * No bpf program may access the map, so change the trie and free the
+	 * nodes without waiting for an RCU GP.
+	 * Rotate the node to the right until it has no child[0]. Then free it
+	 * and go to child[1]. Every rotation adds one node to the chain of
+	 * child[1] and no node leaves it: n nodes take less than n rotations.
 	 */
-
-	for (;;) {
-		slot = &trie->root;
-
-		for (;;) {
-			node = rcu_dereference_protected(*slot, 1);
-			if (!node)
-				goto out;
-
-			if (rcu_access_pointer(node->child[0])) {
-				slot = &node->child[0];
-				continue;
-			}
-
-			if (rcu_access_pointer(node->child[1])) {
-				slot = &node->child[1];
-				continue;
-			}
-
-			/* No bpf program may access the map, so freeing the
-			 * node without waiting for the extra RCU GP.
-			 */
+	node = rcu_dereference_protected(trie->root, 1);
+	while (node) {
+		next = rcu_dereference_protected(node->child[0], 1);
+		if (next) {
+			node->child[0] = next->child[1];
+			RCU_INIT_POINTER(next->child[1], node);
+		} else {
+			next = rcu_dereference_protected(node->child[1], 1);
 			bpf_mem_cache_raw_free(node);
-			RCU_INIT_POINTER(*slot, NULL);
-			break;
 		}
+		node = next;
 	}

-out:
 	bpf_mem_alloc_destroy(&trie->ma);
 	bpf_map_area_free(trie);
 }

pw-bot: cr
