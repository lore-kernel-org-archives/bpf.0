Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201149;
	b=nDLRG3S8yOT1+sLksDvsKuWhLf52fc4rHF7Aon0+uZz5oN+Ta3DW+2o1ErAO1+exnZUM
	 x9k2k+HH6HptG+ggpjvVemrL5flyfxNkX2FcEVepg7dSK3IzkTDO42RqQN2111bHM9QpF
	 u6/iN15ym3lZFx64yR8NrO0fzotHRTxWb7W7+G5qpSOofrZOWz8ZCzrrqnY3Y83VIevsa
	 Qphb+exEIfUsHb3yq7dnXwpfxlsGfIt/FlsUYsH7E89ZP/8+FbKrCcXzN5lzfrzsw9op5
	 /OWjsn7Tbd0+lIZhuyBdcONUxl4YEa/F9YSMcJXsGnOmLVBZWrlXaBtGcqTG7m0ANWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mWhmCuDr7F29jQCPtsBR0MuhW5g6SMUaj3o8hITBjc0=;
	b=HwjixYeDqH1mb1lhksUXuTWPQ9ppseB3UiiWgA1vyUQILJyGZB478G92Bmyb4GUvPudI
	 i63oRWBD6UJ4xW22aWO74iYqg+w/yxr+th/LmvX6bZtXI+5+K+5UGMlSfdCRZGpXmn+mx
	 WmJ0jX8MlKYVKWh8M9UYyoOmnJcUTrxPtBPSdMr8/txmV0zGbEE/XHrpF9cuuZGmy0yAE
	 NUjugWjwPnG10XOz9Ow+P6v7ZT9pad8V3Fv+5RxgAo3OgFrsrY2kGqLJnndyFbRDMxHBs
	 GtsZToIZEaqUHU9XJ6ZrItu9HNo8p6QcXtaDywiZddwiGLQXznYI7DF1l8l2CqUiEWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUec27zr;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA8D606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AA8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUec27zr
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1609120a91.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201149; x=1797805949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mWhmCuDr7F29jQCPtsBR0MuhW5g6SMUaj3o8hITBjc0=;
        b=UUec27zr7LY78MnckXhFNUgafoL46FjUN6YMJKEj9fxAswu8O8GJoCbO2R15Ospdjj
         7IutoIzVYOIbRMsSCJcshcDmey7YTVezVNsTTaFEzzB+bCxpiYRKJMCFtVXkw32+ycuL
         QyVRpwrM0i7UlxOHUlSdO6tYv3JupxbjhUAqdbgKzRgh2GbaElJGVvddnF3iMSO62RJm
         j3eXZ5bAwqJ6Lk4xaUhDYnq8OzW4eyrqLbeBFKsM0KSIWH+dRgtAgENGQymnMENSIftp
         olQ6bFvqhvo9Qy72ICDivisjuWYrebcCrW+jKvt0iiyalR3WRsP96OMGOshG0h3NRWk7
         1Ckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201149; x=1797805949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mWhmCuDr7F29jQCPtsBR0MuhW5g6SMUaj3o8hITBjc0=;
        b=Aoul+j766ejueJt/OUnz667RYCsjGqKJmjDa6O13GSyjm8uQPuD/mbw/DMiVH3JjWD
         OEjmFGJZeZJlCl2ubErUDlY//irYQqO6sPa8MhOsbOydRwq6hYUvcRdhzOgFZIFUoZLk
         N1KWQrJ7HB3XHFFdlzyV8MgWHgm4u99eYeqdVz8EzO3YEUqqqg/kCBECum52JHXoxwUz
         NwKWJT7jBitpSu9rxX+lM+BbyjaRxG5YiiVdzVD9DxjxiB7uhnkyYJkFQ3zOAqtaHrg1
         zFZoQyMs7tD6hQGhB2YXsWSOdRpH70KSgR0iDXC+rjLeu1VxERXeouSslNeFPxB+DjHU
         8ClQ==
X-Gm-Message-State: AB4q+uG4DtrAESrlXdjX+TaMMfjdM3VrDqDEbWP/jW6J/BXDS3qW/VPd
	zrcpLt9gkyZvGlFMdO4M5Oo2BEqf8UG7N0v8rtda6wmadGt13/GrHB7FjQQqWw==
X-Gm-Gg: AZFdTZcpJetSoGWEliHLXa1e2yE0qqkDQum2HD2L6mVxhTa4SmGy9BMI2UW5KeEIU4i
	zMDGxJCIadBvYM2kpCnhlAVBUItc7+gK5jiM5RYb4ny4LWCEOb7hju9tk2QS7K0R8ss6YJK2g3k
	bOtQkmF9JVvNWShpgKjhlce2DfN3EPGFjYzKhACg9dikbslNkOhOiwdkIEKBstGWKV1evNfWd1y
	c3P8GkJ0iVsjtP2g/hIGHLmGYeEkk2t9rlVivIFJ30/i5JbaQLgzBcFmrybj+JzmE69DxYTygNt
	7nUAJnts0BzdbOiZSQATwyWaDxkD0ZaJXAhY754WuMMR05zRH0TxYabe2ZfwlQs8wn7ZaMWN80O
	Tt5DEMuRyXVfPvmwfXWqRYJWps4WSCkOTwgjIuGxnMuBXglBgVb09XkWI2/4MRYLf1oOrkvWp7Z
	oJJXIH0GKKtzOgK7anF3AlalaaKxxo9gdG6j/oGAfoIu+6lnM8fT9Hd1fDaYqeh1lFGNrGf48Cn
	LWbxSZSxxcAEMCWxtWUU94BBYBCnjwUfpVBqCVC9s0dhmu/1JwBDZ7T8j52HBv1PLpJ14G6TqdF
	gRwKrwr4zBX5SrxahUcFUYVhQuCA2eZrRuXWaF5kQKi4kTRZZxPRuCqvoiqbmgErj2K8JyECEwB
	hwEZ1uUAwy20qniSs9plJPaAZR6A9lzX9iRN0i0UvkG8udzho3qEkHkJINSFGPppCpEohsLYidw
	==
X-Received: by 2002:a17:90b:5303:b0:3b4:1ada:3c89 with SMTP id 98e67ed59e1d1-3b8ea01c434mr3404384a91.43.1797201148418;
        Sun, 13 Dec 2026 14:32:28 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm9011619a91.0.2026.12.13.14.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:32:28 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 09/22] resolve_btfids: Treat a store through an argument as a side effect
Date: Sun, 13 Dec 2026 22:31:13 +0000
Message-ID: <20261213223126.3689016-10-alexei.starovoitov@gmail.com>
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

Some functions store through an argument before they fail. A caller can
rely on that store, but a skip does not do the store:

  dm_blk_ioctl()
    dm_prepare_ioctl(&srcu_idx);    <- locks SRCU and sets srcu_idx,
                                       also when it fails
    dm_unprepare_ioctl(srcu_idx);   <- always unlocks SRCU

After a skip the caller unlocks SRCU without a lock. The next suspend of
the device hangs.

A side effect is work that a function does on an argument before it fails:

  mutex_unlock(&arg->lock); return -EBUSY;  <- today: call a void function
  *arg = 0;                 return -EBUSY;  <- new: store

If all paths that return -EBUSY have a side effect, the scan removes
-EBUSY from the tag.

Do not apply the new rule to entry points. Assume that a caller reads the
stored value, because the scan cannot see a caller in a different module.

The scan misses a store in a callee, and a store through a spilled
pointer. With lockdep, dm_prepare_ioctl() does its store in a callee and
keeps its tag.

On x86-64 with clang this removes 889 of 18649 tags. Another 384 tags
lose some errnos.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret_scan.c  | 7 +++++++
 tools/bpf/resolve_btfids/text_flow.h     | 4 ++--
 tools/bpf/resolve_btfids/text_insn.h     | 2 +-
 tools/bpf/resolve_btfids/text_mc_arm64.c | 2 ++
 tools/bpf/resolve_btfids/text_mc_x86.c   | 1 +
 5 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/tools/bpf/resolve_btfids/fmodret_scan.c b/tools/bpf/resolve_btfids/fmodret_scan.c
index 5f90c0317bf0..470102f427a2 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.c
+++ b/tools/bpf/resolve_btfids/fmodret_scan.c
@@ -224,6 +224,13 @@ static int analyze_func(struct scan *s, struct func *f)
 		return err;
 	if (!has_entry_nop(flow, f->addr))
 		return 0;
+	/*
+	 * A store to an object of the caller is an effect as well: the caller may rely on
+	 * "*len = 0" after an error. Leave the entry points alone, which are in tables.
+	 */
+	for (i = 0; i < flow->nr_insns && !f->fptr_mask; i++)
+		if (flow->insns[i].store)
+			flow->insns[i].pointers = flow->insns[i].base;
 	s->flow.entry = f->addr;
 	s->flow.args = f->pointers;
 	text_flow_fold(&s->flow);
diff --git a/tools/bpf/resolve_btfids/text_flow.h b/tools/bpf/resolve_btfids/text_flow.h
index 3923efcad065..50c5970f64f9 100644
--- a/tools/bpf/resolve_btfids/text_flow.h
+++ b/tools/bpf/resolve_btfids/text_flow.h
@@ -30,8 +30,8 @@ struct text_facts {
 
 /*
  * What has the function done to the objects of its caller when it returns a
- * value? An effect is a call which hands a pointer that is based on a pointer
- * argument to a callee which changes the object, see text_insn.pointers. The
+ * value? An effect is a call or a store which changes an object through a
+ * pointer that is based on a pointer argument, see text_insn.pointers. The
  * sets above stop at an effect: they are about the paths without one. A forward
  * may data flow analysis finds the effects, and the paths from the entry.
  */
diff --git a/tools/bpf/resolve_btfids/text_insn.h b/tools/bpf/resolve_btfids/text_insn.h
index de6a1b772072..2c67ed574703 100644
--- a/tools/bpf/resolve_btfids/text_insn.h
+++ b/tools/bpf/resolve_btfids/text_insn.h
@@ -80,7 +80,7 @@ struct text_insn {
 	/* For the user of the decoder */
 	u64 addr;
 	u32 target;	/* the index of the instruction at imm */
-	/* Of a TEXT_CALL: the registers with pointers to objects which the callee changes */
+	/* The registers with pointers to objects which it, or its callee, changes */
 	u32 pointers;
 	bool no_args, noreturn, preserve_all;	/* Of a TEXT_CALL: what is known about the callee */
 };
diff --git a/tools/bpf/resolve_btfids/text_mc_arm64.c b/tools/bpf/resolve_btfids/text_mc_arm64.c
index b0fee78c4807..a7c772c4a6ca 100644
--- a/tools/bpf/resolve_btfids/text_mc_arm64.c
+++ b/tools/bpf/resolve_btfids/text_mc_arm64.c
@@ -38,6 +38,8 @@ static const struct mc_pattern arm64_patterns[] = {
 	{ "LDRWui", ADDRESS(1, 2, 4) }, { "LDRXui", ADDRESS(1, 2, 8) },
 	{ "STRWui", ADDRESS(1, 2, 4) }, { "STRXui", ADDRESS(1, 2, 8) },
 	WX("LDUR", "i", ADDRESS(1, 2, 1)), WX("STUR", "i", ADDRESS(1, 2, 1)),
+	{ "STRBBui", ADDRESS(1, 2, 1) }, { "STRHHui", ADDRESS(1, 2, 2) },
+	{ "STPWi", ADDRESS(2, 3, 4) }, { "STPXi", ADDRESS(2, 3, 8) },
 	/* HINT: nop, bti, yield, wfe ... */
 	{ "HINT", TEXT_OTHER }, { "AUTIASP", TEXT_OTHER }, { "PRFMui", TEXT_OTHER },
 	{ "HINT", TEXT_OTHER, .nop = true, .predicates = { IMM(0, 0) } },	/* nop */
diff --git a/tools/bpf/resolve_btfids/text_mc_x86.c b/tools/bpf/resolve_btfids/text_mc_x86.c
index 8852f5c68aca..208d51ff0db2 100644
--- a/tools/bpf/resolve_btfids/text_mc_x86.c
+++ b/tools/bpf/resolve_btfids/text_mc_x86.c
@@ -50,6 +50,7 @@ static const struct mc_pattern x86_patterns[] = {
 	{ "MOV32rm", MEM(1) }, { "MOV64rm", MEM(1) }, { "MOVSX64rm32", MEM(1) },
 	{ "MOV32mr", MEM(0) }, { "MOV64mr", MEM(0) },
 	{ "MOV32mi", MEM(0) }, { "MOV64mi32", MEM(0) },
+	{ "MOV8mr", MEM(0) }, { "MOV16mr", MEM(0) }, { "MOV8mi", MEM(0) }, { "MOV16mi", MEM(0) },
 	{ "LOCK_PREFIX",	TEXT_OTHER },
 	{ "NOOPL",		TEXT_OTHER, .nop = true },
 	{ "NOOPW",		TEXT_OTHER, .nop = true },
-- 
2.55.0

