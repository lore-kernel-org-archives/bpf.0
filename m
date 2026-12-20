Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754425;
	b=TTa1KrZ8NOQJyn37tTyac5l+kXf11M4ayXlW78clZ0xlHCzWwQUCrYUv8YEVTwsFUlZ5
	 Qls53WeD4KIdLu0mpSW4nuphrOuGcFdjMDxo2zbLut4QLzWjiyx/EAdGbjuVc6GxmqS52
	 BZc0/igDYP4rae8Qw+S/luPHAFewVw8KF8JxKCSGiyST1y3Q82KpbPHqMozjdrlcBOABt
	 EKURhXxwsncBU12oHpbhrBTOSdiScCDGmIjhQlLpo7g7pRRTkJKsHECMAcyP+1oTPPV1V
	 Nsb0LsrulOx7AxDauF3gXq9ZXtoLlb+h6/qgD0bNB4S5UA3+KL9r62xmWthYKW4hhCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dkvpn96lYzob2qsdciCRfMzDKvC6cPMOQWiMN/rX0s0=;
	b=M/GAPhZTruadZ0w45HB6PxMP6xUHjPx7dp7RDcyEbqNNylv0u/Mnk/sIckBEb7q9mvwd
	 vVzxjrVoyVhvqE1vRbT33BHrCRaV80YmkbjFZuKINrcPBkvYJW2//BdZoIarWr3aAJ5Zf
	 Q8R/lOa0+gO1ZRh0FwNW9MKu6HG6d9Ke5JAlEJoLcRHnbUrRRuu02tk05ZUvVCzc1p8V4
	 C1xErdYWEiHvbZd91/RrR+3J37d2LHLo8af4T+Ht8PNlviktcpeH6vclzB99qpHm5GY3L
	 VB+rnSmCVQ/Azj4y0YjvyWiR8JnFRIbIPsQPXPXDeCLOTJz4EebYt5FU+xyVhkW9pMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptdqJF4F;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2A1606A338
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 08:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC2A1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptdqJF4F
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f5a104417eso3298045ad.0
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 00:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797754424; x=1798359224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkvpn96lYzob2qsdciCRfMzDKvC6cPMOQWiMN/rX0s0=;
        b=ptdqJF4F706bvOWbs6vJIVF4iNdebIHmeA1ZOhHN12szclAWnKUryg/FV5x4cbmIdA
         KNtyuuvlxjewqD0efAif5h4yx5brTLeJyKKzRHykOoBSECGVD5NwaNgmCRMN+N6FQK+x
         vLge3l3hG7HAYqXkG8shMBUo7+2WLg+PMGlvLPA9I7bRNvTPYcY9+nqBbRsvClsH5blm
         nSI6uHB0NYCQt4yA6tsSJKBZRbkbYoLVY+bTTnCFjtMwklxv8j56c3ZMX5hP4YfKJ3ZZ
         hdCLxaSrPFvvEh3+kpUXu33H40/4sEqrCBl4cYhYbF+zm69ECmx1TWuSgjpwv4/5bfjH
         INHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797754424; x=1798359224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dkvpn96lYzob2qsdciCRfMzDKvC6cPMOQWiMN/rX0s0=;
        b=lmEvdCCx5IUcM0UDSuFB9OgptD1IlqPg9l0/k9a3tsjceO5p1+Cwk7stAznUupoeLu
         +t0ZZmYClj+omjjUsFTiCnToaZMZIXxIDn/QzT5RC2B/s0X3thF3l0zH5jL2TUXsWEIk
         Sm1/QRU1eibTscijgi+8PQwjM6lcyKK0Fd8LvMWnxkgM/WrXN0pjcOZwGwre4Wim1SHc
         PYLfXEkGMdi/pIhr7WSWHd+etkuHq7NbcciMu7x9HAfnz6lTZOl6jcE4ljlPTSnYk945
         nZSgx4mD1300ttGUS4pc6pf+9W66VVXjzmShGcA1paSPZxHSAlyUnyHQNIExa1OA7gvX
         oasQ==
X-Gm-Message-State: AB4q+uHga7l9R0VTZ3v+LnuGe2raWzLLvXVg24FFDpkhUDZSuict0FSL
	+4nWg8DdbrSMcmwyZuIWPR8ojHRr/QXUtpL1d+zWMy1TDUraxZvkDbzYzavoKes1
X-Gm-Gg: AZFdTZfPIumIpgL5JfDs8CtMnwtPYlboOcjPIVvWl4NrT4Copipzo+DM1cvNxZiAcWZ
	W8zhWKJpYQvJJWlocJhH/9h3Cn9MeWDVsYkYM86g71KU1YqMgFLUCwGhD03WGz7ixQg+gi/CzqB
	ZjQhPCIs/bR98qNnYjd4yPWvc30iewJofcxIeDAqh52biVuqNcLt+YqUnUXYQPfsP350iewwdTw
	bAxKd0p+t793xWxssFsunZJaH7eyi1QNfR6e52y8JdsaYalBhSZSVK0y5ETltgBjTJ5jFaZScUi
	aqlbvGh8G2aGkat0PCbwgWVa6qfDVZInzgfd9G5EsRMbfBrMK3e7n+g2j2EejgAoYPU25qAdiyA
	nAy2RXpflkEdXP34Zxu9EQkgVgCk/+gQ45+RnCNnxRV/oqsY8nmAG/ziCv3LM6L2JT++dMaZKCT
	XSFoXV+PA3eyZhMzAW/6ASFG7/MgDeuiSUtx3WfXLgniTuByqxOTfQfikfTp0uqZPiQARuAtB4p
	QYwFBZZ50+I6gZSOrxSuBUffqeocGAVjOB2QoIHbEFpIr1JVOwbOYvLU1AH+BpZPt60zOqyk4xw
	PmkphFIFYsTF+GgT8gQ+alAACkyF4o1Lx/72WIFLnQwrtWPM/q28bF0kFgysi6dcmzWYU/KNFVS
	vgOtr0I/sYmsUcmlxO3F7VjvLEzWOEl59jgAvMOyY7rxZH1OVbe/b0wyH8Q==
X-Received: by 2002:a17:903:251:b0:2f1:8e40:72b6 with SMTP id d9443c01a7336-2f580891831mr30202455ad.16.1797754424284;
        Sun, 20 Dec 2026 00:13:44 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm22057595ad.75.2026.12.20.00.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:13:43 -0800 (PST)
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
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next v2 2/2] selftests/bpf: Test narrow reads from inside an 8-byte scalar spill
Date: Sun, 20 Dec 2026 00:12:15 -0800
Message-ID: <20261220081215.3950615-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220081215.3950615-1-priya13swarn@gmail.com>
References: <20261220081215.3950615-1-priya13swarn@gmail.com>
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

Three tests: the high u32 of a constant spill whose low half is dead
(the case of the bpf_loop() callback in the previous patch), and the
third byte of a spilled range, which is accepted when it bounds an offset
into a two-byte buffer and rejected when it does not.

imprecise_scalar_spill_half_dead reads the high half of a spill of r6.
With the previous patch that half of 100500 is known to be 0, and the
read would no longer go out of bounds on the second path. Spill 100500 in
both halves, so the test still checks the precision of the dead half.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_spill_fill.c | 73 ++++++++++++++++++-
 1 file changed, 72 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
index 56a316d787a..87bfd96cc63 100644
--- a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
+++ b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
@@ -1432,7 +1432,7 @@ __naked void imprecise_scalar_spill_half_dead(void)
 	"goto 2f;"
 "1:"
 	/* causes out of bounds access on a second path. */
-	"r6 = 100500;"
+	"r6 = 0x1889400018894 ll;" /* 100500 in both halves */
 "2:"
 	/* Force a checkpoint before the spill. */
 	"goto +0;"
@@ -1512,6 +1512,77 @@ __naked void fill_32_bits_spill_16_bits_bad(void)
 }
 #endif
 
+/* struct { u32 off, len; } c = { 7, 1 }; c.off is dead after the jump */
+SEC("raw_tp")
+__success
+__naked void fill_2nd_u32_of_const(void)
+{
+	asm volatile (
+	"call %[bpf_ktime_get_ns];"
+	"r0 = 0x100000007 ll;"
+	"r0 = le64 r0;"
+	"*(u64 *)(r10 - 8) = r0;"
+	"goto +0;"
+	"r7 = *(u32 *)(r10 - 4);"
+	"r7 = le32 r7;"
+	/* r7 is an offset into two bytes */
+	"r1 = %[two_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_ktime_get_ns),
+	  __imm_addr(two_byte_buf)
+	: __clobber_all);
+}
+
+/* The third byte of a spill of 0 .. 0x1ffff is 0 or 1 */
+SEC("raw_tp")
+__success
+__naked void fill_3rd_byte_of_range(void)
+{
+	asm volatile (
+	"call %[bpf_ktime_get_ns];"
+	"r0 &= 0x1ffff;"
+	"r0 = le64 r0;"
+	"*(u64 *)(r10 - 8) = r0;"
+	"r7 = *(u8 *)(r10 - 6);"
+	/* r7 is an offset into two bytes */
+	"r1 = %[two_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_ktime_get_ns),
+	  __imm_addr(two_byte_buf)
+	: __clobber_all);
+}
+
+/* The third byte of a spill of 0 .. 0x2ffff can be 2 */
+SEC("raw_tp")
+__failure __msg("access may be outside object bounds")
+__naked void fill_3rd_byte_of_range_bad(void)
+{
+	asm volatile (
+	"call %[bpf_ktime_get_ns];"
+	"r0 &= 0x2ffff;"
+	"r0 = le64 r0;"
+	"*(u64 *)(r10 - 8) = r0;"
+	"r7 = *(u8 *)(r10 - 6);"
+	/* r7 is an offset into two bytes */
+	"r1 = %[two_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_ktime_get_ns),
+	  __imm_addr(two_byte_buf)
+	: __clobber_all);
+}
+
 /* check valid spill/fill, ptr to tp buffer */
 SEC("raw_tracepoint.w")
 __success
-- 
2.53.0

