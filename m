Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626583;
	b=GtojMHnXnZu9YwDG/paxS5VptS6JwX410pkrf9PXfwhey6+ccljNo/EDmrIqAkmo7c9a
	 g67j7ZpgJQlKnxY/4OiQYeyzP1WVTZ4Lz9Xrig3QhXRtd4qd94yUqeOW6N/v902uAYsPS
	 HBbATl3foPQQG08pcg8y48CW04SXSy4UR72rhALdPQHwfXfHKcyOKelGBgdvgGhhW9+J3
	 ztCbygumNlOhB3TVq1ECXLzGLlltO41xMvZSRctvtp+fCMr+r6juREp11qnXmcNld4g7c
	 fMhlMPP8HRvzQZF2kDlW2go2v5XfO5Ikg8jCkfCeAUXEQULGP4hKLSfl9EO1Y9ex5Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=goURo+ys6gHf2tvemvLhfGb87FfMpKa7B5jeG4FcZHw=;
	b=Ki41UXYWGiUW1M9TckPoKRPxPyizEO/nTKeL5k9OcKTc1rKDCXR387QQxYdLxN8HdsQI
	 GwwIDXnBcQIYDbd4v9VN57wKxc/PoY9chY3ixMQSjFKdAbu3UKK2gUhk0aTPUvwqmAsn7
	 YUOg1fk/bsjB5asY62Q+8LMpVeMwagbs8BPyqwTVyNN6AqOiGVIkeiBZuFPX9ZJv5F8PR
	 B3BLsq8G+JR2NTSf6UnLfcITz+13hJOsU+8vAB1IBuAmDOxS4794bVyKNeCjtWd03s7Oa
	 IyDIW5/jJkMtMfkpHGxTwjn1S4dSvYQhlhkwf9QFVpVJBhnUC4xAZbhV3Mayg7yeUNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4rjTV99;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7CD606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 06:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A7CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4rjTV99
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so175942b3a.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 22:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626582; x=1797231382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=goURo+ys6gHf2tvemvLhfGb87FfMpKa7B5jeG4FcZHw=;
        b=s4rjTV990KbwR2D0Zdkx5H0QCVBkAUdo90ETJLmhXQlGI+6ZfNi5fjMhsY/uLKOkxO
         86RMdrJSLCjkCBag+Bmqeh5l81EaEZqh2GOf6LfANeoVH3CIzaRtMIGPrDSmGoUyNnGC
         iu9wPZCXSJO4AEezs0mHaIhAP7BsvJIvS+oJ6GXnrKZ68a8XXMK2LXXWUcGmRrWzUbDT
         7DOFWnbselkuyhrDsKWxe0oZxD6zCdv4GupO/KeeNo904nICdxWxTRn9WMIiKTyXD5/S
         O8FpGXoyy8JqGGd7LH3BwaKMTxtwsSIuIVgOaAMhYHsDwhRtGk3LtvP7ZYS+GahebxC8
         gFdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626582; x=1797231382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=goURo+ys6gHf2tvemvLhfGb87FfMpKa7B5jeG4FcZHw=;
        b=uJOWTB4gi08H9q5TjPehV0XKAI7KPfyeqoMP9BFvBolrA+2OAVKtlOBLYbljovWcxI
         XTRTYlXD7lYnvHdABgn9hmBRD9jAC1EucmKkJVZUPAMF3R5M7uo1XzPlblj9DJSrTZHy
         yZsK6Kk7CXehRGJQ+AY0oAbSSebjW0u/076RxqfHXkB3pCoN6ma1iC2/d5OQpzf/WGWo
         APSxH6sToAxExr4ETHDinIEozwF8sf6sWXcBb2yoKrIlklTOscuuRbf31om1kNnIiY8F
         gc8wSJjVtaNrUl5VK0coQ51ryfwGfTgQXgd7tPNZkbPWnBwC7V4gzoRyU8oLUcvWAV0r
         kFcA==
X-Gm-Message-State: AB4q+uEhb8KJldLH8ry9K84EvxMv4eU8epNcKw1bxaVgJD9rIN1U/xuz
	Im3i1V9BrzpiCKpNHixKbtM9oG7/YgWB7Xiu7LxNFM5U2XPFc6DjJboDUxwPdwTe
X-Gm-Gg: AZFdTZeohDEtY1Mx/w41Tsse8aQbCrD/d3rVKYgj3SgNxDcheOit2obiaPl8m/+qmO2
	c3gSTTPdL8IHzNEwJMyimq3uYmBYEGO1xx03KegKWGaeSbBtoygLIXXUsyZLHYfTD8Ji8tEbHvP
	uPi65ckSow2eZ1JtblSo67r/+mMZGSX9l2Wm/ACifuV3eRSdu74tmWjiSZcmwUQUECFArVnCQ8A
	Z5Y6mPBDJpuFFCPdIbVuwSWfi4CVLlsfYfEHoUdwUHY42c6YOPPXkcWGmAmQllW772kytOYiKKm
	rzweQUgov4NexPZlQFhQlvDWw/R6TY6rb0DuAi5hI5gPMcnHdXwfYoMf726cPpzFnG14soiyAYF
	yPCgLlGlI2ftCHLz7eVmMQAEVulFTqZGTA5mjB1FuVX74XrtHYJrELMwQlGOa+o+JJ1usplrTTM
	LO5IhTPzk8tNlDta+buLsOWhlJky4NbeIl33PLqJBMxyGqd78KWGKNLFpAymDC3UVpzBItJuMNW
	oNXWtaHm2CWwZXoOvhYorKSkmuVd6EhhRB14E8prKphdSnD3h8xO1tWezVJHDj6uBBMRZegzlD2
	wjISwLA6UNQkcRLe5ELBhRJX12sHTtB1QLyF3LLnGuj4HvtLG5ixCOWl5YseJLFPin7uYr+25JN
	bh+ViebqaBEL+D+3z9A8xgmDU3JMdm2BaWDe/2KE11Z2rUJ2zHNnGIE5OfgZrySE=
X-Received: by 2002:a17:90b:1b01:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3b5e064a0admr8266646a91.46.1796626582575;
        Sun, 06 Dec 2026 22:56:22 -0800 (PST)
Received: from EECS-EME049-L01.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm15586819a91.10.2026.12.06.22.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:56:22 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	john.fastabend@gmail.com,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test 32-bit results whose range is not computed
Date: Sun,  6 Dec 2026 22:55:54 -0800
Message-ID: <20261207065554.1051065-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207065554.1051065-1-priya13swarn@gmail.com>
References: <20261207065554.1051065-1-priya13swarn@gmail.com>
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

Add tests for 32-bit lsh, rsh, arsh by a count of 31 or 32, and for
32-bit signed division and modulo by 31 or 32. The verifier must know
that the upper half of the result is zero, so that the invalid stack
read after "if r8 >> 32 == 0" is dead code. A third test checks that
the lower half of such a shift is still unknown.

The first two tests fail without the previous patch.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_alu_range.c  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_alu_range.c b/tools/testing/selftests/bpf/progs/verifier_alu_range.c
index 649739cc931..e000bf2b121 100644
--- a/tools/testing/selftests/bpf/progs/verifier_alu_range.c
+++ b/tools/testing/selftests/bpf/progs/verifier_alu_range.c
@@ -26,6 +26,9 @@
 /* The read is not allowed */
 #define UNLESS(cond)	"if " cond " goto +1; r0 = *(u64 *)(r10 + 8);"
 
+/* The read is not allowed unless the upper half of r7 <insn> r6 is 0 */
+#define UPPER_HALF_0(insn)	"r8 = r7;" insn "r8 >>= 32;" UNLESS("r8 == 0")
+
 /* r6 is the second operand. r7 and r8 are x. */
 #define ALU(src_lo, src_mask, x_lo, x_mask, insns)			\
 	asm volatile (							\
@@ -162,6 +165,25 @@ __naked void not_known(void)
 	    RANGE(r7, 128, 127) "r8 = r7; r7 s/= r6; w8 s%%= w6;");
 }
 
+OK("not known: a 32-bit shift by 31 or 32 is 0 in its upper half")
+__naked void not_known_shift32_upper_half(void)
+{
+	ALU(31, 1, 128, 127, UPPER_HALF_0("w8 <<= w6;") UPPER_HALF_0("w8 >>= w6;")
+	    UPPER_HALF_0("w8 s>>= w6;"));
+}
+
+OK("not known: a 32-bit signed division by 31 or 32 is 0 in its upper half")
+__naked void not_known_sdiv32_upper_half(void)
+{
+	ALU(31, 1, 128, 127, UPPER_HALF_0("w8 s/= w6;") UPPER_HALF_0("w8 s%%= w6;"));
+}
+
+BAD("not known: the lower half of a 32-bit shift by 31 or 32 is not known")
+__naked void not_known_shift32_lower_half(void)
+{
+	ALU(31, 1, 128, 127, "w7 <<= w6;" UNLESS("w7 == 0"));
+}
+
 BAD("x >> 64 is x")
 __naked void rsh_64(void)
 {
-- 
2.53.0

