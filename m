Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678576;
	b=LOrvFwn6oIOkxZbrxjTnNEOsmBpr/eKne3Q8WQhCJe6MvdHjgqcHj+j4HKJ/YrT/lPWK
	 xHGcoUOzebWgRWMcAmqE/QJgyNpvW0/3Ta//8fZ6DHynfwvJSHEEUAVv4aoka6obmSodL
	 Yh+QTrKsiZ+Fsv92HM6zKBw/xgPbi6mU3ORXJRZdjBXVAP6UCcjKpKvX9nECLnGyCBkrf
	 HhdEw+CRWl3UIkEtgIBOAzGaIkgHXdXel9JM597ZhFydL3dk6SnWMPG0DCdx7N72y3/Oq
	 ZiSGd8z9zdAR0sNvzq/sSpIqSVb3OUEpS9PCXN/HICsSZ8m2yQs3tnEBRfx/plEhAoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=naAxrGk5oOhohmhW057MW/d4X5sDXWP6uwcNiGC8/wI=;
	b=u4ALzAc+nKzV63+VStu5vF7Wy0IYi48jBL1WlceCTQbSGZAr38BgXL5mgZEURuL42/kB
	 5i/T5Zg34htyKn7egah5Vu1ZuVz6CKlkmUvkjCnei819X6XF8xozA/vMyumQk4da4mu0d
	 OmUb89eS1r0DbdVYPrEbeyGz3Um8kc4Sc9jWLiTJ7UaE+SkaE5Ltfze67UKVr2lXRowwE
	 ppDRxZsE58NempZ5uSDDlLRXBlRLTjIsmhwF7Sn5wDBMg0v3oWJVlp38pWlwPcfyC1tfk
	 5SEhp777Vx/ZGU+j+YILMVrlraPHTCy9v+qnBhVKa6SvJXe8STxb8MBC6Z/jHQoEMTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4EEiUgq;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6161B606A330
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 21:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6161B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4EEiUgq
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1525052a1so578208a12.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 13:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678576; x=1797283376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=naAxrGk5oOhohmhW057MW/d4X5sDXWP6uwcNiGC8/wI=;
        b=G4EEiUgqhbIyUSgTAyc/OENb2JJiOc1NO1U0q/+BMJzplK8NiaUXhmk16JHWOHC7gE
         MBqtFxU7agAG6khQGaEtF9a3B35t77hyNBjsTzlekP/T+rpzV+x8DiLdXkxxGtNl9eBT
         lHQ3B9rzHSmLiybGWX9VqoQdoX54xtWCZL9YC2aIOHZeSBzJZfI6Tl/4d4s1z8Ho3R7/
         aEDI84DYqNWZiL/9r5siiGDY5F5636HCg+N5ci0+0KsHIn2M040bx04Y/KXZStdVi1Ay
         GHHv0/rwF2trVddjVqLlgKvjgNCHgtxgMSE9CGXGIo6GyhObooRKLX5JjjXkllqeuVhO
         EcSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678576; x=1797283376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=naAxrGk5oOhohmhW057MW/d4X5sDXWP6uwcNiGC8/wI=;
        b=1vOv9cV2StC1gZ9Vb97IHMb2OPuFzyONlp923/4poIOfvj/jAG0QIrHkeAayUMZwYR
         Plh4hB/W7MEIGghMGr2EzYJXAGa6Rui8SbUTP1kre6HEH3bTcHJssK2fvfsXu9kMl64g
         BbnOxL23YakfVPKmGocUR23AiZH39rBOb0fYkjANz+NUC0liVvbFeVgz7Cu452d9U5R3
         zs3cMVEkqbEnnP2YVaDhno24+2vgXlonYVwupOZ0TOnj29Iz7x30yEPtnhR+VUJUp5LD
         2RYUmwGnXu/ZwYv/j8BmIBSRmJnQC+RSQ9Hfcukj8fzYmbtNrxoH3IfZ/UI2bwoiMkY2
         oU+Q==
X-Gm-Message-State: APuU4Z/mRfSYr7zUn7OJGv2HqoAwyhrfhMestHN8LjejsiDs5Lmjj6Qd
	mJJ+Ow3/sd/gpxhkp9/4upbX15UO09vLtRCgQdJ6fLOL1E3j6R/ach2xziHTwcRW
X-Gm-Gg: AZFdTZeQHqp/eBBdNI/ui4b6vJQmj998dMAXWBR4ImogarZ2yieDZgcFuJQqhOK18bH
	JSOEovbmLA1eU4sk7qxECK5uUpPqSCP63rHfoE3U/nqYW8KfDgrE2NjDWKFla5EoF675J1jJBoO
	ouvX7cBy5363xYiE1PcE50NrE8KOE14kJBP1VQYWTUJPrfju+35ctjuRSE5cddFrE2XVyNS2xrI
	MZKlzFA8HAS/mbILczFEY2LHkxU8vwJWL/sKCliIFZO+cPO/3dV4jBOopFUEv47X9fLR99qd1Hp
	HN4qgtfpl1VSswTAbe42Upz5WYvEK5sspHBwZwB8HlPubfQpio26k08ik2Kj5DGAvL2Qvpqc7MA
	FwvRZK9XcpsPYdfi2v3fEw22UsQKrLszSV1buP9cpwoVouXVrOA/nlGIdovOE38xAku9WjcWzdf
	2n6NysAZ9P+LSIZjJypBKS6pN32xmsY9+WrGSikNj/APKJIAwnl3M2Im5dxOzufBX4UlghcBYGw
	0hWLjpufJhXBGH/3a0/TUN9/Zh+DICyJX5sve4nEb4llJJZvHZ9HnOFi04H0lvCNeozYePflD7W
	7doNAN1uOx7uqnccn0BUWrO1C+AyNaRJVJ067KnB+jJ4GlXbKWgkOVDJIrgt4k4zX/PH/ejDLvr
	cWXwPaHNZ8CHw4Pk2Dh+4RF+4lMDjMguTFNwnGR/Q4Q==
X-Received: by 2002:a05:6a21:7014:b0:3f9:357c:bb82 with SMTP id adf61e73a8af0-41562223906mr11444199637.52.1796678575723;
        Mon, 07 Dec 2026 13:22:55 -0800 (PST)
Received: from EECS-EME049-L01.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm5423195a12.15.2026.12.07.13.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:22:55 -0800 (PST)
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
Subject: [RFC PATCH bpf-next 4/4] selftests/bpf: Test 4-byte spills into the half of a slot closer to FP
Date: Mon,  7 Dec 2026 13:22:27 -0800
Message-ID: <20261207212227.1207691-5-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207212227.1207691-1-priya13swarn@gmail.com>
References: <20261207212227.1207691-1-priya13swarn@gmail.com>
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

On little endian, a bounded value stored into the half of a slot closer
to FP is known when it is loaded back:
- spill32_into_high_half: stored from a register;
- spill32_imm_into_high_half: stored as an immediate;
- spill32_into_high_half_ldsx: loaded back by a sign-extending load;
- spill32_into_high_half_checkpoint: across a checkpoint where the other
  half is dead.

These fail without the series. The next ones pass without it and guard
against unsound tracking:
- spill32_into_high_half_keeps_low_half: what is known about the other
  half stays known;
- spill32_into_high_half_twice: a second store into the same half
  replaces the first one;
- spill32_into_high_half_two_paths: two paths that store distinct values
  into that half are not pruned into one.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_spill_fill.c | 191 ++++++++++++++++++
 1 file changed, 191 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
index 5558b197584..c034ad91aac 100644
--- a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
+++ b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
@@ -1610,4 +1610,195 @@ int spill_fill_const_ptr_to_dynptr(void)
 	return spill_fill_dynptr_subprog(&ptr);
 }
 
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+/* A 4-byte spill into the half of a slot closer to FP is tracked */
+SEC("socket")
+__log_level(2)
+__success __retval(0)
+__msg("r2 = *(u32 *)(r10 -4) {{.*}}R2=3")
+__naked void spill32_into_high_half(void)
+{
+	asm volatile (
+	"r6 = 0;"
+	"*(u64 *)(r10 - 16) = r6;"
+	"*(u64 *)(r10 - 8) = r6;"
+	"call %[bpf_get_prandom_u32];"
+	"w1 = 3;"
+	"*(u32 *)(r10 - 4) = r1;"
+	"r2 = *(u32 *)(r10 - 4);"
+	"r0 &= 0xff;"
+	"if r0 > r2 goto 1f;"
+	/* r0 is 0 .. 3: an index into 8 bytes */
+	"r1 = r10;"
+	"r1 += -16;"
+	"r1 += r0;"
+	"r0 = *(u8 *)(r1 + 0);"
+"1:"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_get_prandom_u32)
+	: __clobber_all);
+}
+
+/* The same with an immediate store */
+SEC("socket")
+__log_level(2)
+__success __retval(0)
+__msg("r2 = *(u32 *)(r10 -4) {{.*}}R2=3")
+__naked void spill32_imm_into_high_half(void)
+{
+	asm volatile (
+	"r6 = 0;"
+	"*(u64 *)(r10 - 8) = r6;"
+	".8byte %[fp4_st_3];" /* LLVM-18+: *(u32 *)(r10 - 4) = 3; */
+	"r2 = *(u32 *)(r10 - 4);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm_insn(fp4_st_3, BPF_ST_MEM(BPF_W, BPF_REG_FP, -4, 3))
+	: __clobber_all);
+}
+
+/*
+ * What is known about the half farther from FP stays known. This passes
+ * without tracking the other half as well: it guards against a regression.
+ */
+SEC("socket")
+__success __retval(0)
+__naked void spill32_into_high_half_keeps_low_half(void)
+{
+	asm volatile (
+	"r6 = 0;"
+	"*(u64 *)(r10 - 16) = r6;"
+	"w1 = 3;"
+	"*(u32 *)(r10 - 8) = r1;"
+	"call %[bpf_get_prandom_u32];"
+	"*(u32 *)(r10 - 4) = r0;"
+	"r2 = *(u32 *)(r10 - 8);"
+	"r1 = r10;"
+	"r1 += -16;"
+	"r1 += r2;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_get_prandom_u32)
+	: __clobber_all);
+}
+
+/* A second spill into the same half replaces the first one */
+SEC("socket")
+__failure __msg("access may be outside object bounds")
+__naked void spill32_into_high_half_twice(void)
+{
+	asm volatile (
+	"r6 = 0;"
+	"*(u64 *)(r10 - 8) = r6;"
+	"w1 = 0;"
+	"*(u32 *)(r10 - 4) = r1;"
+	"call %[bpf_get_prandom_u32];"
+	"*(u32 *)(r10 - 4) = r0;"
+	"r7 = *(u32 *)(r10 - 4);"
+	"r1 = %[single_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(single_byte_buf)
+	: __clobber_all);
+}
+
+/*
+ * Two paths spill distinct values into the half closer to FP: the path
+ * explored first must not stand for the other one. Both halves are read
+ * after the checkpoint, so that both are alive there.
+ */
+SEC("raw_tp")
+__failure __msg("access may be outside object bounds")
+__flag(BPF_F_TEST_STATE_FREQ)
+__naked void spill32_into_high_half_two_paths(void)
+{
+	asm volatile (
+	"r6 = 0;"
+	"*(u64 *)(r10 - 8) = r6;"
+	"call %[bpf_get_prandom_u32];"
+	"if r0 > 42 goto 1f;"
+	"w7 = 0;"
+	"goto 2f;"
+"1:"
+	"w7 = 100500;"
+"2:"
+	"*(u32 *)(r10 - 4) = r7;"
+	"goto +0;"
+	"r7 = *(u32 *)(r10 - 4);"
+	"r6 = *(u32 *)(r10 - 8);"
+	"r1 = %[single_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"exit;"
+	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(single_byte_buf)
+	: __clobber_all);
+}
+
+/* The spill survives a checkpoint where the half farther from FP is dead */
+SEC("raw_tp")
+__log_level(2)
+__success
+__flag(BPF_F_TEST_STATE_FREQ)
+__msg("r2 = *(u32 *)(r10 -4) {{.*}}R2=3")
+__naked void spill32_into_high_half_checkpoint(void)
+{
+	asm volatile (
+	"r6 = 0;"
+	"*(u64 *)(r10 - 16) = r6;"
+	"*(u64 *)(r10 - 8) = r6;"
+	"call %[bpf_get_prandom_u32];"
+	"w1 = 3;"
+	"*(u32 *)(r10 - 4) = r1;"
+	"goto +0;"
+	"r2 = *(u32 *)(r10 - 4);"
+	"r0 &= 0xff;"
+	"if r0 > r2 goto 1f;"
+	"r1 = r10;"
+	"r1 += -16;"
+	"r1 += r0;"
+	"r0 = *(u8 *)(r1 + 0);"
+"1:"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_get_prandom_u32)
+	: __clobber_all);
+}
+
+#if (defined(__TARGET_ARCH_arm64) || defined(__TARGET_ARCH_x86) || \
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_arm) || defined(__TARGET_ARCH_s390) || \
+	defined(__TARGET_ARCH_loongarch)) && \
+	(__clang_major__ >= 18 || defined(__BPF_FEATURE_LDSX))
+/* A sign-extending fill of the half closer to FP */
+SEC("socket")
+__log_level(2)
+__success __retval(0)
+__msg("r2 = *(s32 *)(r10 -4) {{.*}}R2=-3")
+__naked void spill32_into_high_half_ldsx(void)
+{
+	asm volatile (
+	"r6 = 0;"
+	"*(u64 *)(r10 - 8) = r6;"
+	"w1 = -3;"
+	"*(u32 *)(r10 - 4) = r1;"
+	"r2 = *(s32 *)(r10 - 4);"
+	"r0 = 0;"
+	"exit;"
+	::: __clobber_all);
+}
+#endif
+#endif
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.0

