Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572793;
	b=XAPsJITyFFG6lEkOQy7QHNaGNoxz2Btb90BZZproZuDcfyznGcyrM5FF/KQlnBG5BVGX
	 P6nZCcXuZpDggERlBp9QuUE3hlXr4oHs8QZSgPkpHxYmC/bqb7P82yyvFrYCYfInmZ6tb
	 OxZu5f8OMn8fY8x/urOs0T4qkKZvh7zkRYOWizrMfJivNwWvA9Nu0HCJcETUXpVFB0CvF
	 htcmjyhg7PJRjA+jvpPF+VyXl3yUxYXAKK6Elk5iwGJ7Hs35JTIS+xsrPVnLb5FbKK0VI
	 Wvxlwq01q60bzAd2iZWsSLL5RRH+tKf49OlFHEH32O14zBEGS4u8jwJ2zbbTZ1/xEvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XNoeLc0KL97B2oMUn+4/MPPhzO+m7PIOQSAe7c07an8=;
	b=ebDChG0mSDom0u7e2gxZgxl6MFSwLBqae0ludViWqHQVLNms8Fr7X2fSWPjBvCNihd0f
	 tt8AvGlU/oEW4kFjt0jEHKmoUDV0j23piO1ST4PoJnh3GhSp924lOPkKWZ9Xkod73PRsL
	 4wZKhT29ru5X3Gafv2Lay9YmE7GYrXm2qQ/BFsFh0yw+7PhkAW8bh7PQiTYVrEy0mo+TH
	 x+9jw5ha63swPJTw47O8y6hPd41bBD9o5zT00eLMir4MJdfRlgPUdfkwDodohNq5Vpg2A
	 aYpRiBwcAHnk0lfyYkeawEtHgBqw8fpK4ANmjUCOxksKvkuwuNdSUwtS6WvP6omGcLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs2d7Hjg;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07EE7606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 19:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07EE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs2d7Hjg
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so10396211a12.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 11:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572791; x=1799177591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XNoeLc0KL97B2oMUn+4/MPPhzO+m7PIOQSAe7c07an8=;
        b=xs2d7Hjg3A5GRMdebSevj6Zcz6nua/mXsvsij1h4trf9fukR/hUAMiP2nGnsz3X6di
         m83IfkNYcPJJncLw0lLmOBoarQYjbaXMe4sfk+e9y9xabx/9kZyyeTaSm0BIt2LObYTp
         C421tIbFDM+2ed6L8S1Rgyxo+1CQXBPg9KbcTqjcrkkSbcYC/TJu2vtPIEl4rAU/ErTq
         8KHYl8PvYJhC1d3UHzZNRc32aqplblv/abAPu5KfJ6k1Jh7UAmItWDJuCub1GzhymCiP
         dVbdgMSxJYaUBL+E1sh7bV0elx6iDsyQ4Oinlct/JD415TEuoIJg3S0B2HKS6ZHB9izh
         UCxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572791; x=1799177591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XNoeLc0KL97B2oMUn+4/MPPhzO+m7PIOQSAe7c07an8=;
        b=gI+qoczoChD5at7WO1geXBd/jvPBy+TtmLuafHORikoZSZelgp76iJ7nCnPNSOvsQ9
         0h7USi/Dl0bSzJZoIaDLZImZuPoOf72b6pjSXB3XV2he+aO2zd/WdJxXLQ/BTOf38834
         8zXHqSUyTlo+0cA7LN/p5cjsg/EELhtJJskleeCsX6/K9+AsdNumYmT0ywMv1BCTbrx5
         fIj5KZLfnLjfHASeBP4MWHYXHB7sJC3sJ2w3O3I7L7cd86A08LEsBg03lvT7qTOW04yF
         k+ppVhMnTukr+NfPBlSgEHOdxhprTuqvCkVOZSjaF5l4+looWwg3kx4IycNI/oQ6lSQY
         8BKw==
X-Forwarded-Encrypted: i=1; AL+hErGnSopDi7Z88yNqHqmIwFbUmNEPzcCgfDjqbOY3t1wnolo4Wzs4EfhgqKlEc3g1Lie+Wr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+cG6C8dyXqt8d+7/V/0wfxYm6Xt5Pg61Gm5nxkQ5/ikW/knUB
	BsF4dhrZLuTaibtDsX7giF9VQ+omxvAlVM55O8aON8bvet4HckZibGvu
X-Gm-Gg: AZFdTZcp4BOvszcvNNeqEO4F8Xnke04OZkTz68K7ru5A8OTUg/Rb6Tq94+z4EmckSpn
	Oaw0CDZ6tzRSvQBJNKp7YaYAbIWfMLscELeUC8wSAy4MFdqOk7sc74Y7Xvul1H+u6sSgLOD05Pg
	vXNb4wKg9dbsHVshsMLixSX4P9lsl+VJMukkL+ztlUVwJr6HbpBmSc/yc1cG7vJtisszodO+U8y
	Awpzv7FBDEBdn/p/Jbyrbxh0yYaQWP5exPaWrZuZJVimvA8Iy80W8l/EGIEesTliTzrs3R1ZUls
	ovkANcWcAt/Rf/AhMxG0qbYmbrKLsD/7adAjlldNF9qNnqiJaG6B0zuiVfkVRxgmgfVclXa1LA4
	sx+fsfWRjsGHNhsX0yqy7ea72oGjAow7HS2pCcbl45kCSjWjdBXdGzWtoqhQsCEoBlFfg/JCamX
	FtbRuTA3Q7/qnHUIkIOsb1Qsz4hM6I1FD1TGzLdfGybLunmrpZTABwJJ6Bx6XcvcrTyerrY1gLT
	hZ/klwv+Vd8z6QF3Eez6on9mPzpSlyFJLWGKCL3Ui/As7gQnF1VXfId2HJVdHNFEfEz81JesI/1
	bA6j1tPw/my/Xv+puB9mRW7WNf06e5kXJF4svRpdBOPxc246I4274247lgHlqUzvDjETJ+HApgp
	OtmktHUDspqkKCOMm+4jlkIb+8s2Y1nu7Z8wIatkeoJeFRvt+6CpI1e1j3uPPdCYM4NbTdhtout
	b6uNUc1g5Bnqx1e2rfw81Q/GA7rFiznZc/Vim0zSft5gYkriV65R8B28gJsfkHuQ==
X-Received: by 2002:a05:6402:c4db:20b0:6d4:e9d2:31f1 with SMTP id 4fb4d7f45d1cf-6d4e9d2389dmr6054887a12.0.1798572791221;
        Tue, 29 Dec 2026 11:33:11 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm7966090a12.25.2026.12.29.11.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:33:10 -0800 (PST)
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
Subject: [PATCH bpf v3] riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT
Date: Tue, 29 Dec 2026 22:33:03 +0300
Message-Id: <20261229193303.1130041-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229170450.1029249-1-utkuerol71@gmail.com>
References: <20261229170450.1029249-1-utkuerol71@gmail.com>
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
Changes in v3:
 - Drop the stale "tcc = temp_tcc;" line from the comment above the
   epilogue jump; there is no temp_tcc any more and the new comment on
   the decrement already describes the counter update.  Comment only;
   the generated code is unchanged.  Spotted by the CI review.

Changes in v2:
 - Correct the Fixes tag.  The in-place decrement before the NULL check
   was introduced by ebf7f6f0a6cd, not by the original RV32 JIT commit
   5f316b65e99f (which committed the counter only after the NULL check),
   so citing the latter could misdirect stable backports.  Add Cc
   stable.  Spotted by the CI review.

 arch/riscv/net/bpf_jit_comp32.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
index 46a06ade30ea..3931adf5f78f 100644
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
@@ -831,10 +835,10 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
 	emit_bcc(BPF_JEQ, RV_REG_T0, RV_REG_ZERO, off, ctx);
 
-	/*
-	 * tcc = temp_tcc;
-	 * goto *(prog->bpf_func + 4);
-	 */
+	/* The tail call will be taken, so consume one from the counter. */
+	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
+
+	/* goto *(prog->bpf_func + 4); */
 	off = offsetof(struct bpf_prog, bpf_func);
 	if (is_12b_check(off, insn))
 		return -1;
-- 
2.34.1

