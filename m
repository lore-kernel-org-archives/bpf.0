Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201213;
	b=VMyJGx6Mu2u+gK71gQvKXIEuixLPCB70AM2IGCuv4RBTJmv0/vTUqJHvQu18xXGlI9rH
	 HSz4htkTX0SdWK7o3f+EqYBq0Sjaedm9ugbTIc6IcRxKJfBzdynnaG2raesjF0nFhfd2h
	 FDt8ZEfqNMqNQdJU7eyLoE8aw5vK1Nv97LOFuBokyCKnuH0ZHZh1bbzqXzNKndsrlws7r
	 QwEJDk1jr+MObWmL6CatmH+gQL9IdaTcrsYmLbwEr96bePgI4/G4XRw8D6uZsNZg0johq
	 k3wuw3q5ExW/avo2Xj1/MNhsptT6zN4Tb3v0LxegKGKtqHIRSOV9zyL7rTfHTNsV1RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tOLd/TfiomdHzHXGH3tazdQAK5xNTrtwGbg1NFz4KYw=;
	b=dk1hpwN3MiSioNmvV765Ol1or6dk+lfrXhtAqLKm0OeadcZ+Z0WgPqFCdk6QPu/7XcEc
	 HrjFNzoLlHllqCxSnOaWj5yJCitzYAGbJzPJPFT6/ZqMB4GalV9Y3WJzCV/vcef68PXbW
	 3Jd4NyaITMuymuEsRZ6uqReo8+HkYhgQ8xpFAm43AoagrnlfQJS9snuIp9LcgDzydoe+b
	 WCiauLFjzMRcRxubOag+uATaUKS2N3L/FePLRwLeRV28nqPxbk/8AcLw9CKWioz/WDO6D
	 ZwdbbpkWeotiu2b4T1T4x6Qf8NfeUFo/9BQzvG/lQkeILtK+1qDgvsxWB2tglOO0o6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZxJWRFA;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED19606A327
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED19606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZxJWRFA
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1307684a91.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201213; x=1797806013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tOLd/TfiomdHzHXGH3tazdQAK5xNTrtwGbg1NFz4KYw=;
        b=SZxJWRFAujBaEBrLD/CmrHN2Jq5J1G9Sr3Ow0W4QqDjI4Xkl4xvZjshsTzMHSxwoOd
         zf7CCw+yNpWIn8Dbne+MgKIjQuYxg+3Ew5p2y5j6he4A426tjKhHppzm/0Rq3qF3iuSk
         9HKrD0fHGnwXaJpD+5BN3JzUgTgEInXsxqqvo7YPKZiKJUqOy9lvB0Ucnv820N8YjrGO
         fpmm7GtGDd82hecRxIZ5pUN0pTKvWACML1h2dwdF1kkmKOA7hzCFZv7ldTs4Ffr9VFTi
         T28sLeHUYGGTrUmdDqeZepDg4HOcPC4A6M7tYMEwVqfwHPeizbgfamrpxL22empulH0Z
         sVmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201213; x=1797806013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOLd/TfiomdHzHXGH3tazdQAK5xNTrtwGbg1NFz4KYw=;
        b=To5KjjwEkRX7t5krFtP+QtksENe4y3yinKlmPvDtiICQyxBJ+nO1NEkpCGalB/1Ahf
         a6GoSzq2u4TeOktwhxgS+Frm89/hUB3qwNqoREt09ENBdQZ3OsUe4YRmsf7kmrr40WiF
         sEYHnuoqLDAtSszFJlQLBmWwIwW0lnCO/vCktRr4yfVhZxSNIlrjNFXgr9X3MDV/WBlE
         uKfLY5KAZuqjsBz4hSahX5k+MvaiVROk5D/99D0M1mLx13l4x0Zu99cJstmc5+ngwlnn
         QhfqM+i+VL80rk8wht6wfj/AVvJt9+2SpZr5uhRHr0mBccS7zoYu8tIFJ0wSJq55jdlr
         1OnA==
X-Gm-Message-State: AB4q+uH3rSWC6C4pVRoN+LTDmbIToDue+lCJ7a+a7VS6JEI7bTzgGoV7
	dWBwxyI0LG4wwNDyVjAuLQkgT5NmkxeNhtnvPCALYjGFIgx2wWz3bIIT2b+CoA==
X-Gm-Gg: AZFdTZdNe+/3/2dCDjpH0YcT5i/3cCzoLAlvksK0eWESHM3WzpvjSF0HBN4sKW8xc5k
	ppl1EyEJxWkE7f9b/HtXSpMiLI6LyYQkZVlRf8HbSQrsyChaIQLciekGNn8OQ21AV+v4UsNvtkl
	H/sTeAgVbPNToUAiNtyk1dw2duUoRQbTNGr2QwBFHhuEZtSywDW8FkrgZMI0T09gBjW5ySMEhV+
	r706cnvMcuH4w3oXd//WFlOrI2Mirn53RWyBxK2R41y28qEfz5PlLp6xG3BgVVrYTPvveKrUDvB
	pNh1+RcJwoCbhPczliYmGkklp0ta1Endds+p1/9NPCIdjD4k+ZDbBaMwo0qTJ4aUjThjGIkMZKA
	xzCcMeTNXOwbDpRCdv+fpu2e1ylyZfF+BDm9SURbRrgv4Fc5V2pSvxFnPlNSHJmX8brXaxx1zZe
	dAkY8aAYdcdu5Nqx7Ce3CRz7iSc8cQg6sZW/briddn7HARCpcweArRXhPkMSH1A9SBV7Y73oacl
	ksV/ylYH92jhW2Ij62vPJultTchHN097tImP5KxampAFwLi3CAbl+2UXHU+uKywVkxp7bUgXSvK
	hgQm47v5K1G5J9ZHo5Mvpx0UxswXuQEY4u5ZiD1EdLoqbUX/4bX4PyIUtQXOSwzLTvQ9nzi6vAk
	IC9P+fa2tUmah4k8nQEDmDx1eUx1ZmQr7jVon6/d5hqACCivGd9yNRO1an0TYgejQc5SDiVmGZh
	o=
X-Received: by 2002:a17:90a:c88f:b0:3ab:31e6:12fc with SMTP id 98e67ed59e1d1-3b8e9b8ebecmr3163505a91.0.1797201212760;
        Sun, 13 Dec 2026 14:33:32 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm8118529a91.1.2026.12.13.14.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:33:32 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 20/22] resolve_btfids: Untag filesystem transaction and writeback functions
Date: Sun, 13 Dec 2026 22:31:24 +0000
Message-ID: <20261213223126.3689016-21-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

A filesystem often cannot recover from a failure in a transaction or in
writeback:

  skip __btrfs_unlink_inode()  ->  a rename aborts the transaction
  skip run_delalloc_nocow()    ->  the folios stay locked

Untag f() if it has one of these parameters:

 - a btrfs, jbd2 or XFS transaction
 - a writeback context, such as struct writeback_control

Untag f() even if its errno goes to user space. If f() returns the errno
of a callee, untag that callee too:

  f(struct xfs_trans *tp)             <- untag
    +-> a callee not in a table       <- untag
    +-> a callback in a table         <- untag: xfs_bmbt_alloc_block()
    +-> a request handler in a table  <- keep the tag

The rule looks only at the parameter type. So it also matches an optional
transaction, as in xfs_readdir(), and an output parameter, as in
xfs_trans_alloc_icreate().

This removes 208 of 16567 tags on x86-64 with clang.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret_calls.c | 34 +++++++++++++++++++++---
 tools/bpf/resolve_btfids/fmodret_scan.h  |  1 +
 2 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve_btfids/fmodret_calls.c
index 54b30b9ce41c..ae569b432a0b 100644
--- a/tools/bpf/resolve_btfids/fmodret_calls.c
+++ b/tools/bpf/resolve_btfids/fmodret_calls.c
@@ -14,7 +14,7 @@
  *	return err;
  *
  * What holds for a function holds for each callee whose error it returns, unless the
- * callee is in a table.
+ * callee is in a table. Only check_fs_commit() follows tables.
  *
  * This is a heuristic. It prunes a call which is a best effort as well. It does not
  * see a caller in another image, or one which tests the result and then goes on.
@@ -47,6 +47,7 @@ struct prune_ctx {
 	const char *reason;
 	int error;	/* positive, or ALL_ERRNOS */
 	bool skip_user_visible;
+	bool follow_tables;	/* of the functions in tables, skip only the request handlers */
 	bool verbose;
 };
 
@@ -82,6 +83,12 @@ static const char *const teardown_tokens[] = {
 /* A callback that runs on close() takes one of these. Its error does not go to user space */
 static const char *const release_types[] = { "inode", "socket", "rdma_remove_reason", NULL };
 
+/* An error in a transaction may abort the filesystem, one in writeback may lose data */
+static const char *const fs_commit_types[] = {
+	"btrfs_trans_handle", "handle_t", "xfs_trans", "xfs_trans_t",
+	"writeback_control", "iomap_writepage_ctx", NULL
+};
+
 /* Possible targets of indirect calls, keyed by proto_hash */
 static DEFINE_HASHTABLE(callbacks, 12);
 
@@ -269,7 +276,8 @@ static void prune_callee(const struct prune_ctx *ctx, const struct call_site *ca
 	 * options and netlink. Do not give one up for a distant user in the kernel,
 	 * or an error of one because a caller compares with it.
 	 */
-	if (f->fptr_mask && (call != ctx->call || ctx->error != ALL_ERRNOS))
+	if (f->fptr_mask && (call != ctx->call || ctx->error != ALL_ERRNOS) &&
+	    (!ctx->follow_tables || f->request_handler))
 		return;
 	if (ctx->skip_user_visible && f->user_visible)
 		return;
@@ -418,6 +426,19 @@ static bool returns_unsigned(const struct btf *btf, const struct func *f)
 	return t && btf_is_int(t) && !(btf_int_encoding(t) & BTF_INT_SIGNED);
 }
 
+/* This holds for a user_visible function too: returning the error does not undo an abort */
+static void check_fs_commit(const struct btf *btf, struct func *f, bool verbose)
+{
+	const struct call_site self_call = { .callee = f };
+	const struct prune_ctx ctx = {
+		.caller = f, .call = &self_call, .reason = "fs_commit", .follow_tables = true,
+		.verbose = verbose
+	};
+
+	if (has_param_type(btf, f, fs_commit_types))
+		prune_call_targets(&ctx, &self_call);
+}
+
 /* F runs a request of user space. Follow the direct calls whose error it returns */
 static void mark_user_visible(struct func *f)
 {
@@ -470,13 +491,18 @@ void prune_errnos(const struct scan *s, bool verbose)
 	u32 i;
 
 	find_callbacks(s);
+	for_each_func(s, f)
+		f->request_handler = !fnmatch("__*_sys_*", f->sym->name, 0) ||
+				     has_param_type(s->btf, f, request_types);
+	/* Must be first: only it follows tables, and prune_callee() visits a function once */
+	for_each_func(s, f)
+		check_fs_commit(s->btf, f, verbose);
 	for_each_func(s, f)
 		for (i = 0; i < f->nr_calls; i++)
 			check_call_site(f, &f->calls[i], verbose);
 	apply_deny_list(s, verbose);
 	for_each_func(s, f)
-		if (!fnmatch("__*_sys_*", f->sym->name, 0) ||
-		    has_param_type(s->btf, f, request_types))
+		if (f->request_handler)
 			mark_user_visible(f);
 	/* Must be last: it stops at user_visible, and prune_callee() visits a function once */
 	for_each_func(s, f)
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.h b/tools/bpf/resolve_btfids/fmodret_scan.h
index 366c72cf7488..6c184ae7fbad 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.h
+++ b/tools/bpf/resolve_btfids/fmodret_scan.h
@@ -30,6 +30,7 @@ struct func {
 	u32 nr_calls;
 	DECLARE_BITMAP(pruned, TEXT_NR_ERRNOS);
 	bool has_direct_caller;
+	bool request_handler;	/* It is a syscall, or takes one of request_types[] */
 	bool user_visible;	/* Its error goes to user space, see mark_user_visible() */
 	u64 proto_hash;
 	struct hlist_node node;
-- 
2.55.0

