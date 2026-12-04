Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367600;
	b=pGPXk1a2LJmWQsmAc0W/ueG6MOCkQ7T/Dziy9F9iLIPJR7uEiL35MP6RR6AJhcbaFL8O
	 uUJ3C6keIudl+e2/zMawazEXYga8uxP2hyP/HR8dmtJfb1MT8/Ttkmg6cS4opLPHLZQqi
	 pAr02bhgUbFd3aZKIwcuMu4iZjnf9bAasnRvuwiEJqs9OH7kegxnpsyRkSoeWS3jnsykW
	 +522BCMzhhssinF10wx1LoU02re02i8SYvuoQgRTRWhnBjOllhPfyGWYnmkMdWVCVuzNP
	 4HCqtYov/Toruz2sRs0pGRe2JZRMTXy6jMwxEhtJv1trQxharnDAAo3WW6r7qty5zyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H/X/1omRLca0ck+96rBPsuT3wtniEgIrwD2UKGlevkg=;
	b=FLt92EheBpQw9DqKQ5uj1hPx5svCYw45VstkcsAHxLs0TgYfPSvQh0Id84PbxVNAFJU1
	 j04H0PiuXjCGaV8a1Ox1WOgUZURXlz0xh9vAwUsauT8r044lqfBm9/sdFKQjoBSkq1qHo
	 iTx9eyJ2gNDqIe7tJLFkuowxdLXTGU4mVabQesf3ZJzND67T/mIW6hB790NHzzKmZTdtr
	 IPExQjqDDhyrAC3deMKgVWd3cc5mWfWU0aABgUgJ3jTxC9H6uJvdJXxglwrfbbH+TAn08
	 gpTlR4itXfFxLOUZo7FqHE4BRXt1/qPITlnWMkcjHmoga+zKIqPo9n2UEApwfcRuZFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpzwiYr1;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DE9606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 07:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DE9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpzwiYr1
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso481185b3a.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 23:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796367599; x=1796972399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H/X/1omRLca0ck+96rBPsuT3wtniEgIrwD2UKGlevkg=;
        b=CpzwiYr1yJ7Gwopj+6XpfJTk17AZglDbhRulvCxA/r83R12CzhrHfqd64Vpd9manrT
         wy3DReLx8HeBSwdQUpkrjU/26m8mf69Snvb0S2fKTBRyzUITeH0bUsXkPMRi+JtBwkLP
         wZNTWUCR5b1yQ2q2J3hIRGpyDvnY1UffYcFYOmr7fN5Qw8PuFjepFcATX3lfujhft7dR
         jV/1bpEBEv4SKI504zZkddfKOvs/t+yIfkJDMzwlPPpceUFPYMuv8o9Jy/+viyC2ex/D
         fsp/GLbS6MrrNuipko7XHwK3OFssTSCHAEULWU773Z3bM+NGy+SJ8utjGjvt07Wu827b
         F6mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367599; x=1796972399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H/X/1omRLca0ck+96rBPsuT3wtniEgIrwD2UKGlevkg=;
        b=yIH3HmL2PQdpXDEZDMEfl2LRvIsu1GYT7ke3uqNuQcRwN4F363r64WyUayPBV56EMT
         4h1Tyhm+7N2/PJC+VDutHKKBfHfinsgB8nGcMvDuyH+KEKk+Zc4JJQcCJbyqAZiK1dmX
         9xu0AoFMJzayUjXHkG16gg58XcED38rsqCe7bVDQ//hRSTTPVmy2OQLts9meYZ1+J/Co
         Dd3Z9wk9pm3gha9Al7P6KxBYvNsM1KMtwWSqACGsyD9571bsZ7Lr7tJMuZhdRu4P88uK
         ZL2J4gFCp06ekSuzi1IXoRtvSlWWsJdK8wYtGy/4tyUbnyHAe+AT85JxqROkttgG0d5A
         GS0g==
X-Gm-Message-State: APuU4Z9HqQ4BacK4yd69gLy6A4hrRWwQwbseX1ZQOMEPgWA5nX+wA7tu
	xSKsNK9mIfNjUQpK1mCrBO0ff7BGIEYjO6198gHAsXgWeOZ7412xioSjcQFtV3rTFfdkhw==
X-Gm-Gg: AZFdTZcuhX2BBiWNwoxWQSn5Tl+K4EygYd66mx0IivGtMHh5AXQaUIvT5OWV/QGwrcN
	gdrLlsbYuYDtrC59hG/DNdR+ptNWjpw8P8P1/oDLeUt3Ec3A6hv9Sg2qc7r8z0cwLggurnwohK+
	lNXBiapwtEqoGJw0edlInN8awlK8+yXruufhfg1uxAFt+cu4TmieSMzx5Qe/NedTFOxeyS+/miG
	vs5PziazZBcZXEfGP98AfHrXNqF/DHpylWyF35ODryRY1G/UdTKqCjbAAJsPGYbNGOnmwvDguo0
	WjbwSt8GRsEY9D+Y2PT9ZekIzviVWE8qejd3qfDRlLDiPDT6CnF6PIQE0DSaGAqu0fp189xdhL0
	1Aq+RJHGuhktObOoegcTcE0ECwbf5j2yPRfiscGespkRen9QkHtj1GWFmRVx0G/UCnrTCbuRSzr
	hVsNufGCd5tCSLwFvFDR7/SSZctqnTkOuZmNtLCfS+4YhlwKanSqnQ2QAiZcBQerX+bl/BL8Y7P
	Qxb15XiI25w3o79Pe4TuPEzDmESdcnHxHtxsImED5S9BXnBz0QGGPCCm/J28ta5lgixsUQkqL4f
	pDnQJnWz/1q0FHTngdYsuD6+Q3xt5yJuwmx+M/7pU+Nak9jRp6VCDXY=
X-Received: by 2002:a05:6a00:10d3:b0:89e:43ee:6541 with SMTP id d2e1a72fcca58-8de2d42ec09mr1122743b3a.34.1796367599427;
        Thu, 03 Dec 2026 22:59:59 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e9b4bsm846019b3a.16.2026.12.03.22.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:59:59 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	deso@posteo.net
Subject: [PATCH bpf-next v2 2/2] selftests/bpf: Cover CO-RE integer type differences
Date: Fri,  4 Dec 2026 14:59:06 +0800
Message-ID: <20261204065906.1256-3-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261204065906.1256-1-denghaowen59@gmail.com>
References: <20261204065906.1256-1-denghaowen59@gmail.com>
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

Use long long in the type_based___diff fixture where the BPF program
expects long. On 64-bit targets these have the same size and signedness
but different BTF names.

Include the comm array in the local task_struct for the kernel case so
it checks matching plain char array elements across the BPF and kernel
builds.

Codex assisted with applying the two test changes from the review and
running the CO-RE regression tests.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 tools/testing/selftests/bpf/progs/core_reloc_types.h       | 2 +-
 tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/progs/core_reloc_types.h b/tools/testing/selftests/bpf/progs/core_reloc_types.h
index 6d758e74b..d8b4b5207 100644
--- a/tools/testing/selftests/bpf/progs/core_reloc_types.h
+++ b/tools/testing/selftests/bpf/progs/core_reloc_types.h
@@ -990,7 +990,7 @@ struct a_complex_struct___diff {
 		struct a_struct___forward *a;
 		void *b;
 	} x;
-	volatile long y;
+	volatile long long y;
 };
 
 union a_union___diff {
diff --git a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
index ee4a601dc..31e6f4ba3 100644
--- a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
+++ b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
@@ -37,6 +37,7 @@ struct mm_struct___wrong {
 
 struct task_struct___local {
     int pid;
+    char comm[16];
     struct mm_struct___wrong *mm;
 };
 
-- 
2.43.0

