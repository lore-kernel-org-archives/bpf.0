Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562871;
	b=E43hAEP2wdHxVSvWTHkOLqhDGQKdTjuW0p+GiYNzWECH6NjhCp49CATPByhzn/5hJUSj
	 rZAgHYJUfzRxgTkK5ycwujp54e+Y9SSQOSJ3tsvaE7yKRSRk+jHIJsCbk11u5E+dkIdYT
	 DdOt9UnPDqKiQIfnExYKYW+O2puKSSlmCfCtAJ6/4YTdmRHRCn2FNOb3+QZCCiseb6Qnp
	 jeKcAUTNSMRuVdUJiBFGfvS6Jex48uk4dAjWJ16oKf2/Yuioa190UyIENHlR9lYUBW6aq
	 D6Z1vLIJtHWNzbSdRctA1M4r4QnkgYz86Ca50gX+8V2P/LSrXf53Ssd6DS5kIgP79GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bDGchIaFGGrRh8QIYrCowU9QRau7SCqm915E3F/icr8=;
	b=buafXmK7hTtNWfy7uHCHix31C5YcrtJ2qVT8rzdIFlV7oRrI53Yh0J48EU0TWRqwmgAJ
	 qf+Mt+YgEeansOACljC6y+37SLl7K8VOz3AVGxv5UJYtgLMlbzsnCo9f6NmGzLD6K+YY0
	 FMhiq6uc8Z2Tfy8/53lqWHyoDNp0a23FTbjbouEIcaBCJ5JGkt3vF+hkkySXvP+kCcCEF
	 /RpDscxMqKZBpDJ/WlPF+S3Gtkzce+/cwy8yiUBV/5Y9I7PEUP1Nl5AYDmDjWJ+zCe03l
	 mzPBOay5agFfG/S9omxBTbMlkP7flEt0DDm7wwmoY6XsOhOMarH5vC3WY5acAmdKAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MqaqXWM0;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44093606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 16:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44093606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MqaqXWM0
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ca0025c1so998181066b.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 08:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562870; x=1799167670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bDGchIaFGGrRh8QIYrCowU9QRau7SCqm915E3F/icr8=;
        b=MqaqXWM0utR1dd0NSec4FzPzPPXpzLezW5SmgjgWiWz7Sww37TUiLd0v0ozYDdbsqJ
         2IIjtOPzKO07DnVZh2/FKsm90vLTaT7ItWGKFuG0odNvuQXSKrwSnV4/x+mUwZ0dOyf6
         zatr+HeaX+4EGS999rvLDITQA88G1Iz5NRE0oWT/+0q5k4DRNDMWVAzEi995Y5qaZlg+
         zLGsB90GJZQ7OmwLd88R6gZEk97EC+j3blsuCXqhotbE7Kq4eisH3VYzZrOpl8bE3DTr
         hILg1WADCAiEEqkvDkBHhGkC9cWSEeYH5fmHN+CcKTCWTH2W5rOnXn1RDGFrNBpp+NEd
         KqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562870; x=1799167670;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bDGchIaFGGrRh8QIYrCowU9QRau7SCqm915E3F/icr8=;
        b=RWGggKYay4yQkP+/odXIQZjkjw8XSSl1iGapXBgtpOaLzzRDdTB0q/crKnBQyQhumB
         O81MvFleIquqLIYU6jJrRIrpISVrRKAkp4FvUZbzLYZDRXZJzRco1JXXQBRrf/f+tmq2
         krpcnv1c7v8rFBgFc2/x7h69DTGNYK4d2oU0fqOZLbp3tzCzfWgRQoTEI/G3l1CUXqsh
         eTy12JtIKIzmb5B/SYMGjoDRPht5Wq5dxr6BAM8Bj/NFMucvqTmhljASAZm6ksII/hL4
         LJ7NFjtBRXymHMAvhMwCpec0I9JwkhAvenYg1AwaSsJB21pAjnLFd7TG8nbnp7BNIgmQ
         OjZA==
X-Forwarded-Encrypted: i=1; AL+hErH/niBRalpMesN1wDkEIu2u1TpZy79gkj5bgL0PHb4eVrOfDUBpDUl/z/SRzD0UXOYjxxc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNCNSr5yy1qtcsSkiJNgKjxgHRZgdPanNbbiuRWdPNxulkCSZb
	DvcGLHEZZoBXATgCwXD5ejX5RSczvZzsxTOFvuAkcLAjw8DFIj7+b8LF
X-Gm-Gg: AZFdTZdmdeARkDJ85y0Oj26pvTLSvsMTB1mcdEm3aIAYF1RkZe7B8LxhNUc8tjbk9Rs
	MuD8n5tIJ5edW6oLMhAkT4N3t3RRh7b7qPgo9atoxxrmnVcp5+PxHVftp9U+4C6ybtw5V/07Q57
	ggHaJWYNXMjVc8wkC4XjFqdqt8OWTf2OHUo0zhrVQRUICLj53livOmSwLJfQ7i6C6N9MT5BEytt
	Zt1cVmJItmDmt4wWDki59U8cdbT7YjoCZYwHI6g7CN18/DOzUBdAoJbdzOi4CbFojqiANyBlnJJ
	IwmFmgEi6y/RQUrQqNNwBdhrbfpvGyP1KytI9QDY5DOf2TnWapGvNOq0FW2+AYwUnbuL22rxn7/
	GUp9azlEgS3lfvKzKZ6eAoe6VfEr6jRhkzDgcA8BD7TPUiHWJzSMWoWGbjRJUP6Z2XKOhLSqgDb
	mmbxul7yZmCZ25ytcGgdKP/ZyyhFcrxaydZWIjmqHB8kst9h/jnNurKXaXKuyYbhTtLBT3bRSh3
	Xwarb8isUQhoAzDLCTUJQWLE+b2QJl3ex4jZ73U5nFdQ/MBPUD3LJMyUyKKhPfQwBIF+/qslgGV
	CQptzeHEWiSzfqCje35n7fWeLpr81BFs2200yJ0N+0XRzQ2c031/eUT7bHf5tQpVHlu7JUt2VtX
	U9SDW/SJ+vXjNgloyIIa4QVW/LWe5JbpFQT9ztKe00EacybshK+cx8hdVcG+/fwH1YLuyMlQ1n1
	tDAXDSlfjvCqVM8rHMToRDi4Swv1hdT6MY2GRfOO1w
X-Received: by 2002:a17:907:85a0:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c59ea82dbb0mr1523824066b.45.1798562869610;
        Tue, 29 Dec 2026 08:47:49 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm908914266b.10.2026.12.29.08.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:47:49 -0800 (PST)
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
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT
Date: Tue, 29 Dec 2026 19:47:42 +0300
Message-Id: <20261229164742.1027948-1-utkuerol71@gmail.com>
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
the counter matches the interpreter.

Fixes: 5f316b65e99f ("riscv, bpf: Add RV32G eBPF JIT")
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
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

