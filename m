Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201138;
	b=ZAHUUxPJZLgCSsEJr2x+SFHipbonWSd+ZQLX7HUt+dZZINGwhsxlCO+gjc6kBIS92bEP
	 6PfXbGicjkXUeO2durWGMFSkEI8raU4iNPXrKl2jbcuzefUFNwG+zEvDL+ioupPt837nz
	 AXdfzSnSpZzFPOFaIyg6SbZUCdH78LTNd33WB6gTDLawn/V+Ivipr7VYRanr2lrEhdj0u
	 CZ6cgeLJdMo/8c2X2F7UagO/gpUYvnMREmVnescwwTN1sf4ynLfKac0OOtxrkI8vFLXYC
	 6UY0V4TOPoL7ysgOrY1x24DGDIRzGi5jLClX39kGRXuxyqt008J4xbsxfqyCufQuPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wPgLNRyKleeMiq1sm/5B60j2HStT5c+0K7XyoxjAqGc=;
	b=laX/Ssu8B1Dwj5O5pJPZLMfibr8f/c+UQoQ0K9z1xx2tpohNNimcTcWhCTa9fN2zzYJu
	 /VCajkEPz5cUpVg9Z0ZQ9Jz8PQrO43yqivolU1U6m9KVR8LTYV6o6AD6fkasasQKq0vci
	 ZpS84xXBwRBe1mFrrlJg9tko+HGGPAb9bzal0SPcCGtm6SlglQExdH+YoIR8WN2oRzfdT
	 xSN0zm2r5pBUOKYE8toFRnSrLYsamlGLH/1ZK/p216aCDnnjhmsg6UOFPH7bXJ1hHWWDX
	 eLtUMsdDb6gnXY+Axz/kK7ftX/qooC40YKrdGKBsusm6ouwTVDnbPdV+mhAVnbgzIAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTTA3iKu;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC9D606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTTA3iKu
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f020d0169eso13073725ad.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201137; x=1797805937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPgLNRyKleeMiq1sm/5B60j2HStT5c+0K7XyoxjAqGc=;
        b=VTTA3iKuoIrX+cxFCYliGrbwjO7kUtkj7N2m1dd+lv50K5PmH4/IxASaPN83TOpCcp
         mYqgj6f061e3ZVfnuqOjPzeWcTsQpqK+JB7vKUCiJTCQecAc10IMba7P1WZcRyMIyS21
         y7ECESTNwXX6tB0puhMKU2udi02AGfmN/fz/or3ZFFQ9UyT0W5fMHslf5WDusQkn5OYM
         nWBfkg0lJvOwq32r6GHkcGxcDeRJgNiAFUnjGh09l2RxAmsgAdk1NIyj7aATpyGS5Ur0
         4niKjnm9U8awYn1OyMYhk3eLETax6JtGXvyPqJD2kMhpKIriLS6jpw/usqmV5235uUod
         2Qng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201137; x=1797805937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPgLNRyKleeMiq1sm/5B60j2HStT5c+0K7XyoxjAqGc=;
        b=PGuDiUHkPKGlzmWN4HMteBju3TovisgIjnxY/WVNR+2uVlrS/Jmt2Hmi3i1X+J9YCg
         pw6oao3JnSTa00UZ8XuskIXbd8gNRgRN96xi2M//A+T5OBaF8WbhJZ7wNSwUg1wzGJF7
         T07Fe79G1t+F0sl4FQbwBxA2cb0aEpP2JrIT9z2Da4qzYMGlUn9NGmUrpYz4jvmltjUD
         ntu1mLLYqOqJmopK4rGraAUPQnQtebUy83mi8LoNAlTFfvsJJY3N4KSO7EFk45L+2zx6
         ee0V0U68WR0BKHUKhGzu2IqsMz1jTLpgaVicIG8LmxLdkWJxUoPvtKtRh4zRFeOVZPkp
         ZJVw==
X-Gm-Message-State: AB4q+uEvHqXnIgmGx6j2GdmXvDNvIm0VECjhVKk7OEhusfatByCDT0nE
	VUHPs5IWAbwy1FMv1WqMDwkMW5ueYzdrrMTmEx56nk3B1bwiNZllLIo6BNHT6w==
X-Gm-Gg: AZFdTZd2RaAGrw6b4BPoMIanGpHjC2jYzb/p2QsHbAao8S7FV/oGYCdu6KBoa/C4Ld4
	35/9lEZjsMxCpNTbvk7JykcfB/UVHMqmHZQeEyjbSTG2HJPv9HdB+iw1DWu1Q/X/Vvt0dgt+V9G
	ssVr3Qwu+bluUynvZ+Zil6nW/p26KmI+diXOKV0aegXf7jGIfS4uCYvY6GxfGipSQctCLaT3v/J
	FFsCmBG3pXfQHDaz4+1CJWhXtjnG9H/Lvu2xzJaUB0OprBLIvy0c3y7dCbpBIYiTEkbz2tqcNgk
	YMQxjAMfOVRd50C4n/Ttk/Fg+jFaWsnFG++eZ2bSTVQqAfERTugTkJJBbnIZH4jqFu0HShiNDQe
	LoJUaCsBW20G5icISGOVkjfk6eY8Aa6X6yFgWK7j5l48xqcKigfstRqz69PECMjrxHuPfl86tOM
	brWuYhy58+ZHXlWHoKsy2YNivWss5C8zc76oLLlnRMSjoc1JmRdUHYvnZmvCL8hTTPRPUCAEDkV
	5KYzOwMKIj2nj3rRg2mjV7VgaTmpgkBmVYjS0qfJGhDheH/rNZ+XyhWG6ZXSxyiCtQM+9rTJEAd
	vkjKsHSS5apqj/+Leg2TA3D6d3JRAb92Jg/ZQnq56y54C/pDFFBgRf4uChQUIkS5AxRPshnGeao
	Ml2a3ww1gW6tfw/P3enrxO/67L7N+YQF0dwO1/RNJH8H+J8aSPCK1wd7nuCzNXPlfI6QYBpX/5Z
	A=
X-Received: by 2002:a17:903:2a85:b0:2e9:460e:ca57 with SMTP id d9443c01a7336-2f4a929a2e4mr31530755ad.15.1797201136825;
        Sun, 13 Dec 2026 14:32:16 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b73asm23556045ad.15.2026.12.13.14.32.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:32:16 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 07/22] resolve_btfids: Remove the status errnos that a caller tests for
Date: Sun, 13 Dec 2026 22:31:11 +0000
Message-ID: <20261213223126.3689016-8-alexei.starovoitov@gmail.com>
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

Some errnos report a status, not a failure. The caller tests for the errno
and continues. After a skip the status can be false. For example, in a
tmpfs rename:

  err = simple_offset_add();
  if (err == -EBUSY)       <- status: "the dentry already has an offset"
          had_offset = true;
  else if (err)            <- failure
          return err;

  skip with -ENOSPC  ->  the rename fails cleanly
  skip with -EBUSY   ->  the rename continues  ->  use after free

If a caller tests for one of these status errnos, remove that errno from
the tag of the callee:

  errno      example of a skip         damage
  -ENOENT    btrfs_sb_log_location()   fsync writes no superblock
  -EBUSY     simple_offset_add()       use after free in tmpfs
  -ENOSPC    sk_msg_alloc()            oops in TLS
  -EBADMSG   xlog_recover_process()    XFS discards good log records
  -EUCLEAN   xlog_valid_rec_header()   XFS discards good log records
  -ESTALE    ovl_index_upper()         overlayfs deletes file data

If the callee returns the errno of a second function, remove the errno
there too. If a tag has no other errno, remove the tag.

Keep the errno in these cases:

 - No caller tests for it. So simple_offset_add() keeps -ENOSPC.
 - The callee is an entry point.
 - It is not in the list above. A skip with such an errno, like -EINVAL,
   usually only fails the call.

On x86-64 with clang this removes 80 of 18822 tags. Another 108 tags
lose some errnos.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret_calls.c | 40 +++++++++++++++++++++---
 tools/bpf/resolve_btfids/fmodret_scan.h  |  2 +-
 tools/bpf/resolve_btfids/text_flow.h     |  6 +++-
 tools/bpf/resolve_btfids/text_retval.c   |  2 ++
 4 files changed, 44 insertions(+), 6 deletions(-)

diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve_btfids/fmodret_calls.c
index d0b1ccfdd5bb..109f745383d4 100644
--- a/tools/bpf/resolve_btfids/fmodret_calls.c
+++ b/tools/bpf/resolve_btfids/fmodret_calls.c
@@ -8,6 +8,11 @@
  *
  *	WARN_ON(restore());	It must not fail: prune all errors.
  *
+ *	err = lookup();		The error is a status, and after a skip it can be
+ *	if (err == -ENOENT)	false: prune this error. See status_errnos[].
+ *		err = create();
+ *	return err;
+ *
  * What holds for a function holds for each callee whose error it returns, unless the
  * callee is in a table.
  *
@@ -19,8 +24,12 @@
 #include <stdio.h>
 #include <stdlib.h>
 
+#include <linux/kernel.h>
+
 #include "fmodret_scan.h"
 
+#define ALL_ERRNOS	0
+
 struct call_site {
 	struct func *callee;
 	struct text_retval_use retval;
@@ -31,9 +40,23 @@ struct prune_ctx {
 	const struct func *caller;
 	const struct call_site *call;
 	const char *reason;
+	int error;	/* positive, or ALL_ERRNOS */
 	bool verbose;
 };
 
+/*
+ * A caller that tests for one of these errnos often continues. The numbers come from
+ * asm-generic, because the errno.h of the build host can differ.
+ */
+static const int status_errnos[] = {
+	2,	/* ENOENT */
+	16,	/* EBUSY */
+	28,	/* ENOSPC */
+	74,	/* EBADMSG */
+	116,	/* ESTALE */
+	117,	/* EUCLEAN */
+};
+
 /* Fill in where instruction I of F goes. Return false unless it calls something with a result */
 static bool find_callee(const struct scan *s, const struct func *f, u32 i, struct call_site *call)
 {
@@ -72,6 +95,8 @@ static void remove_errnos(const struct prune_ctx *ctx, struct func *f)
 	u32 i;
 
 	for (i = f->nr_values; i--; ) {
+		if (ctx->error != ALL_ERRNOS && (s32)f->values[i] != -ctx->error)
+			continue;
 		if (ctx->verbose)
 			fprintf(stderr, "fmodret-prune: %s %d %s %s %s\n", f->sym->name,
 				(s32)f->values[i], ctx->caller->sym->name, ctx->reason,
@@ -87,13 +112,13 @@ static void prune_callee(const struct prune_ctx *ctx, const struct call_site *ca
 
 	/*
 	 * The entry points are in tables: syscalls, and the handlers of ioctls, socket
-	 * options and netlink. Do not give one up for a distant user in the kernel.
+	 * options and netlink. Do not give one up for a distant user in the kernel,
+	 * or an error of one because a caller compares with it.
 	 */
-	if (f->fptr_mask && call != ctx->call)
+	if (f->fptr_mask && (call != ctx->call || ctx->error != ALL_ERRNOS))
 		return;
-	if (f->pruned)
+	if (test_bit(ALL_ERRNOS, f->pruned) || __test_and_set_bit(ctx->error, f->pruned))
 		return;
-	f->pruned = true;
 	remove_errnos(ctx, f);
 	for (i = 0; i < f->nr_calls; i++)
 		if (f->calls[i].retval.returned)
@@ -103,6 +128,7 @@ static void prune_callee(const struct prune_ctx *ctx, const struct call_site *ca
 static void check_call_site(const struct func *caller, const struct call_site *call, bool verbose)
 {
 	struct prune_ctx ctx = { .caller = caller, .call = call, .verbose = verbose };
+	unsigned int i;
 
 	if (!call->retval.used && !call->retval.returned)
 		ctx.reason = "ignored";
@@ -110,6 +136,12 @@ static void check_call_site(const struct func *caller, const struct call_site *c
 		ctx.reason = "trap_or_retry";
 	if (ctx.reason)
 		prune_callee(&ctx, call, call->callee);
+	ctx.reason = "errno_compared";
+	for (i = 0; i < ARRAY_SIZE(status_errnos); i++) {
+		ctx.error = status_errnos[i];
+		if (test_bit(ctx.error, call->retval.cmp_errnos))
+			prune_callee(&ctx, call, call->callee);
+	}
 }
 
 void prune_errnos(const struct scan *s, bool verbose)
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.h b/tools/bpf/resolve_btfids/fmodret_scan.h
index 51477efaf2a7..c7f3bc22c5e8 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.h
+++ b/tools/bpf/resolve_btfids/fmodret_scan.h
@@ -28,7 +28,7 @@ struct func {
 	/* For fmodret_calls.c */
 	struct call_site *calls;
 	u32 nr_calls;
-	bool pruned;
+	DECLARE_BITMAP(pruned, TEXT_NR_ERRNOS);
 };
 
 /* Each thread works on a copy */
diff --git a/tools/bpf/resolve_btfids/text_flow.h b/tools/bpf/resolve_btfids/text_flow.h
index 1cf619b9a498..3923efcad065 100644
--- a/tools/bpf/resolve_btfids/text_flow.h
+++ b/tools/bpf/resolve_btfids/text_flow.h
@@ -2,7 +2,7 @@
 #ifndef __TEXT_FLOW_H
 #define __TEXT_FLOW_H
 
-#include <linux/bits.h>
+#include <linux/bitmap.h>
 
 #include "text_insn.h"
 
@@ -68,6 +68,9 @@ struct text_flow {
 	struct text_reach *reach;
 };
 
+/* More than asm-generic/errno.h has */
+#define TEXT_NR_ERRNOS	192
+
 /*
  * How a function uses the return value of a failed call. The value is an errno which
  * the code does not compare with, and is tracked through copies along direct branches.
@@ -77,6 +80,7 @@ struct text_retval_use {
 	bool used;		/* tested, used as an operand, stored or passed to a call */
 	bool returned;
 	bool trap_or_retry;	/* its test leads straight to a trap, or back to the call */
+	DECLARE_BITMAP(cmp_errnos, TEXT_NR_ERRNOS);	/* bit N: compared with -N */
 };
 
 /* Set the targets of the branches. That comes first */
diff --git a/tools/bpf/resolve_btfids/text_retval.c b/tools/bpf/resolve_btfids/text_retval.c
index 2235a6a3834e..89513c884621 100644
--- a/tools/bpf/resolve_btfids/text_retval.c
+++ b/tools/bpf/resolve_btfids/text_retval.c
@@ -45,6 +45,8 @@ static u8 eval_cmp(struct walk_ctx *w, const struct path_state *s, u32 reg, s32
 		w->use->used = true;
 		return imm >= 0 ? TEXT_LT_ABOVE : TEXT_GT_ABOVE;
 	}
+	if (-imm < TEXT_NR_ERRNOS)
+		__set_bit(-imm, w->use->cmp_errnos);
 	/* IMM is another error */
 	return TEXT_LT_BELOW | TEXT_GT_ABOVE;
 }
-- 
2.55.0

