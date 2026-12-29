Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573334;
	b=NfqU0COc66M0u2t2VR1cqqdTdbmlC4timoT+eiDZKsJcbiJ2KgFrlqsk/PKDaUVt7JS/
	 QrvgklrJNbvF3xT3OjqVoMCVgEULXfH/yDKLanNNQpLaboq2i7uvkjnNumoEz4kBxgqnl
	 8kHJ7OPMfAF5H08a4qhvqp4KHsFmGjKOiFgKN6qqwxOq4lEXgu494xhaxyTZOt1JWGg1c
	 +tsJ+Up7/6erNru6HN599roMa2ikw+ugmNmBfXPot5hLMy44kSXG7lAYeBp83zxJfNtH8
	 t2BzeAx/wPen1ID10n1T2ALL44P504syv93b+LN7ZHxgRH1Q25TdQSH2lhFwUPgUVgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkG57Gh7gcd5AiiAlCTWmU+fpV2xlXUR5zsILuTLqCo=;
	b=StCjTz9HMw8HUE60cmzHFlu5HtGojeRL6HX1zA7zwnZ5SUl/8kBlkihKCXktsClupJnT
	 +R5bXw7ZjZEdOQOIaDIt9Nga44zJYP9j+7NnTT0BdF72AlNgsNI8CqvlA04+/lzj4noVk
	 rLGXYDBMm3aINy1O8t6ZlQqmz0Roq9y3e/b0AGs2DLYVaAQ9EGXWu7ngbErsTHYJAS/vB
	 TVSedOJg8L/4ohbCPibj4+Yts2WtwcJF9xxXhegZd6zGqnU77Vn3jNXShoW0+pG1xvNju
	 XuDG+hWMG3yQRNJuJlOXbSbMp1m2edN1FFFKdrFH7GkPGGVHmQxvonEV0dViqCGzM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHXetj5L;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED33606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 19:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED33606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHXetj5L
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55abbe80d3so926886866b.3
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 11:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573332; x=1799178132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkG57Gh7gcd5AiiAlCTWmU+fpV2xlXUR5zsILuTLqCo=;
        b=wHXetj5LY1jkP68jPahTC+Fxcg/44wv+fI9w+8kbf0MGVpdlbdaPhY0CR32OncCswZ
         9LW8wPqvM1K7chPrP9GwgTSvclKtl7ICWnkdca1XXAlhuFND3bE4oNHVuLdTkljhzCj0
         aEFTtpVPsNnKzWLyRQhxbDjbNaDsrv1b9zqdu4rLPlRCGs0zjg0hyit2C8t6XEyBt+HO
         2Pae/9qqJwi5SDl9aWwxOOqPDKhuPObXZBKBalIZtJVdIQcin8MTL04EdL3UFN67pwGS
         Z+vvqhEfRRueraN4yHS/SZcnP9iOBY8N7k7cKu7xelrUZM5qgv98SHFzmrmejPpDdDg3
         CJPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573332; x=1799178132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkG57Gh7gcd5AiiAlCTWmU+fpV2xlXUR5zsILuTLqCo=;
        b=i7jxr4KgjCstIeqj1c1Nby9ezQpXhtRviyVxVOxUkVHm9mg2K+LUkxNKOdAhcH9WJV
         cJEZeZgwHhG90JtTO7GUkkA0NoLnQPi2ZrvCXE1LddWIChwcG3mF2nfg+sIu75qtes7l
         B1j4iQQZ7U3b2yeQXY7dkDfK/qgG+xFrNWf8H4o1FmWaKdCa2g8ttYm23BpkFfs1LhOU
         oM3WJrLvMUH4SNgIErMNosceSBXb+LpBup+W5CbEMg+n6Yb6VOmYMVv72jQ86avu0R18
         25PVJTQB5y5Uh+KbaqkLokq4aOchbxp+Xnj2ctDMilPsmhGl7gGceCpu5vaeuoClVmO2
         VWvg==
X-Forwarded-Encrypted: i=1; AL+hErEU6AJ9bfODDes0Pk6q0a3GsOIopFVyHdOZZsxBZLyqGQ9V9dCMngfMm510H0DU0N4p5wQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqCqgtlDus43B40xcBf28SU2GVLkvSlCAHXhEEAKmZogGxJnA4
	+zqBlqvtlo6zzX8z4W1Wn2rasnICUnuxWygwQ/O+52dVzQ3O0jyvMVvL
X-Gm-Gg: AZFdTZerDGbc3gsofs5Eqy5a4ck1tshF/5GQMp23iXVybnghfz95KNtbge5CcHK5g1/
	qrC/PLYFtR80NeUQFWmVPW0am1HiTvjnNY2mBGCFsc6am1jtUS8TdBzPCi3ek3AyJsTaTtDqk2t
	/HdyULjdurgoBN++pWZCq5MNlEnWZRkVbzDXyXAYYDRZiPSCBlSseyyawMT7TbPTWNaSrrDvVfI
	TCio0ZYyfPUiuoDDKTX6n/ZJS9+UJW7mLQJj+gidwR8Pdgk64SMYdKam8T8yfC7TbSupXormmic
	qab6YCQJvZASGk4hoFWhID7pm3pCtdAJHUIS2m5yU/Lfo2Nztu/rCj+WYZiAkA9ITU5l3Qd9LNX
	8cphgRV1nSn7HnrZBZpqtc/dJPg17FtNqXEgOXhcVPb+E7q1GEkICLMqyn5lL9TUlBKpbeR5TDb
	NpQP9lOHBDaRAyugmR1VAcNJdxVKcxR4nuFloOnwAMmRli+weUYalvojhYvd+9QipmVie1Mo33J
	2v5pioEgM6G0x5dRO0WsNRe6CTQeDSsGwB1FgSI7v0UeQqiq6kdXcXX6vmCIJDan8b60Y7dd7LP
	eUfuu/B3UbNw2J+hEyUB04aCrWEFwsWfr61pH3KZS93/UqTdwymsl4gdy3O2l12Unv0JCDO5fZX
	NlYiEBamlaiH2MfePNHU9sAVtp+KZ3CxF5unpkefmq+HEw5VmdYywu9zMiIUBSYNP5MNYpryBwk
	5gyHLbf4DPZ3tNbQQ18xFeFovXh2wdi9dO7b21cCnB0Swwnkb4DMG+M7abYTYIDQ==
X-Received: by 2002:a17:907:9605:b0:c56:6835:d7ec with SMTP id a640c23a62f3a-c59ea4d2e75mr1322263466b.0.1798573332296;
        Tue, 29 Dec 2026 11:42:12 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b54sm884726266b.23.2026.12.29.11.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:42:11 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	johan.almbladh@anyfinetworks.com,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v2] mips, bpf: Do not count a NULL-slot tail call in the MIPS32 JIT
Date: Tue, 29 Dec 2026 22:42:06 +0300
Message-Id: <20261229194206.1132404-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229193312.1130089-1-utkuerol71@gmail.com>
References: <20261229193312.1130089-1-utkuerol71@gmail.com>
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

emit_tail_call() decrements the tail call counter and writes it back
before it checks whether the target slot is populated, so a tail call to
an empty slot still consumes one of MAX_TAIL_CALL_CNT.  The interpreter
checks the limit first but only counts a tail call once the target
program is known to be non-NULL (see commit 3733f4be2870 ("bpf: Do not
increment tailcall count when prog is NULL")).

As a result, after MAX_TAIL_CALL_CNT (33) tail calls to empty slots the
JIT refuses a subsequent valid tail call that the interpreter still runs.
After 32 of them both still run it.

Keep the decremented counter in a register and write it back only once
the target program is known to be non-NULL, so the counter matches the
interpreter.  Load the program pointer into the other temporary so that
the counter does not have to be read again.  The same problem was fixed
in the s390 JIT in commit e4094d56c559 ("s390/bpf: Do not increment
tailcall count when prog is NULL") and in the powerpc64 JIT in
commit 521bd39d9d28 ("powerpc64/bpf: do not increment tailcall count
when prog is NULL").

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Changes in v2:
 - Keep the decremented counter in t2 and load prog into t1, instead of
   reading the counter from the stack a second time on the taken path.
   Suggested by the Sashiko review.

Tested under QEMU (malta, 32-bit MIPS) with BPF_PROG_TEST_RUN, comparing
the JIT against the interpreter:

  1 empty-slot tail call:
         interpreter 0xb1, JIT 0xb1
  33 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xb2, fixed JIT 0xcc
  32 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, JIT 0xcc

A chain of 40 programs, each tail-calling the next, stops after 33 tail
calls on both the interpreter and the fixed JIT, so the limit itself is
unchanged.

 arch/mips/net/bpf_jit_comp32.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 01f1fec7d9b7..5b1e275d2f43 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -1385,12 +1385,17 @@ static int emit_tail_call(struct jit_context *ctx)
 	emit(ctx, sltu, t1, ind, t1);            /* t1 = ind < t1            */
 	emit(ctx, beqz, t1, get_offset(ctx, 1)); /* PC += off(1) if t1 == 0  */
 						 /* (next insn delay slot)   */
-	/* if (TCC-- <= 0) goto out */
+	/*
+	 * if (TCC-- <= 0) goto out
+	 *
+	 * Only t2 is decremented here.  It is stored back below, once the
+	 * target program is known to be non-NULL, so that a tail call to an
+	 * empty slot does not consume the counter (matching the interpreter).
+	 */
 	emit(ctx, lw, t2, ctx->stack_size, MIPS_R_SP);  /* t2 = *(SP + size) */
 	emit_load_delay(ctx);                     /* Load delay slot         */
 	emit(ctx, blez, t2, get_offset(ctx, 1));  /* PC += off(1) if t2 <= 0 */
 	emit(ctx, addiu, t2, t2, -1);             /* t2-- (delay slot)       */
-	emit(ctx, sw, t2, ctx->stack_size, MIPS_R_SP);  /* *(SP + size) = t2 */
 
 	/* prog = ary->ptrs[ind] */
 	off = offsetof(struct bpf_array, ptrs);
@@ -1398,18 +1403,21 @@ static int emit_tail_call(struct jit_context *ctx)
 		return -1;
 	emit(ctx, sll, t1, ind, 2);               /* t1 = ind << 2           */
 	emit(ctx, addu, t1, t1, ary);             /* t1 += ary               */
-	emit(ctx, lw, t2, off, t1);               /* t2 = *(t1 + off)        */
+	emit(ctx, lw, t1, off, t1);               /* t1 = *(t1 + off)        */
 	emit_load_delay(ctx);                     /* Load delay slot         */
 
 	/* if (prog == 0) goto out */
-	emit(ctx, beqz, t2, get_offset(ctx, 1));  /* PC += off(1) if t2 == 0 */
+	emit(ctx, beqz, t1, get_offset(ctx, 1));  /* PC += off(1) if t1 == 0 */
 	emit(ctx, nop);                           /* Delay slot              */
 
+	/* The tail call will be taken, so commit the decremented counter. */
+	emit(ctx, sw, t2, ctx->stack_size, MIPS_R_SP);  /* *(SP + size) = t2 */
+
 	/* func = prog->bpf_func + 8 (prologue skip offset) */
 	off = offsetof(struct bpf_prog, bpf_func);
 	if (off > 0x7fff)
 		return -1;
-	emit(ctx, lw, t1, off, t2);                /* t1 = *(t2 + off)       */
+	emit(ctx, lw, t1, off, t1);                /* t1 = *(t1 + off)       */
 	emit_load_delay(ctx);                      /* Load delay slot        */
 	emit(ctx, addiu, t1, t1, JIT_TCALL_SKIP);  /* t1 += skip (8 or 12)   */
 
-- 
2.34.1

