Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572867;
	b=aif4wx/g8UAlK+pkMEVePha/s1gI0GXbOEerY01CMNwT9uuyNxGeipMJjnSCBcBhjiJc
	 Xyqbw9ypiai2GLV9k8T4ihs4eAdRt6QIDlBKgnLWOg92u4ja7I3GKvKCNK2ZXV/f14q76
	 IcbGHpW2Or098jN2uuRz6VAko/lFbc7mg/XrftwN+HOLuA7tvIceHGE5V7NzQb3pddtMY
	 Tn507AzXEXw0yYAzIx0uuMFZp6mKu341N8pdIoSAzgy4lHE8vtaSdZTQJiv5PUbOjigky
	 r+tgkMRI41xMK6lpezZQVED5gkBnIb+233GDvx7EJlPICW/8Y+4cyaTj3B2Td4xRrVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ubU1PVYiAd3HZXc+7oUeBIAtyLc6dbketurjthn8vuU=;
	b=nI7cpTTTxSxnmGNuHQGPOTho/HSEe+mGLGcYBHX9UjWhOni5MAvS9gHOWn7xxCedftBb
	 pLFlGHhmTOhuT8znQbYX7DCu2ju64szVrFlqyLpr33b/i/Ne0HpwXTTl4xDyrzyM9/n61
	 nBK9A2rJ87J5e01ub8UhXXgoxR0Inc2+Ct2tTet/snjkaOllHTJ5Wu6SBRzXi83k+oRWP
	 DW9j8IpHQ4cAmTiDqYLx2Uv08z9ajFWalDtHZXAn5E52nq3oDqg2K7g6C0Wa2/EfEs36L
	 jxbTWJWnD6Az9X08wsTZnFF0e1ENNEbEjmIYUnVyPL6QjSDfUp5zzPRRK0U/AKaZcFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXLiIdhf;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A402606A682
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 19:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A402606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXLiIdhf
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so2202355a12.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 11:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572865; x=1799177665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ubU1PVYiAd3HZXc+7oUeBIAtyLc6dbketurjthn8vuU=;
        b=gXLiIdhfIYs46L+GYYOu7+ErnL9Bb6O1cE3HZaNp0IIaf+UFchE46/WQ7LO35UtM9B
         izHtr1k+A+hZOa0RsWSSSteLqbJDgqfRhqW3LH4tY58kamTvZRTJDsexbgDF3fFaUJmF
         2J3wp2PI+GW5j/m2PY8hbJzHnCAtjV/sgT+p2SAPeacD4qqW1DOi7SruXDA7YY+SnUZm
         MSJtrZxSoInnPaok9WIR0neiq7JURtcHlvgye/p1Y3R2w3mtHxpAyO2JMUXIYmkqas9o
         rBNdnW8CQd+liJlxkO0P2C0UvJRSLdjeE/6F903ISygWSPsWE+sg+uhTaSkITzBpx/O5
         auzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572865; x=1799177665;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubU1PVYiAd3HZXc+7oUeBIAtyLc6dbketurjthn8vuU=;
        b=l4c9arLwfjmnBjSnbjSPyy6SC8mQljmJ2bC7fGiouAzamR9l6qv41YAfWhz5wpgi+r
         ORBTxcfXgE+q63FWD915UpXCCeHhQvjJ2nf7GpIjV8gesulUtfYFXCrV4e9gR+e7FCmi
         KG4IJ28QJ6NzTdBkJ9+dtAaGrEjwjugDaW82bTHCeSyw54JoRGqgqewym8mSSkq/A3xh
         eWE2Q/txStgi4GTdag9YaAEw504QMrlp2WqPYvXJQu5tWZjK+wNcbmKM6xIxTXgF0f+Z
         sue/rjr/FKfgwBzJnVd34MuX1fkbdjT5mfODr30qcVgUS+uaZdwEuRWj3rrU4IOLhTdv
         BoUQ==
X-Forwarded-Encrypted: i=1; AL+hErGviAOUU4UzY7QS+a7ng+IpXEAyR6fB6ZQ+gNewL4FtcYI4ISck3/Cfsr6BC26UyPRiUA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFItfto8RUS/zKbm9l/0bUGJLPWdEgr1JqUWzRR6orr8ZcHv52H
	PniHbOd9J6vopxcohbLJfIpSfmHuw7ukOOEOCWHi8LW3hRkuN1uRuJmr
X-Gm-Gg: AZFdTZfXSTYL/RVi8MiW3bbfeic/ffkZir+GoKNHAKWPu9MX3DSOxLNjhc23cBhXMq8
	a2i9naajRARb5PTWts1VoT++O5+79msblor6bjXl+xhmUFHTzmDaEgLG3J608tF+Z6FMLwXADhC
	MhjzcEy3XaX4uqqMms9eMjZN/grgBNtl3aWYChY/5tgNjhG/bD8BmaVQipzYNnErckoWxwnaFCE
	dqRpITXvwUOLzfei2fXgt7JX1B4L+k9mVU9dbNhL9hfqFpXq8EioDreC2jFxbTMjhLooHnvoxET
	KEOVOC+wN63iX4IkaEIAQBc7H4M4CJPD0TdmWSDfWo2JpDCJkoYWUCVAZ1Uh+aZBBlaPBYNmbm2
	TD4Fv0rQVsek7rTj3NLOh0RyF1bzy7R8nP0gbpcnWtQLwt3OaCI5gVwG+k2QznLYmfCKombGExa
	qhZ/8Cx81Q44AK0yS0T33p0DbtGZUPGdSodwkPvD5tLFh5HOIMn4js+qGOmc96qRWKwVht1nkLu
	N8bOyISpc4dV+KXCchJf0cicTkf9GcDxGrEksIwX/yhol2knPh1h2ZzKaMNOrhpS4sDOoh6I9GO
	DSttgSAT3lz6okpO5KWHuo/Kf5A2ROLTjXcLVAt32YN55E2TNMslDDHxVz0fkEaIQCsV4Alphic
	qVozSni7OFjE0QQicU3gu7BDK3LKDtRhkBU3MtE9MCY0UHtF9F0w3hRRtb48NA1/WBJoOn0IFRc
	a5ob/xvVhmfm3r9+ijy06OE7M8ZYZKfrmaahlEtCPMYA==
X-Received: by 2002:a05:6402:4445:b0:6c3:ad9d:f3b9 with SMTP id 4fb4d7f45d1cf-6d2fed377bamr11959720a12.11.1798572864446;
        Tue, 29 Dec 2026 11:34:24 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm7575600a12.21.2026.12.29.11.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:34:23 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	davem@davemloft.net,
	andreas@gaisler.com
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf] sparc64, bpf: Do not count a NULL-slot tail call in the JIT
Date: Tue, 29 Dec 2026 22:34:18 +0300
Message-Id: <20261229193418.1130257-1-utkuerol71@gmail.com>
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

emit_tail_call() increments the tail call counter and writes it back
before it checks whether the target slot is populated, so a tail call to
an empty slot still consumes one of MAX_TAIL_CALL_CNT.  The interpreter
checks the limit first but only counts a tail call once the target
program is known to be non-NULL (see commit 3733f4be2870 ("bpf: Do not
increment tailcall count when prog is NULL")).

As a result, after MAX_TAIL_CALL_CNT tail calls to empty slots the JIT
refuses a subsequent valid tail call that the interpreter still runs.

Increment the counter but store it back only once the target program is
known to be non-NULL, so the counter matches the interpreter.  The slot
address and the program are computed in a second temporary register so
the incremented count survives until it is committed after the NULL
check.  The same fix was applied to the s390 JIT in commit e4094d56c559
("s390/bpf: Do not increment tailcall count when prog is NULL") and to
the powerpc64 JIT in commit 521bd39d9d28 ("powerpc64/bpf: do not
increment tailcall count when prog is NULL").

Fixes: 7a12b5031c6b ("sparc64: Add eBPF JIT.")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Compile-tested only (sparc64_defconfig + CONFIG_BPF_JIT, cross-built
with sparc64-linux-gnu-gcc); I do not have a sparc64 environment to run
the differential JIT-vs-interpreter check.  The same NULL-slot tail-call
counter bug, and the equivalent fix, were verified at runtime under QEMU
on the riscv32, mips32 and mips64 BPF JITs.

 arch/sparc/net/bpf_jit_comp_64.c | 28 +++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/arch/sparc/net/bpf_jit_comp_64.c b/arch/sparc/net/bpf_jit_comp_64.c
index a2172100dba1..e323740cdd1a 100644
--- a/arch/sparc/net/bpf_jit_comp_64.c
+++ b/arch/sparc/net/bpf_jit_comp_64.c
@@ -852,6 +852,7 @@ static void emit_tail_call(struct jit_ctx *ctx)
 	const u8 bpf_array = bpf2sparc[BPF_REG_2];
 	const u8 bpf_index = bpf2sparc[BPF_REG_3];
 	const u8 tmp = bpf2sparc[TMP_REG_1];
+	const u8 tmp2 = bpf2sparc[TMP_REG_2];
 	u32 off;
 
 	ctx->saw_tail_call = true;
@@ -870,25 +871,34 @@ static void emit_tail_call(struct jit_ctx *ctx)
 	emit_branch(BGEU, ctx->idx, ctx->idx + OFFSET2, ctx);
 	emit_nop(ctx);
 
+	/*
+	 * Increment the tail call count, but store it back only once the
+	 * target program is known to be non-NULL, so that a tail call to an
+	 * empty slot does not consume one of MAX_TAIL_CALL_CNT (matching the
+	 * interpreter).  The slot address and the program are computed in a
+	 * second temporary, leaving the incremented count in %tmp until it
+	 * is committed below.
+	 */
 	emit_alu_K(ADD, tmp, 1, ctx);
-	off = BPF_TAILCALL_CNT_SP_OFF;
-	emit(ST32 | IMMED | RS1(SP) | S13(off) | RD(tmp), ctx);
 
-	emit_alu3_K(SLL, bpf_index, 3, tmp, ctx);
-	emit_alu(ADD, bpf_array, tmp, ctx);
+	emit_alu3_K(SLL, bpf_index, 3, tmp2, ctx);
+	emit_alu(ADD, bpf_array, tmp2, ctx);
 	off = offsetof(struct bpf_array, ptrs);
-	emit(LD64 | IMMED | RS1(tmp) | S13(off) | RD(tmp), ctx);
+	emit(LD64 | IMMED | RS1(tmp2) | S13(off) | RD(tmp2), ctx);
 
-	emit_cmpi(tmp, 0, ctx);
-#define OFFSET3 5
+	emit_cmpi(tmp2, 0, ctx);
+#define OFFSET3 6
 	emit_branch(BE, ctx->idx, ctx->idx + OFFSET3, ctx);
 	emit_nop(ctx);
 
+	off = BPF_TAILCALL_CNT_SP_OFF;
+	emit(ST32 | IMMED | RS1(SP) | S13(off) | RD(tmp), ctx);
+
 	off = offsetof(struct bpf_prog, bpf_func);
-	emit(LD64 | IMMED | RS1(tmp) | S13(off) | RD(tmp), ctx);
+	emit(LD64 | IMMED | RS1(tmp2) | S13(off) | RD(tmp2), ctx);
 
 	off = BPF_TAILCALL_PROLOGUE_SKIP;
-	emit(JMPL | IMMED | RS1(tmp) | S13(off) | RD(G0), ctx);
+	emit(JMPL | IMMED | RS1(tmp2) | S13(off) | RD(G0), ctx);
 	emit_nop(ctx);
 }
 
-- 
2.34.1

