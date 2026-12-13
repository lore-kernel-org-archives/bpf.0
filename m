Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201190;
	b=HALQR1vYPLjqkzsMqfRE9dciHqd6WgdeCyJ+TplSthQYqZ0Yg3qcL8lKldi8xnBxXgrl
	 NkARQQUVRhgEbpXIb7fEk398NHSBJv2BIc+Tj/gHusRW/TFS/v32WugNi0lWkoU1N5e1j
	 QcBtd5RokWcJK5p4krbv0xozDGOSlNWAyBIBKyAq4eR2OGM1krYppcDHpuUSN1o0bEs15
	 oN0ks+hYX9rsK6tTIxVg/9bQjImtcel4PAeoHPmSjx4VFa/EPQBtPHqjoMHnj2bCe+AaT
	 RJCO/S3xlFQYNYvASQ14Moc16mctN45TlrXq6b9EErCbTXbcJBQTJN9p804yT6tHINA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4ME4J41bvONyb/DlRLNDfOuPzHyDuojJpYyUryJMAzg=;
	b=k6Mfnh1f2TZlXIYWfdMvB00sAxWB+QXilZo4K5/Al0pkNyl60COxrZ3aOaBP/2r/fTiy
	 W/xYDU75GCx7D8XMmKmpUwAsVGiNfzOIkzq1RSzGOqYD/JYaVA8JiZIr1516HzdFx9bwB
	 VwdSULE88SCTPE9YkPKMPUxi+TVYhWThwd2zU0Yxc2XrUppK8eSHtEoH7bLYnHbAiFf+1
	 N4e+UihSTztMsfVT6aYAgLuNADDyVL5rKpWQsHLaM35UZOXz79cIkI8I3k6ndSr+qLlDQ
	 5JsGQy/W/ey6LJoQ56MdV3Ojy+mJ6tw90alLTXUKn8BL5jVNEe5WlYydv1X4GTx4d0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDB8+BJm;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1544C606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1544C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDB8+BJm
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2009618b3a.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201189; x=1797805989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ME4J41bvONyb/DlRLNDfOuPzHyDuojJpYyUryJMAzg=;
        b=UDB8+BJm8qQlIvGzKAzndLhN4U9qTUzrWUp60Dj8KF8sTJoeTT542acEFmuDtsk00S
         r1Q+n98cWDpzk/ELzZ4kUcr+j7LkOy6ejVXYxQfgEF0rxOaSdbS2yDVEplQg17Yx1mAG
         sO+tTu+me5Fe+r9r5q/Fjsj2i2i2cI/HKc+KU6HDfDUB+OLQ/rQ7C9MPt4LGHiQ0RiD0
         9qqQ233JjFJ+zhkjZ6Qg/5sZCxyy3YxlE9fkllolQ4Lhf1zuNyMvy7ld0lSBrxoRCCIQ
         dzMYLAloyXuRfsevYBkcGSSN2KxYRODj6NItoJFAxeHS5VJV4RD4QhRmPmpVnx0aslQ6
         QR/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201189; x=1797805989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ME4J41bvONyb/DlRLNDfOuPzHyDuojJpYyUryJMAzg=;
        b=LZq8jhUvCbxQwKm3wIChVFKdqjNLEnxodqcS59dJtsxjoYNs/+fWmLABo2H/X/zZaY
         9rkF3goLALv5X0CYFs7bO72a6/29Rcnj+nv3lFFmlrUlEsRzAehrQTVxcBmo1jldYJGl
         Q939TEa09AiRF3XRpCflhyxYTSEdE/jcEnKC0nKUbnFZyHZKoz0WqCpmNR4cSDZWr7Sh
         1wcbISF5tyIbAqUG0xEyNg6pokZHULqbuw0kKEddRPdUPzWdaUVuiBuFUQVcqBUa436o
         7HwZ1sgtsdZa5vP4rRz/JfpNltHNTFIaSjms8ukYtr3m+uQn+PyBLNfDo/mbwtwoSdX8
         jefg==
X-Gm-Message-State: AB4q+uFg6tUqTksLKHGFucAn+hooWKFFFQLazoabK174iObgN40J/sSs
	U7GlsO+b/64jmc43jm5XrivdF2W5omEJanXG6l+tGkZOIUTrPaI4ESVSIKMVzw==
X-Gm-Gg: AZFdTZdYaxfsZk/jgm6wU+3zrfSlyKpW8DWjPyUquEdkrBQu3k+x5nDVejW7cV4RTBr
	eM3EF0EjMuloF1LfPUUQsIcvRKxQ5mxH/VjrtosJnIPHGwVK99jACweQ8Ieq37g1Oo70oLzqj6A
	neN2wXtss6hUKKGK00CkrriqcoBU4LSzv5jD2uV29JX+j+vR6WTfnOcdJiYYfMprFE65i5iBZFR
	BWLJlKbxeC9m1NDtDPN4GkH9ExRyA/NQ4FMzseqs5Op5Pq1QxEL23c/MzQTHHKtVAVDlPun1lwZ
	ItLcyvlZ9QYoRQkksEpX52XgqVYWZlqJ6XaX+Kd1NMITIr5Nw98bb8JVsPd3jr6DfTFjL7ik8GC
	wGRrFbr/UURnV/EOWw5W65VHy6UCRIB953EBPnl/N2RmHCv2Kx3k5lJhv76Q4wGkTlwVOL9J/lW
	9uu1NTe5wj1+hXJtR7/WLTTM1rjV46BERK82C58U8olQKAMHX5ik9GmdP8aCkHnNjIKrfDAH9gD
	R+qasvWMGgeh/o0O9b4aJbdNVm0d7XjrBvbyJflf+cuEutQbzcWknbquesnBA6ipFnuNZE5lvb/
	dyDcEUIXuzE8TVixSh7Y6qsHn4K2HOSrtGre18Z7GHA+dnbLL+v29V1FtkMJv4MVib29cb9gs8p
	59upNCwDBPq8yRefTlWGc0wiLykR+y1UcZxLUXOOlOVMljk3UqpFw9Ie5KDu556b+FvoTz6Frnw
	==
X-Received: by 2002:a17:90b:5348:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b8e9fd50d2mr3071422a91.31.1797201189329;
        Sun, 13 Dec 2026 14:33:09 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf5542b7sm13541227a91.17.2026.12.13.14.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:33:08 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 16/22] resolve_btfids: Untag teardown and completion functions
Date: Sun, 13 Dec 2026 22:31:20 +0000
Message-ID: <20261213223126.3689016-17-alexei.starovoitov@gmail.com>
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

A caller usually cannot stop a teardown when one step fails:

  module exit
    unregister_ip_vs_scheduler();   <- skipped: it stays on the list
  the module is freed               <- the list points to freed memory

The scan misses such a caller if it is in a different module. It also
misses a caller that logs the errno and continues.

Look for words like "free", "unregister" or "done" in the function name.
Untag such a function and its callees.

A request handler is a syscall, or a function with a parameter such as
struct file or struct nlattr. Its errno goes to user space, so keep these
tags:

  user space
    ^  errno
  request handler   <- keep the tag
    ^  errno, through one or more direct calls
  foo_delete()      <- keep the tag

Exception: untag ->release() itself, because the kernel ignores its result.
Do the same for the RDMA destroy callbacks, which also run on close().

This removes 362 of 16967 tags on x86-64 with clang.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret_calls.c | 121 ++++++++++++++++++++++-
 tools/bpf/resolve_btfids/fmodret_scan.h  |   1 +
 2 files changed, 120 insertions(+), 2 deletions(-)

diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve_btfids/fmodret_calls.c
index 14ea20af0e70..d7a5c0907ffc 100644
--- a/tools/bpf/resolve_btfids/fmodret_calls.c
+++ b/tools/bpf/resolve_btfids/fmodret_calls.c
@@ -18,11 +18,14 @@
  *
  * This is a heuristic. It prunes a call which is a best effort as well. It does not
  * see a caller in another image, or one which tests the result and then goes on.
+ * apply_heuristics() covers some of those.
  */
 
 #include <errno.h>
+#include <fnmatch.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 
 #include <linux/hashtable.h>
 #include <linux/kernel.h>
@@ -43,6 +46,7 @@ struct prune_ctx {
 	const struct call_site *call;
 	const char *reason;
 	int error;	/* positive, or ALL_ERRNOS */
+	bool skip_user_visible;
 	bool verbose;
 };
 
@@ -59,6 +63,25 @@ static const int status_errnos[] = {
 	117,	/* EUCLEAN */
 };
 
+/* A request of user space comes in one of these */
+static const char *const request_types[] = {
+	"file", "kiocb", "io_kiocb", "fs_context", "drm_file", "uverbs_attr_bundle",
+	"socket", "msghdr", "sockptr_t", "key_preparsed_payload",
+	"nlmsghdr", "nlattr", "genl_info", "netlink_callback", "netlink_ext_ack", "nft_ctx",
+	"ctl_table", "seq_file", "kernfs_open_file", "device_attribute", "kobj_attribute", NULL
+};
+
+/* Name tokens of teardown and completion functions, which are not retried on error */
+static const char *const teardown_tokens[] = {
+	"cleanup", "close", "dealloc", "deinit", "del", "delete", "dereg", "deregister", "destroy",
+	"detach", "disconnect", "erase", "exit", "fini", "free", "release", "rem", "remove",
+	"teardown", "unbind", "uninit", "unload", "unmap", "unreg", "unregister", "unwatch",
+	"complete", "completion", "done", "end", "finish", NULL
+};
+
+/* A callback that runs on close() takes one of these. Its error does not go to user space */
+static const char *const release_types[] = { "inode", "socket", "rdma_remove_reason", NULL };
+
 /* Possible targets of indirect calls, keyed by proto_hash */
 static DEFINE_HASHTABLE(callbacks, 12);
 
@@ -248,6 +271,8 @@ static void prune_callee(const struct prune_ctx *ctx, const struct call_site *ca
 	 */
 	if (f->fptr_mask && (call != ctx->call || ctx->error != ALL_ERRNOS))
 		return;
+	if (ctx->skip_user_visible && f->user_visible)
+		return;
 	if (test_bit(ALL_ERRNOS, f->pruned) || __test_and_set_bit(ctx->error, f->pruned))
 		return;
 	remove_errnos(ctx, f);
@@ -275,7 +300,8 @@ static void prune_call_targets(const struct prune_ctx *ctx, const struct call_si
 		if (f->proto_hash == call->proto_hash)
 			mask |= f->fptr_mask;
 	hash_for_each_possible(callbacks, f, node, call->proto_hash) {
-		if (f->proto_hash != call->proto_hash)
+		if (f->proto_hash != call->proto_hash ||
+		    (ctx->skip_user_visible && f->user_visible))
 			continue;
 		if (f->fptr_mask & call->fptr_mask)
 			prune_callee(ctx, call, f);
@@ -342,9 +368,92 @@ static void check_call_site(const struct func *caller, const struct call_site *c
 	}
 }
 
+static bool str_in_list(const char *s, size_t len, const char *const *list)
+{
+	for (; *list; list++)
+		if (!strncmp(*list, s, len) && !(*list)[len])
+			return true;
+	return false;
+}
+
+/* Is a token of LIST in the name of F, as "free" is in "__ida_free.part.0"? */
+static bool name_has_token(const struct func *f, const char *const *list)
+{
+	const char *s = f->sym->name;
+
+	do {
+		size_t len = strcspn(s, "_.");
+
+		if (str_in_list(s, len, list))
+			return true;
+		s += len;
+	} while (*s++ == '_');
+	return false;
+}
+
+/* Is a parameter of F one of TYPES, or a pointer to one? */
+static bool has_param_type(const struct btf *btf, const struct func *f, const char *const *types)
+{
+	unsigned int i;
+
+	for (i = 0; f->proto && i < btf_vlen(f->proto); i++) {
+		const struct btf_type *t = btf__type_by_id(btf, btf_params(f->proto)[i].type);
+		const char *name;
+
+		while (btf_is_ptr(t) || btf_is_mod(t))
+			t = btf__type_by_id(btf, t->type);
+		name = btf__name_by_offset(btf, t->name_off);
+		if (str_in_list(name, strlen(name), types))
+			return true;
+	}
+	return false;
+}
+
+/* F runs a request of user space. Follow the direct calls whose error it returns */
+static void mark_user_visible(struct func *f)
+{
+	u32 i;
+
+	if (!f || f->user_visible)
+		return;
+	f->user_visible = true;
+	for (i = 0; i < f->nr_calls; i++)
+		if (f->calls[i].retval.returned)
+			mark_user_visible(f->calls[i].callee);
+}
+
+/* Heuristics for the cases which check_call_site() cannot detect */
+static void apply_heuristics(const struct btf *btf, struct func *f, bool verbose)
+{
+	const struct call_site self_call = { .callee = f };
+	struct prune_ctx ctx = {
+		.caller = f, .call = &self_call, .skip_user_visible = true, .verbose = verbose
+	};
+	bool teardown = name_has_token(f, teardown_tokens);
+	u32 i;
+
+	if (teardown &&
+	    (!f->user_visible || (f->fptr_mask && has_param_type(btf, f, release_types))))
+		ctx.reason = "teardown";
+	if (ctx.reason) {
+		/* prune_callee() skips a ->release(), which is user_visible */
+		remove_errnos(&ctx, f);
+		prune_call_targets(&ctx, &self_call);
+	}
+
+	for (i = 0; i < f->nr_calls; i++) {
+		ctx.call = &f->calls[i];
+		ctx.reason = NULL;
+		if (!ctx.call->retval.returned && teardown)
+			ctx.reason = "teardown";
+		if (ctx.reason)
+			prune_call_targets(&ctx, ctx.call);
+	}
+}
+
 void prune_errnos(const struct scan *s, bool verbose)
 {
-	const struct func *f;
+	struct func *f;
 	u32 i;
 
 	find_callbacks(s);
@@ -352,4 +461,12 @@ void prune_errnos(const struct scan *s, bool verbose)
 		for (i = 0; i < f->nr_calls; i++)
 			check_call_site(f, &f->calls[i], verbose);
 	apply_deny_list(s, verbose);
+	for_each_func(s, f)
+		if (!fnmatch("__*_sys_*", f->sym->name, 0) ||
+		    has_param_type(s->btf, f, request_types))
+			mark_user_visible(f);
+	/* Must be last: it stops at user_visible, and prune_callee() visits a function once */
+	for_each_func(s, f)
+		if (f->nr_values || f->nr_calls)
+			apply_heuristics(s->btf, f, verbose);
 }
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.h b/tools/bpf/resolve_btfids/fmodret_scan.h
index 0d892b94b40a..366c72cf7488 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.h
+++ b/tools/bpf/resolve_btfids/fmodret_scan.h
@@ -30,6 +30,7 @@ struct func {
 	u32 nr_calls;
 	DECLARE_BITMAP(pruned, TEXT_NR_ERRNOS);
 	bool has_direct_caller;
+	bool user_visible;	/* Its error goes to user space, see mark_user_visible() */
 	u64 proto_hash;
 	struct hlist_node node;
 };
-- 
2.55.0

