Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527230;
	b=qA1AYBq1Q3efSW7i1yNKaKrizKw8vrtnlGmtRaZR90it/46+XLnHoJ/nnITa5I+hcR5B
	 +gCf0VJiHvJaUZTscNSroT+JWpXcl8BmBUxROW9epWAkY9w6YxXhHBg8MuiRex3n2eZ81
	 whBJQeZ0SUxjQ+ipsVG4BqLD2+2h+IyttDdpXfO8vlxyPhRKzYwSurrUCKP7CM32M38sg
	 fGzBjM/QFtPeMlo7JSG38dagQrxgZvgBskL5GTpTy9zHcG2elgw+Tav8btdZ7k3npqOUu
	 eoHMNOxN9Te5It6o7iJHESsLr5o9+D9VcC0wYq13k2Mv8BR8tPmbn2SIhU8OEEr2JaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=nqlkKti3osoi7nkAFSV5Q1qCTc9tDdeyL4qR3lXJvA8=;
	b=p6oeBL8RNOrkHNfZHqZYJQU+LCxemQmz2dnk20d/j2r4Ca9kjJtqRaHym0jiJIyyhxpu
	 Vr3F0dd3D8WQhMFVZJ1poxUkaUpOJc7KViJSOTZbprQ2jb4jrvMfmM77Wjs/eaQ1wzSoX
	 O6hYMJfgBp9NhxSVNQQ4IpyQfxLWXKut+4CPBxd4sR4+J1i6kFgU0I3JPeXJHXFKap/rH
	 7wfH3BNTtOEX4WVXXQoHSw7IdwxD5RC+aAR7p8nEDVxSlTfKvmnPwgCEcTddRdDCr/4a5
	 +2yOBjPQsimqGJt9s/lgId5w/EL3+/Hx9vRDv5r0GiZ5Jo3wJxME36o6zoiIEP6inEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVFGEhzr;
	arc=none smtp.remote-ip=74.125.230.193
Received: from mail-qk2-f1.google.com (mail-qk2-f1.google.com [74.125.230.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00ED4606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00ED4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVFGEhzr
Received: by mail-qk2-f1.google.com with SMTP id d75a77b69052e-55eac4ac84dso8894851cf.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527229; x=1798132029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqlkKti3osoi7nkAFSV5Q1qCTc9tDdeyL4qR3lXJvA8=;
        b=QVFGEhzr0U0+dpzkrgM9bg6vuMEppIVPls6Bl3qkHRuc0R12gzZwBLbsRltlUuM0B5
         2BZSTyNtTwqScOMMM2rEMzhfctyFwcwFzU8KeCftwWrEcjX8XFP1DbuEMytbMBoVzjXT
         O2he8TwfndZch28DHRtGNiuzcqzL7V0rbUTovNUBlU8DKwutLld+R/d/nsiu/amVcalD
         ezofYgOB833TTmEgUeM1W4kk2jacqow8VkEVu0tqREW07raXrvtY7E8/aoghCzVy44jm
         jkLjktfLFH608DbXpT6zxiDC/A6gbLXfZ9s/byci1FiU2NUuIIue2wBQH4LQY4u5BuRF
         4rlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527229; x=1798132029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nqlkKti3osoi7nkAFSV5Q1qCTc9tDdeyL4qR3lXJvA8=;
        b=DSPO9HK5jWP59gcMuIu38l6R0SRFEwW6j29g/niiNhbnGdP/gZmcp3KLcgnqrD5e7h
         9EIQfeWGFQiNMtPeNN7PesVBVE2VJwExQONSfcNGLXGa/FBc6ruaMaKxxMIfAfmX/got
         x2Jss9Y1X9CukXOBfPp1C9C6TS7rN2ncEvRhoL9BkJ7MCBnj7ZED8s0nuKvNQ5FbR50w
         uWQ4ZyRnDXOGlHCfjGthNiaq1EtdUnWXYA5MQfGTKG8zLAIui2fFeHbxtDFvr/oO1IZI
         jCzRBKdeBIGcBZbSnoNsL5achKAHzdT9p+JPtUy0i26zE0lXfC6a3tM4KjVADvyxJYMo
         x1wA==
X-Gm-Message-State: AB4q+uFyoaHif/7mE/MsYm30vVp3HsQBocb5ozX7D6jvHysoWJsehbt1
	arX6ssbTf7XnPQkclEyR7mzUEopzsja3wEu60DuN4XGBMBUXWWew3e3Bi9GOhwLVTPU=
X-Gm-Gg: AZFdTZf+xOPEQrSNYYv0hyJmaN3o0FRpY5+/9pelR9JvwuFz1hs9i+ZUQXYWKYU7yYD
	zDaTtR4tK8t0S1KHQSu8wjJMtag1yM2ozZD2ya29DzraSONY0o9cfz5+ivHt7sdUvNQX9EtWvx5
	B/C7bsQ30VC3/9uDGtCBGv6btlmFfQ3joQKopXmxP/0+WbRd1LIsMMR6ucITpbLuffy4mveGrv6
	oYn9wZP+13O0LnqxzCsKfF+Qd5xj4SPbvPhnNNu8+3EFrb+GJdsQWnNOkOjE1AZ2amwjojyPEye
	PLlVw0OQG7Q4HRXpso7aYRJ3O02MKJfV7iq/P0rPlwaxemUiKfROIvT8sRA6zG1vnH4ruCqGsa9
	7YesONcAcYVUwJOconbdJb4R4+vhzjlIjDfyurDH8ejocs2YpLZNOj/SG7iN2l+qmR+R1NxiRh/
	Ov3TZHdfWtgPjSPMta8SQUFYyr3Owm1j9mcIdfKjwgezadhcFDlQHYOnO78kgnRll6XSDl9lUeS
	WMlAKKtqbJPx5NUAhHtzpVcGpht9G7ulI5hKiOcqz6RS3yLX1waWiIows74Ev1If+IZL1PZSJwt
	EMZlRCz01gxcefX1jE9ZLhRdifsUIKNiKAlJKMJtyWwsS2QiYlJAq+2eosbkswBW6IGO0HWZmIu
	bxniqO+ud/RJaLE71GgTpyzifuWjbDYRf84qEvJQJQPfltZQ5JJ68uCNiWA==
X-Received: by 2002:a05:622a:5597:b0:560:261f:404c with SMTP id d75a77b69052e-56050b2ce9emr42700221cf.54.1797527228874;
        Thu, 17 Dec 2026 09:07:08 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:48::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e3fsm48872211cf.20.2026.12.17.09.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:08 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 14/36] bpf: Factor out the fault lookup of an arena's kernel range
Date: Thu, 17 Dec 2026 18:06:16 +0100
Message-ID: <7577780be212831c820be6d6ab41b1f145aee7dd.1797527075.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4830; h=from:subject:message-id; bh=X2afhV4AhSR52pzIyDdaf7eSkMAKIiBIr4ymeVSkkX8=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTC0p+f7hNYsOnF5z4YzJvOrOe4t+iXTozFZvOmm+u0fv zGq9jlIWBjEuBlkxRZaS//uYjE9U/g60XcYNM4eVCWQIAxenAEzEpofhv+ve2h3MDVGai1mN/a/YTd Esfdo0K/dFgU3XrUnmwk1nVBgZDu775X3PcGrs9Sq+ool5XuuezvgoMPWQeMLWboPJp/Q3cAIA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The arena page fault handler finds the arena of a faulting address in a
latch tree, which arena_map_alloc() and arena_map_free() update
directly. Wrap the three operations in arena_publish(), arena_unpublish()
and arena_find(), so that a map can register more than one kernel range.
arena_unpublish() also waits for queued frees, as arena_map_free() did.
Say in arena_map_destroy() what makes the teardown walk safe. No
functional change.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arena.c | 63 ++++++++++++++++++++++++++++++----------------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 1876de066a50..93bbb2faf3ab 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -201,6 +201,36 @@ static int arena_base_init(struct arena_base *base, u32 count)
 	return range_tree_set(&base->rt, 0, count);
 }
 
+/* Let the arena page fault handler find the kernel range with arena_find(). */
+static void arena_publish(struct arena_base *base)
+{
+	guard(spinlock)(&arena_tree_lock);
+	latch_tree_insert(&base->tnode, &arena_tree, &arena_tree_ops);
+}
+
+/*
+ * Hide the range from arena_find() and wait for queued frees. The caller must
+ * wait for RCU readers before it tears the range down.
+ */
+static void arena_unpublish(struct arena_base *base)
+{
+	spin_lock(&arena_tree_lock);
+	latch_tree_erase(&base->tnode, &arena_tree, &arena_tree_ops);
+	spin_unlock(&arena_tree_lock);
+
+	irq_work_sync(&base->free_irq);
+	flush_work(&base->free_work);
+}
+
+/* Called under RCU, including from the arena page fault handler. */
+static struct arena_base *arena_find(unsigned long addr)
+{
+	struct latch_tree_node *node;
+
+	node = latch_tree_find((void *)addr, &arena_tree, &arena_tree_ops);
+	return node ? container_of(node, struct arena_base, tnode) : NULL;
+}
+
 static long arena_map_peek_elem(struct bpf_map *map, void *value)
 {
 	return -EOPNOTSUPP;
@@ -424,9 +454,7 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 	if (err)
 		goto err_destroy_rt;
 
-	spin_lock(&arena_tree_lock);
-	latch_tree_insert(&arena->raw.tnode, &arena_tree, &arena_tree_ops);
-	spin_unlock(&arena_tree_lock);
+	arena_publish(&arena->raw);
 
 	return &arena->map;
 
@@ -474,10 +502,8 @@ static void arena_map_destroy(struct work_struct *work)
 					     destroy_work);
 
 	/*
-	 * free_vm_area() calls remove_vm_area() that calls free_unmap_vmap_area().
-	 * It unmaps everything from vmalloc area and clears pgtables.
-	 * Call apply_to_existing_page_range() first to find populated ptes and
-	 * free those pages.
+	 * Fault handlers that found the arena before arena_unpublish() have
+	 * finished. Free the data pages before free_vm_area() clears their PTEs.
 	 */
 	apply_to_existing_page_range(&init_mm, arena->raw.start, arena->raw.end - arena->raw.start,
 				     existing_page_cb, &arena->raw);
@@ -501,13 +527,7 @@ static void arena_map_free(struct bpf_map *map)
 	if (WARN_ON_ONCE(!list_empty(&arena->vma_list)))
 		return;
 
-	spin_lock(&arena_tree_lock);
-	latch_tree_erase(&arena->raw.tnode, &arena_tree, &arena_tree_ops);
-	spin_unlock(&arena_tree_lock);
-
-	/* Ensure no pending deferred frees */
-	irq_work_sync(&arena->raw.free_irq);
-	flush_work(&arena->raw.free_work);
+	arena_unpublish(&arena->raw);
 
 	INIT_RCU_WORK(&arena->destroy_work, arena_map_destroy);
 	queue_rcu_work(system_dfl_wq, &arena->destroy_work);
@@ -1446,7 +1466,7 @@ bool bpf_arena_handle_page_fault(unsigned long addr, bool is_write, unsigned lon
 {
 	static DEFINE_RATELIMIT_STATE(rs, DEFAULT_RATELIMIT_INTERVAL,
 				     DEFAULT_RATELIMIT_BURST);
-	struct latch_tree_node *node;
+	struct arena_base *base;
 	struct bpf_arena *arena;
 	struct bpf_prog *prog;
 	unsigned long kbase;
@@ -1461,16 +1481,17 @@ bool bpf_arena_handle_page_fault(unsigned long addr, bool is_write, unsigned lon
 	rcu_read_lock();
 	prog = bpf_prog_find_from_stack();
 	arena = prog ? prog->aux->arena : NULL;
-	if (!arena || arena_tree_comp((void *)page_addr, &arena->raw.tnode)) {
-		node = latch_tree_find((void *)page_addr, &arena_tree, &arena_tree_ops);
-		if (!node)
+	base = arena ? &arena->raw : NULL;
+	if (!base || arena_tree_comp((void *)page_addr, &base->tnode)) {
+		base = arena_find(page_addr);
+		if (!base)
 			goto out;
-		arena = container_of(node, struct arena_base, tnode)->arena;
 	}
-	kbase = bpf_arena_get_kern_vm_start(arena);
+	arena = base->arena;
+	kbase = base->start;
 
 	apply_to_page_range(&init_mm, page_addr, PAGE_SIZE,
-			    apply_range_set_scratch_cb, arena->raw.scratch_page);
+			    apply_range_set_scratch_cb, base->scratch_page);
 	flush_vmap_cache(page_addr, PAGE_SIZE);
 
 	/*
-- 
2.53.1-Meta

