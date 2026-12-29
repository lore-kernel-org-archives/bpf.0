Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563901;
	b=zIqf94Gs2P8KE0ZbG1ikffjA38devrxxX51ry1PLiHex7culjwYkU5AxjAvDVoaWZj/Q
	 bZfBUmvRw8Wp8gp+Q/wgBcEmVKMwCOKaZnG9xUSysTzIcprM7LS0Zq69RTNr30yYoraex
	 GqvdR7wf6dAnbeNuuJoE/TFuD2TuUTVj1X02+TghvqEdyfR3d06SNqpKfd04fZZFZnFrW
	 FpiYjPKq9jNnTHgn477qni0mmuksNG7HMgKTt+yMxi0L/QSEWu0YfwD2xzTXprVvhfJum
	 Z2ZdKum8yoozXW7yaL14DCNpgaPF9W9Ck0Ejc0kjKkYhiTKN3eFk8dFshJV/99oZooQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I/Hdzu9oZuh+Bbfq+qQqTEezw/WSGvw4z38BQQYdnuo=;
	b=C9R0ZDiB+UJ8lGuC6cL7+GMClUPmVUborA/ZIxc/xkm6T+/2ZoLMIALsGCVa7E67Wvpo
	 TMrz39XHbnJpN6x9gRSk0z2421TZwcBC/YYtb9mEKogyEMvABtTIWnv6LCZRxuk+lFqL9
	 yiN/wpXgYdbpXKpP70hBWA6la6jFXK/jB7iB+CVkK5Ik9n+Nc628PMb6Oxj0/fRTfesHk
	 Fl1u73LBZT8ullHr+DKrX2XAq/lz0aMgX/tlW/YP2wNVMTrvyw0a+SmHv8zhcOzqDfuvx
	 FzAHet4q96G9mLDfAtOMj69PWArTTfRY36VNYzdR3X8TBgJ11Z4p0Us3Gy+MvhcLN5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqIKrA24;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AC5606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 17:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AC5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqIKrA24
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so9017155a12.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563899; x=1799168699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/Hdzu9oZuh+Bbfq+qQqTEezw/WSGvw4z38BQQYdnuo=;
        b=bqIKrA24EILoirp1llFwTh7q36NSYQS8L537EED61s8A92fu37oY8MSbyqRmXcxgt2
         7NK2TYVjaIaz3kalen4KdYCpAztUv59+POUfrfRpHbJgnMnI+/ZKYc0S71iyn5CNRYJ3
         dJD8DiKOzeXMOzifAnup0SiYUJdAO6W1FsluMBvj6lyH38oKlrHMxx77iiCdl0q0pnJ/
         P8AyrO1TnTPcYW8d0CoFHlgbfA91nMINjlntG+VbBBz7CSccbQE/N7qIZYswMhNPIKZx
         sY5nqL1iLI9cD6ITClTvX45aDN7+FCYfo1lGGnTKrqmp3zaGAPDXJhoULw8Gg+PVcUoM
         cjZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563899; x=1799168699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I/Hdzu9oZuh+Bbfq+qQqTEezw/WSGvw4z38BQQYdnuo=;
        b=19ZiT/4zi5to9ez7C8vb1xYYEym8T5PQQ+8LsMvv+6zc8eYaGoFdLJQiFewfi7lQ5D
         P61XLeSup//86/ahAuqpc9s3k5GglxaEa2t/dj9t3RB4uwuUWN/xT10lZ7mzuPvxCAdC
         ZIwk/YlE0Li+TV5NH4Di5wdBEvIY10Cvi4Op9aO84riX1g5+BI+w9QOhywh7SLMJe0TB
         kCNpMo1e3yCViw2FQxqe966h/eEV7H3BRLNE1RCgNCx7AIH4fp3d4z8sIs1CLB2O7Dxk
         lozuNO//eS5d/leDUdPmdwi+0/cYqtgvSBS7y6Ijs0pdNxXlmugR7wpeBppk0NLtMRRE
         Qyfw==
X-Forwarded-Encrypted: i=1; AL+hErGUQJP/y5kUuR2W7xg7MYDPbo+VPNuAx5Q6cHIQhkZFVU2aGnJ5KK/2ZAZooxMK/9rsUyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6w3h5mgeAgEOvXPKKHZNxWk4CdpQEmfcGzzQWdOIgv/J99S1/
	FwnJy3+Mt9Trwgn59g4Z5GRhmH65JFP9170fl8tLrNbvryJQu53VFpqi
X-Gm-Gg: AZFdTZePlOlRRsrgbMd7WtvZaUK0CugsjYYhyMvj7ataeKTIfsp2xdFW8os8JxhweMR
	6tW2wOSVVadGn5njwDNWVzM9cNY2azR0JEBFTRmRg3GIpLrDfiZiPgSBeUI8ygBh5z11bVI11dM
	2cujMLflv4WvgZJQ3Ti/7b2Uc/U0SJiFVxbeiw80hDNlSQfNbUgSXt4A5qHhe/4DYg7Y3G3M8rn
	3/5WVmyDh2puy0Icoq7DIGRCSyoPtaMabDDGGMnGJhKRXzBPglfuIDh8XADJZ1TXd2mEBGlz7Hc
	lSoDW3okjJFzxhKGRa7sgWX5t1kFbSqd7bW5mSijELnz8etIH/Ge3t82zrYeioSUn0JdXRjiT5m
	Gi6PyI83cqyvOFZINjkleT/2XOJW7iwfbSuvM0aTTV6wffe4YYjb8MDyfph9n1JTxoBpIpMxLUZ
	7KGBouq6gUPoqVt4zm1sCy86qYkMaAc3GHdHvNwJd/zC+E+A4bU0ObzM9S0222I89MtcH7bscFi
	AtIYnCdwJ0zvXkaod4Z4F3OIREzjN0UbJJ4wsIWUzQQxLnuWOi/h06+jYsIlVLPbeYPKBtBPWL4
	uoUYvwi7NBBT4rIFYDnpeC+feU/3A5viTJZ/UuUIFv6uPVesZtyHOIXPczaWq3XzH0iU7ORzaf5
	32Ky6iqdS5oEN3Ro1IwanJmyCpVXz78zD4iFuNvWeFnroglt7PpLe4h+nZ4eUgzHitglx9xMKsQ
	tERQ+GG5eERtyL6flW4Qtty9X1KWD84H+ENyovPuaM
X-Received: by 2002:a05:6402:a6c1:10b0:6dd:26a0:6138 with SMTP id 4fb4d7f45d1cf-6dd26afc41amr2495768a12.33.1798563898238;
        Tue, 29 Dec 2026 09:04:58 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm8298247a12.30.2026.12.29.09.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:04:57 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: luke.r.nels@gmail.com,
	xi.wang@gmail.com,
	pulehui@huawei.com
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bjorn@kernel.org,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v2] riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT
Date: Tue, 29 Dec 2026 20:04:50 +0300
Message-Id: <20261229170450.1029249-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229164742.1027948-1-utkuerol71@gmail.com>
References: <20261229164742.1027948-1-utkuerol71@gmail.com>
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

emit_bpf_tail_call() decrements the tail call counter before it checks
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

The buggy in-place decrement before the NULL check was introduced when
the counter was changed to use RV_REG_TCC directly; the original RV32
JIT committed the decrement only after the NULL check.

Fixes: ebf7f6f0a6cd ("bpf: Change value of MAX_TAIL_CALL_CNT from 32 to 33")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Changes in v2:
 - Correct the Fixes tag.  The in-place decrement before the NULL check
   was introduced by ebf7f6f0a6cd, not by the original RV32 JIT commit
   5f316b65e99f (which committed the counter only after the NULL check),
   so citing the latter could misdirect stable backports.  Add Cc
   stable.  Spotted by the CI review.

 arch/riscv/net/bpf_jit_comp32.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
index 46a06ade30ea..e347b2aba0bf 100644
--- a/arch/riscv/net/bpf_jit_comp32.c
+++ b/arch/riscv/net/bpf_jit_comp32.c
@@ -811,12 +811,16 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	emit_bcc(BPF_JGE, lo(idx_reg), RV_REG_T1, off, ctx);
 
 	/*
-	 * if (--tcc < 0)
+	 * if (tcc == 0)
 	 *   goto out;
+	 *
+	 * Only check the counter here; it is decremented below once the
+	 * target program is known to be non-NULL, so that a tail call to
+	 * an empty slot does not consume the counter (matching the
+	 * interpreter).
 	 */
-	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
 	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
-	emit_bcc(BPF_JSLT, RV_REG_TCC, RV_REG_ZERO, off, ctx);
+	emit_bcc(BPF_JEQ, RV_REG_TCC, RV_REG_ZERO, off, ctx);
 
 	/*
 	 * prog = array->ptrs[index];
@@ -831,6 +835,9 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
 	emit_bcc(BPF_JEQ, RV_REG_T0, RV_REG_ZERO, off, ctx);
 
+	/* The tail call will be taken, so consume one from the counter. */
+	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
+
 	/*
 	 * tcc = temp_tcc;
 	 * goto *(prog->bpf_func + 4);
-- 
2.34.1

