Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572797;
	b=nZ3NXdVLEaK/fzn3dzwiKc2v18cG9ByyRqSpfiTa5r6G2Mcux4f5O/KAPtc7hdD5JW0f
	 dx6EuMDV7IC9n2gtaBsQQ00U0k22I1c+ArDPxAwzzkK7BYcjgewF2oFfw2/tsTXaFFtFJ
	 /duHj9pssUmx0B/p6KE3Fv602IQjHWiI2q44CyktroLjdmKvAlzB3j+S8MqAxhjaT3o0l
	 iezxWlyFD90ZuE47VYQOH0QOHa81fUjEuPpCj5EWn3ustRL28TXKx3KbS5HkT/bVIBH5g
	 L14jzghWO6GSxLNyeA3BcxZBM+nDnhm16Mz10BXwVXKXSWshRNt8+lj9CAA8K8ebN3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CBNGvpdR8BftN/gxxVi3drt8w53xBAlPdTrMJOugmPk=;
	b=ng9Q8RLIq661IG+wV1kaLXP9MFyTV4CeZN2UgytWdxxe1qitSDr4fK6xQREGh2ifhGbE
	 EkDAdxz3k513KlgylnQXwCXHWYNQGOTIszsHHSSK/+/COQpWcjkudIl70oMlwi/meB9Xg
	 E4OLu0VDosB2eSB5qoNwEg+wpvFBB8faYnU+bVj2vlPHGGvQ3ibrWS1YLCiMdAVPmRGfu
	 YzOZZSSdBXwIDnEuYBlkjRFZjJM/4z+7qJA7Y7UyYd13uZpRvQgonpmwT4EjB4S/atbPY
	 2O/kiu6Sf/3CZqQ+0+vSqXAtOCFWEAMJ/0rxhhWZrcAczjxHvLjsI9gFjfn5aqRZQmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jh9hBjTI;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5814D606A68A
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 19:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5814D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jh9hBjTI
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c59da68672dso1042343366b.3
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 11:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572796; x=1799177596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBNGvpdR8BftN/gxxVi3drt8w53xBAlPdTrMJOugmPk=;
        b=Jh9hBjTI2a0MQRDpLqJxxAYjZE3sS3DYzsQu6KvDCsTSPO5VGT/vGbTWfUQenAhNFT
         eN03qwa9j49X3QWerM/+xoMpbBCiuSGh0nRlInOOffb0CUtrXNp25Unks5TplNqsq3co
         B1+NafEi1KCj4nK2aTBrKObAb61O8NdtUvtyHj3XfEQKRTRK4lfmRYCP0LdlCQ+CRqH6
         v6bV1LpiTDMyrkihwTeGY6wqnPh2nrOf1Gyw9qQtHZ3y8LLI4hVwd5vV6F78eOynuXw/
         Lj3xzBaTBZ50Ywyq5PVyZTS7VSotWzusg5cXXYvI9dnMyhhnwJUWwt5FmZMPMIYfaUkh
         8/kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572796; x=1799177596;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBNGvpdR8BftN/gxxVi3drt8w53xBAlPdTrMJOugmPk=;
        b=xpcLkONdF3XR/eIR1AWYJ3T9BcCRFnkfi3Dgeo7YwE0Uc2sSupmKJZ7Oe00DxSt8mX
         kDgHnN8ItSyU3+SLQ5/A2O201CD50kcnSEsh5m7CUvWL84fDIirciFcb++Dy7Ea+FkNz
         9fz1/FL5337voD9xz7DKJxmxD29iJOSiE89DTJnqaIEMRuKRbpVtycPTjxineYLk5sCX
         1Ze2E7zx3i07jMNn7dVf6bko/KGigmjH1gPjwa64WkUe2Tu7tkbu6XAw26qct1Qnt9Xi
         xygtg9vP67P4558FwA1msbfQhDnvtudb0Z1SoaE/so0YXB/om0ZOmolu13fjfTgYYYfK
         GHXg==
X-Forwarded-Encrypted: i=1; AL+hErH2/u77Q6sJF0xaVybTZyE7XW7Kuj4Hhu+YiviZSSvo2lRrvKhtquronLdI0U8Wlap2lFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVtCTaP3MbJtCkeNwBz314ITPVP0D/6CpUVJI8d+yASC+0hNDi
	IWHlAchBfX/X90tNAN3KYZhYoK2B7VUT33pMk2QxPzSyiuqtN7PPP0Kx
X-Gm-Gg: AZFdTZeN6/hFWx1YsvpoqnHjKxH6M28o2ZV02DXfXFyGMFjoQ4aNLZLMok2lsoPVS8N
	Zz1vnhy7ft88iadG8lQRsImHO6xp3ov5qxJ3sUkl5UR2XSlR8UdooGdaXHxgcVnYbRrU8W7dWmt
	cvoR5oi0Nv5XWORLvYOLpXwnU1h2rE2+EpqoLdQodarsdeTVzmOgvxG2/RvNbhocWxw4d3BRHe6
	Rii9O8j1YammcI9iTmUxc0h/TJfHItwLFL8ZpMjxlurPZwu4D5ojFXmqySQcgby4SlV7vNLyOOX
	i97wfNMVmyceNaAUmZ/x/udAkGkl2eEv5i2nLTuAjS9maFthebE+jUvQaNKROtZp8KvUMbsVND5
	q2RZ+5pg4bOT1R63g7MQPDpb8BWO2qtoybQJHY7qcoOqGxaWOxM6twaLZbaCJo7wdc6xf9ZdBPg
	RWPTB121MBQ/A8MU0SazdO0xCVpGPbjkAcrxMECxLCslRPCPKyR576Qrc2+8rwDOr+QMvYEHSGm
	IiozXyavgdQV3ao+CTJRox5qN1jXVdv3gZ7qjYNwLtaEcQdoxafMj0IRAtV9sFYV0xy09Iaq9g/
	VUiQd+gcMpHlfm+hDZ4Xh2FLTjCSyZVZ99dCFnQQjURNBXPkYOdRNsrV62MFNxy8lNqQ0bbFnV6
	NZhRY/NjCLjRBT7QICLBF4kgUZSKny55Mi1jXRGqRHuNr1pC/ks1ZgqAxHRj+hEmZKqt54dGT6h
	Z7lkXOS9sB3lXrfIm70ko1CKo0bPjxmmobwNfT/jYa
X-Received: by 2002:a17:907:ea8:b0:c55:a19e:e2b9 with SMTP id a640c23a62f3a-c59ea80cd38mr1489645266b.24.1798572795409;
        Tue, 29 Dec 2026 11:33:15 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbd64sm909261466b.21.2026.12.29.11.33.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:33:15 -0800 (PST)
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
Subject: [PATCH bpf] mips, bpf: Do not count a NULL-slot tail call in the MIPS32 JIT
Date: Tue, 29 Dec 2026 22:33:12 +0300
Message-Id: <20261229193312.1130089-1-utkuerol71@gmail.com>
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

emit_tail_call() decrements the tail call counter before it checks
whether the target slot is populated, so a tail call to an empty slot
still consumes one of MAX_TAIL_CALL_CNT.  The interpreter checks the
limit first but only counts a tail call once the target program is known
to be non-NULL (see commit 3733f4be2870 ("bpf: Do not increment
tailcall count when prog is NULL")).

As a result, after MAX_TAIL_CALL_CNT tail calls to empty slots the JIT
refuses a subsequent valid tail call that the interpreter still runs.

Check the counter without consuming it before the NULL-slot test, and
decrement it only once the target program is known to be non-NULL, so
the counter matches the interpreter.  The same fix was applied to the
s390 JIT in commit e4094d56c559 ("s390/bpf: Do not increment tailcall
count when prog is NULL") and to the powerpc64 JIT in
commit 521bd39d9d28 ("powerpc64/bpf: do not increment tailcall count
when prog is NULL").

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Tested under QEMU (malta, 32-bit MIPS) with BPF_PROG_TEST_RUN,
comparing the JIT against the interpreter:

  M1     1 empty-slot tail call:
         interpreter 0xb1, JIT 0xb1
  M2     33 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xb2, fixed JIT 0xcc
  M2ctl  32 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, JIT 0xcc

M2 is the divergence: the interpreter runs the final valid tail call
while the unfixed JIT rejects it, because the JIT consumed the counter
on the 33 empty slots.  M2ctl (32 empty slots) runs the final call on
both, confirming the divergence appears exactly at the
MAX_TAIL_CALL_CNT (33) boundary.

A chain of 40 programs, each tail-calling the next, stops after 33 tail
calls on both the interpreter and the fixed JIT, so the limit itself is
unchanged.

 arch/mips/net/bpf_jit_comp32.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 01f1fec7d9b7..e1153a180922 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -1385,12 +1385,17 @@ static int emit_tail_call(struct jit_context *ctx)
 	emit(ctx, sltu, t1, ind, t1);            /* t1 = ind < t1            */
 	emit(ctx, beqz, t1, get_offset(ctx, 1)); /* PC += off(1) if t1 == 0  */
 						 /* (next insn delay slot)   */
-	/* if (TCC-- <= 0) goto out */
+	/*
+	 * if (TCC <= 0) goto out;
+	 *
+	 * Only check the counter here; it is decremented below once the
+	 * target program is known to be non-NULL, so that a tail call to an
+	 * empty slot does not consume the counter (matching the interpreter).
+	 */
 	emit(ctx, lw, t2, ctx->stack_size, MIPS_R_SP);  /* t2 = *(SP + size) */
 	emit_load_delay(ctx);                     /* Load delay slot         */
 	emit(ctx, blez, t2, get_offset(ctx, 1));  /* PC += off(1) if t2 <= 0 */
-	emit(ctx, addiu, t2, t2, -1);             /* t2-- (delay slot)       */
-	emit(ctx, sw, t2, ctx->stack_size, MIPS_R_SP);  /* *(SP + size) = t2 */
+	emit(ctx, nop);                           /* Delay slot              */
 
 	/* prog = ary->ptrs[ind] */
 	off = offsetof(struct bpf_array, ptrs);
@@ -1405,6 +1410,12 @@ static int emit_tail_call(struct jit_context *ctx)
 	emit(ctx, beqz, t2, get_offset(ctx, 1));  /* PC += off(1) if t2 == 0 */
 	emit(ctx, nop);                           /* Delay slot              */
 
+	/* The tail call will be taken, so consume one from the counter. */
+	emit(ctx, lw, t1, ctx->stack_size, MIPS_R_SP);  /* t1 = *(SP + size) */
+	emit_load_delay(ctx);                     /* Load delay slot         */
+	emit(ctx, addiu, t1, t1, -1);             /* t1--                    */
+	emit(ctx, sw, t1, ctx->stack_size, MIPS_R_SP);  /* *(SP + size) = t1 */
+
 	/* func = prog->bpf_func + 8 (prologue skip offset) */
 	off = offsetof(struct bpf_prog, bpf_func);
 	if (off > 0x7fff)
-- 
2.34.1

