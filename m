Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572813;
	b=yxTQ7RaLQlhsXSpp0hfnBG3hfFW6ArEjNiBPNLM8/bElqWRvKg0jLJm8K5A9C0mhbXhH
	 7nsC0v6K93IjMPVDDgqtBRbiPtyhg2yCaiO9fWpCYldilLLypBI2f4+z5Q7DwCZY9apwX
	 rkZ+LIowCQVwoO+W+X2/R77GI3bM/hokaewMwnQwGIYD0hNSd8hQJlKDFwVc7FZGIeN7/
	 IAd9Sm2Sk5Cl4y+Nq7+9CTJ0CKx+hazE9K0NaADLqEchyL6508DGVVCiQW42ECjsFhlo2
	 MjTOq50QUCwjyhHqrI5MdzNkPXBtVHZiTj3Wg0/SDwYKBy5oHLjM27DXG6vh9ZqryPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hlHY3JGKpiPUVp/UCw5JFaAAukjoYNCEMdSY/jsq86w=;
	b=4+xHFIdnIgZOvcsUGpvNZo04XqOR9qRxmQD3+37indIYeUIRsVJ/6srK4/0lZy4Aoqdr
	 KAfXWEakCd0XQWyNyVWHbE79W+HEeiUvO/DoZg7g/jC7DXHr6jhGpuBjIIInaUbDr41E3
	 aZe+MT/0TUg9aQigyToSaOudacAGqIK1YDFYUYoKTH1McFCQrcrp2pDwj6Zo81D8GIL56
	 ffTkgkwHN8PDRDnalf27Af9eNeg1y29RlwjjyCgPPxRrDJhg3ApbzxECSIGrmcD2XNOBu
	 0ki3gDxq3V3bPrZIaqYtGq7k1T6NLnNMyCmq+ww5Jv3FHfiLineG+WYQryVpEDUT63w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vze9AZz5;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A656606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 19:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A656606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vze9AZz5
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so6910711a12.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 11:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572811; x=1799177611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hlHY3JGKpiPUVp/UCw5JFaAAukjoYNCEMdSY/jsq86w=;
        b=Vze9AZz5u6pDnZc004X3HpOaSBwlX0auPzpmZX2yaGvsQPkyUfQepazu6U1ikmQ1vk
         b2jBA0OWD1MQYbPSUtTBQlZLzr4rLIBu6jhPmm/NutXw7owhNbxfJSS9KBA/21dJqgvm
         X6ktuxnjxcrUwMN9pLo9lB90l3rq3gb086knFP4wIgFcIsfsBOF2v1DizCyQ1a8aaxZA
         CdymP9o5Bd0iYWyf4HJSW/77rgQ3Sr+w5v/n11SEUg3ZLMrqArKivze4otk2891cTNP1
         JnYeEh+nf1QK7AwvM7O17LxfnY8eZlVr/NQfZkqkTA8gjZHc4M9j/Qbq+6NMEwa9cy0E
         ofIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572811; x=1799177611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hlHY3JGKpiPUVp/UCw5JFaAAukjoYNCEMdSY/jsq86w=;
        b=TNxAv16PJ78E2gXJGrUo3cilzg7wcXhkXljCrkAFb/vtQrPAyjq6MZ4JTKlu6YH8EV
         J6pOSoU/HqjzGLaKxZy7Mgb3MTsqWOU79ZsJ7IPdyovdpwyGZF86ardbS9yVIpqpWOk/
         BY8cvD9kvoUz5PnCb2vnH1J9zUBTcTDi15udpyULFKd4uMUSx/N1pr6f6LXiFn0gjkrv
         kY+HP69+x3FC1QQc5XqNOmbPlYFrC7ikFugySDvs97BFkRw75ubdMOL87NDf2JIn/LGj
         5Q/0UH8Kv5mq5i3IwfISjej84lVBqYvE9XaZvu97Ad5ZbFXNT8H8bB1/uKbuUn909wcj
         pHcw==
X-Forwarded-Encrypted: i=1; AL+hErGTOe4p+RDR/IRLQjvsKtnUajJsYE/XeVxs70T1duAnhmWGXxyMcpT/6YboUzFuokDhF28=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN/KBFJ/bQMAFtR3KoS+S2ODtXfGksjwjglBsdipjdUQUcOBNS
	5nqy41xg0hiLxqeqJkzXUFTeIKuMceVWceZjxelzk7NP4FWrOBQuq5FO
X-Gm-Gg: AZFdTZf6Ke9nAGyxNgCo57rlUsX5fV2yQKrQS8XkgarcCvqKJLgTIk6dRFKQXMHay4N
	0F7Hca0eAgDiyrU9hXh+c1h+XMMqFhtW4nlWWpG6cltNxoqO8YQmdis8RUMpNncYnA3yId8LHE0
	DIaBzb8ccQDstfnXoU6O5XN7J2sI/byUihp53rOGQrjGdMm5hm4+ZXkHQL6hZZFdxtAVNlC1iIp
	koXkIw98k75mbxjoRsnF8f6IEfXW3t97j80mj8QPYEzFs+zPbAPVHc4fzv6AZzkKMLHcmKy7H8C
	esi+xivUwIdrpkEeXLVBNJO+59UGOOApLr2VW7vQHLBXs4EDpKMD9PH15oYQ2KN00B8F8TByPEs
	s4b5inlFZTWzIaW5esKRmQsW+fOPpFi8UCIK4eGTDLJUu3O7mFIySvhsjH8jJW1M5L7ASwsuoPp
	/YMTpHRnSwntlftKDl02YYij1gQRrWZ7kKEM/Fw/hrgrZIbP4PvYpaT52D8HaVeXllHa4pDyUPj
	nn8i/4EEshZNjoItH/aYnunZG1MlVRSzr3JrEn42DDwHNIMx1ejOWbxciVousXTHbtVlifZ54tT
	YjqYIVkl0AThu/WsZTDgj0UVlYUkR5NUEeJYZiSomtpT5XXgm8CkHQCx0u7jznzNTxxv+hXBRZ4
	wKuUCREy1+0Kd8+3kCvyTIPi8MTd1ZiESlVV65j0gTup2ZG24SgSOpH7jPqnyZ+4868tvl6n+Qk
	EM4Zk4UfqizUHHJ/VT+ocUY4TaJch2g5SXyDhFLiYEGA==
X-Received: by 2002:a05:6402:1f84:b0:6d1:d898:7e32 with SMTP id 4fb4d7f45d1cf-6d2ffda3784mr13192046a12.33.1798572810744;
        Tue, 29 Dec 2026 11:33:30 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2ed85041bsm7252522a12.6.2026.12.29.11.33.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:33:29 -0800 (PST)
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
Subject: [PATCH bpf] mips, bpf: Do not count untaken tail calls in the MIPS64 JIT
Date: Tue, 29 Dec 2026 22:33:16 +0300
Message-Id: <20261229193316.1130140-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

emit_tail_call() decrements the tail call counter in the delay slot of
the bounds-check branch, before it checks whether the index is in bounds
and whether the target slot is populated.  A MIPS branch delay slot is
executed whether or not the branch is taken, so the counter is consumed
even when the index is out of bounds; it is also consumed before the
NULL-slot check.  Either way a tail call that is not actually taken still
spends one of MAX_TAIL_CALL_CNT.

The interpreter does neither: it returns without counting when the index
is out of bounds, and only counts a tail call once the target program is
known to be non-NULL (see commit 3733f4be2870 ("bpf: Do not increment
tailcall count when prog is NULL")).

As a result, after MAX_TAIL_CALL_CNT tail calls to empty slots or
out-of-bounds indices the JIT refuses a subsequent valid tail call that
the interpreter still runs.

Stop decrementing the counter in the bounds-check delay slot.  Check it
without consuming it before the NULL-slot test, and decrement it only
once the target program is known to be non-NULL, so the counter matches
the interpreter for both out-of-bounds and empty-slot tail calls.  The
same NULL-slot fix was applied to the s390 JIT in commit e4094d56c559
("s390/bpf: Do not increment tailcall count when prog is NULL") and to
the powerpc64 JIT in commit 521bd39d9d28 ("powerpc64/bpf: do not
increment tailcall count when prog is NULL").

Fixes: fbc802de6b10 ("mips, bpf: Add new eBPF JIT for 64-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Tested under QEMU (malta, 64-bit MIPS, MIPS64R2) with
BPF_PROG_TEST_RUN, comparing the JIT against the interpreter:

  M1     1 empty-slot tail call:
         interpreter 0xb1, JIT 0xb1
  M2     33 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xb2, fixed JIT 0xcc
  M2ctl  32 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, JIT 0xcc
  M3     33 out-of-bounds tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xb4, fixed JIT 0xcc
  M3ctl  32 out-of-bounds tail calls, then a valid tail call:
         interpreter 0xcc, JIT 0xcc

M2 and M3 are the two divergences: the interpreter runs the final valid
tail call while the unfixed JIT rejects it, because the JIT consumed the
counter on the 33 empty-slot (M2) or out-of-bounds (M3) tail calls.  The
32-call controls run on both, confirming each divergence appears exactly
at the MAX_TAIL_CALL_CNT (33) boundary.

A chain of 40 programs, each tail-calling the next, stops after 33 tail
calls on both the interpreter and the fixed JIT, so the limit itself is
unchanged.

 arch/mips/net/bpf_jit_comp64.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/mips/net/bpf_jit_comp64.c b/arch/mips/net/bpf_jit_comp64.c
index b729e5cd438f..84852e70c8eb 100644
--- a/arch/mips/net/bpf_jit_comp64.c
+++ b/arch/mips/net/bpf_jit_comp64.c
@@ -574,9 +574,18 @@ static int emit_tail_call(struct jit_context *ctx)
 	emit(ctx, sltu, tmp, ind, tmp);           /* tmp = ind < t1          */
 	emit(ctx, beqz, tmp, get_offset(ctx, 1)); /* PC += off(1) if tmp == 0*/
 
-	/* if (--TCC < 0) goto out */
-	emit(ctx, daddiu, tcc, tcc, -1);          /* tcc-- (delay slot)      */
-	emit(ctx, bltz, tcc, get_offset(ctx, 1)); /* PC += off(1) if tcc < 0 */
+	/*
+	 * if (TCC <= 0) goto out;
+	 *
+	 * Only check the counter here; it is decremented below once the
+	 * target program is known to be non-NULL, so that a tail call to an
+	 * empty slot or an out-of-bounds index does not consume the counter
+	 * (matching the interpreter).  The decrement used to sit in the delay
+	 * slot of the bounds-check branch above, so the counter was consumed
+	 * even for an out-of-bounds index.
+	 */
+	emit(ctx, nop);                           /* Delay slot              */
+	emit(ctx, blez, tcc, get_offset(ctx, 1)); /* PC += off(1) if tcc <= 0*/
 						  /* (next insn delay slot)  */
 	/* prog = ary->ptrs[ind] */
 	off = offsetof(struct bpf_array, ptrs);
@@ -590,6 +599,9 @@ static int emit_tail_call(struct jit_context *ctx)
 	emit(ctx, beqz, tmp, get_offset(ctx, 1)); /* PC += off(1) if tmp == 0*/
 	emit(ctx, nop);                           /* Delay slot              */
 
+	/* The tail call will be taken, so consume one from the counter. */
+	emit(ctx, daddiu, tcc, tcc, -1);          /* tcc--                   */
+
 	/* func = prog->bpf_func + 8 (prologue skip offset) */
 	off = offsetof(struct bpf_prog, bpf_func);
 	if (off > 0x7fff)
-- 
2.34.1

