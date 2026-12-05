Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432741;
	b=Ws5UNL1dir461/0fbLHQBuNpUFsYGkIWOlT/CvSpGPSXbyiPBAoRfqzbhboOFqMKYw/m
	 KS1XFW/9uAmq7hugaBQyh06ZDuWzeEE9XB6/81BZ8JT/AzC8ih2exufoz/bVJ4RmhYZtn
	 PVEASsiXEnZFJQkas2APAUXLUNbsngty3K2d7aMl5YkwIt3AtMHaJFkoP7kbp7IEj0ZVb
	 nqX0dLD9KWf5HRYBRBUGM9vHhRs8wb3S8qjrijunhKOOmZ4D+RotHGuyDkM9gOsLcunhj
	 Pb4IudvIG4+UmVYhfWrO2ol8fOVtVoXwNwt7S41KjMHVFw2oEczVI+YWsdxnAuwmtYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U4T1+biDWsW4I49GIUmS9i755bRgGf0fb9Qghv2qqFg=;
	b=N0sx62l4REE7zxfhMWvnDxX2ZrOUOnSEokboDiDCeEOJ1/2Keb1Ua9RboPgzd/ldmuFV
	 Lj8FUbS8LHUgPDrEtr4Jz4UOAeQ19wmUmRYyHzRMssIfO4RD5si06oVMtwJU+Zne3J5S8
	 J+ET79Cq7vMU0qtNXfTLNtQI2jgTORua/91JPzv068vDUzkYNEHCHJMOGst8LcStJG0O0
	 kpMfEkxxejjDPYF6hhm/RuorWZj7crneMiNT/KExGYKbyi1nXkoB17K78tdVdjFAYwHP2
	 4YfD3SFBZceBmiDDnV18GEdqPkxqsRF4bCEI/8WyifViY8wdC1IAbxEo1zZ3YXcVCZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMzwsiDO;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03148606A33A
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03148606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMzwsiDO
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso768164a91.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 17:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432740; x=1797037540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U4T1+biDWsW4I49GIUmS9i755bRgGf0fb9Qghv2qqFg=;
        b=lMzwsiDOkVO96eM7w6hePNceyA+653S+y5EyNg4msTr+041pTGLI8ZszExjMLw/Kpq
         h/6AsnWyQ5tlehemp4JloUJOI7B0z76VtjUzpD80Vql//EyZ18HJ9OTbPFsfcfL6d672
         PGmlQBZW6fJsyLoPpJNNCbkHtDIFS3LaxsXG5408IExhDn6L+GENJ2d1YI0JiqCibpm9
         f9/N3EUMvrDTCVpTfAk+haa54pcdnzyTXtorSck6XLUODZQVUceyi4v/aw7lxrWrrtCP
         JuB7+U0xb8R/amFUwqFvcc8TMIcZ4BHL62/NapBr4jr0XFktYMc0xWoAQPnJLH/b9uYz
         TpFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432740; x=1797037540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U4T1+biDWsW4I49GIUmS9i755bRgGf0fb9Qghv2qqFg=;
        b=PU33QoQLLuZNzRUs1V8MKCeVYht36qzML3av5qd/lJeqO2YkFjj/LryMeBDpPNJiob
         oZbd9P1WXb2jRc8J7a9FJrPNkR9O3ciJeq55ID4jmq12fuUc4wd+XjLUcn2k+tYOUg8z
         330wXYzL74dlUVlCB2w1wFNyv7D+o9YQoLcfSXZDmWYlAAxE9WCZ8CXqTmidxTDBkjAF
         9BD20Nz1r5TK9Z12wruNpiO4zCUpL69XCfkyJH4CfHj4z/ZZd73D+wUb5jdj0XufqBkt
         VeXe8SvZS7TIUy5n/Cmu3qU524PtCGUtmXTBe2Mp7VQJ7Lu46i4q7hWGQC9SHC7MbdAY
         hvJg==
X-Gm-Message-State: AB4q+uEkO5KfJWs9hALnqT//H3IFa9Vioq+NBJvemVBOcq/jR/c+kfYH
	bhLVzzDPIn2EOEI3c28T74hfYTMpUlD/mH5+/tRLzSN9DeJYBFFipmIqf+gTEg==
X-Gm-Gg: AZFdTZf/cb5CapuEigTl1ozhU5AQE43KoI7gvrq9r81cgtHndxltn/x3mW2X81XUBTA
	ICzvWKSCxV51skH4nSmeh0Lf6NS8/rT3Lygz/THo1a8Dr3Y7gF+S4Irekr0F45tw/3WXWenAQk8
	1YQn+OVrH7M6BH5J13ym5yaRH86UtM7MnhwMjzBGIKnATUmDF3msU3ECoEQU+L2aQerL7/5h2zp
	CMWFq3LJYSdMI526Vag4CxCOA+3EwsK+j6ydhvGANc6TM23Nn4QPN78lffTd04v3rbZ0uVTuorL
	kdS6QoMwEHnBcD2M+xBTd5PUTyLTJUQexGnWFGHD1byBmVgDcNWhe6TO++86co2P56bkHzZg9m6
	lKxKHBvF7Wlr38WNTHY0kSifc1xoLiKTCNkpfjDQ05u6OnQWUCBm8YtB7lNbNabC3VuW3EOyx4P
	YNssSe2kSYTXJb39zR1HJ3cqvqiUg/H/r66gxvmWFyFXmlu5QjLBgzVAHI7HRXKkQWPVWm4Bf3z
	fFNqprp3SpxHp0msaGJ6oUUrLJkswD2j51k2zHLRkn3tnKVCh2dtfvlarsUPExINpMicZ6MZ4lB
	V8bVUlTXIhQS+AdJDvjM94mPpkl+t9ry/Hroa52aRbZ2e9VlVP3+mCfr/wFypZi9uLq45bY+ROp
	/TFPwdl30a27qWhPvDv2EKzeFh2w5eteOn4ckjo0bbFSnEf0X1X5cFSqs9eyrqgs76ZNNoQzqDh
	66
X-Received: by 2002:a17:90b:6c8:b0:3ac:a203:e092 with SMTP id 98e67ed59e1d1-3b5e054f7ffmr2869827a91.1.1796432739991;
        Fri, 04 Dec 2026 17:05:39 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm6173387a91.11.2026.12.04.17.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:05:39 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 3/4] libbpf: Clear the stack of a loader without a helper
Date: Sat,  5 Dec 2026 01:05:18 +0000
Message-ID: <20261205010519.2565529-4-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
References: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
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

bpf_probe_read_kernel() is not available with lockdown=confidentiality,
so the verifier rejects the loader. A signed loader calls it only to clear
8 bytes of its stack. Use two stores instead.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/lib/bpf/gen_loader.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/tools/lib/bpf/gen_loader.c b/tools/lib/bpf/gen_loader.c
index 9d0009ac998f..7b36a84ee3e2 100644
--- a/tools/lib/bpf/gen_loader.c
+++ b/tools/lib/bpf/gen_loader.c
@@ -136,11 +136,8 @@ void bpf_gen__init(struct bpf_gen *gen, int log_level, int nr_progs, int nr_maps
 	emit(gen, BPF_MOV64_REG(BPF_REG_6, BPF_REG_1));
 
 	/* bzero stack */
-	emit(gen, BPF_MOV64_REG(BPF_REG_1, BPF_REG_10));
-	emit(gen, BPF_ALU64_IMM(BPF_ADD, BPF_REG_1, -stack_sz));
-	emit(gen, BPF_MOV64_IMM(BPF_REG_2, stack_sz));
-	emit(gen, BPF_MOV64_IMM(BPF_REG_3, 0));
-	emit(gen, BPF_EMIT_CALL(BPF_FUNC_probe_read_kernel));
+	for (i = 0; i < stack_sz; i += 4)
+		emit(gen, BPF_ST_MEM(BPF_W, BPF_REG_10, -stack_sz + i, 0));
 
 	/*
 	 * jump over cleanup code below:
-- 
2.55.0

