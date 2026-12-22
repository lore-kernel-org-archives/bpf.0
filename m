Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974481;
	b=TLw0tqOmhLNLSAopmlHIesj56flJrbGuZfeH3pQTxSFblVQy9tW+61w0YND4KmzPAGb6
	 HEBO00jCyO2ShEkf/8T19oILlPWgsFEY4cMqxk8vOdmVIYu0MP1daweBwxVF8V6Tntby6
	 nDDMt+MzEqppxe50oPAcIdsXrQsyaUWpucDoAN7omcWjBzh4kLwdKGkcsj/gks8BQwi01
	 yNWXlQXps9FEscGM61Cz67yudKHfPgTpWwhZNNSuaV7cMlsxdzI/4baVhCgQQFYXFpdnA
	 185GEKuRtmd0oK7yBmptZK4eFJVmYge96/k/ngR6Ch8NU/2xwRn+7tKih5zpcB3+sIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jAiN1wsoSl5iEsunvD1hICWAFwkCWgqT3J/Jr+Riq9M=;
	b=2IYXUlI7283kH41Cu/laJJjU9ggt9CANMb+OoK8OaCX69aLmHeHruVNKam+rSmf6ayH6
	 azgaQA/2Dt8MZMDLtNIuwtQ2mSAKCMq9WGAeCLT0G18mElWPAS251JPAuQ0k3s2uSNWn3
	 6J/wVp9X4+gzzWsgKaSlIn8JzNzTt7K0vWq6YzEbY5B+4WgHO8mib0xshJ/o6EUHcfmEz
	 9AuSL32ztv1u89DEBS3LSeU+CJTJICsZ4C8J/dbLaJgHjQvRrmW22FuAL9dhGx1kdWIGB
	 xL+HI6v/+1Az5gZ3WN2Vu7t/pl96k5Go9+etlMXlnpYrHynajoNfIkfHC9BaoR6zPpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYNngI+h;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787A3606A33B
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 787A3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYNngI+h
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-95302c86c24so131305185a.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 13:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974480; x=1798579280; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jAiN1wsoSl5iEsunvD1hICWAFwkCWgqT3J/Jr+Riq9M=;
        b=TYNngI+hixlNFGpck18IQmXsOIh6W8Ci8Ds5FxV9rzzRfbbKnjjJseWUvKgJKG9C6n
         nvb/SIu3bMiIGQKnyDVuwUlR03MXFO7wNk9qTdmmAeacd7Uk9rNV8OlKCz1QKd7KMYxF
         +OZVttLqK+4lcmAcasJlkvLsN6gGwz/pP+O6yWR26qT0LaP2FuInEn7zL30fDtuEqGSH
         gqPWZsdTOxYISJ1QuY/QEsXPMCAZ16GINe3OkSrqhL1DbnzRVzbMbo3KhEpF44mYmb3G
         6UjA7HZ4Jme1NNc1SfxBzN1zgTGnafUcLVff9mEpkPBQ9oxcWBDOUX64LGRZsF71pICx
         RGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974480; x=1798579280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jAiN1wsoSl5iEsunvD1hICWAFwkCWgqT3J/Jr+Riq9M=;
        b=W14e7DlgnNOBiRucXul2nCQdob9rgcfs/D+6+FpAkairlxgNS4ae8SSXI+t/x0slzZ
         YP0MH+Lgj04QFfWT9YbuZQrh+pZSAsH7N694ox4hAkePtvQMvViqFLA1QC0Msib+/4dJ
         MXtmB9/D6jne0Y2e3FablMN+4SpDI7LA75qu7PyAkGCzmyL1N6lwPMAlSghuJBZ6jLC4
         Ea8t81d9KBDUkDnO8SZ+q5pZcCEzudeZbytIpjP+PdOJrusSUeW1c3Bj4VGshhLN9PdB
         mDCzF938DrxSjUGo4tfbyzDmQKUBe48m1RcBdFQU02HoODFSVbHHtRE5BqSQVmteK+k6
         f8Bw==
X-Forwarded-Encrypted: i=1; AL+hErEQ3oKuVq0Xzs6C8xQRhv4ZX98G6PJFmSGAlsHPJegHuYBWLLRo+mi/qZ4BpqNDYnM9a+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9ZmddJKe/oo+VtlxtQltTOkWkKqS8+1Vei3ZaEyabzMXZJM7C
	Q8QePgNdDfyJ6CYxQSIEjiGuOOnRBOey1sBsH31JwXgj4SREjr6ANTlZIc56Ug==
X-Gm-Gg: AZFdTZdJOAwIPcTOLJ3ZjSpfvozuO3bcHprpcftx10/3ZG+2wrWfVhb+zFJOHXic2a5
	AnmHo4MqLd47EuvcCBH78efkVuNe1fH2L+n1IpKrhxtL89pX9W37Jv2LGKe51RCMq3GT8WSpj3U
	vMGLL9QOUYG+w5HA3XF+VSzeNuU9o/pVZ0qQ9Sz8FM1n4bZO/JfxHkilZYgCLW2vUG1h+HmCLqA
	heffgkuZD7eMzvsHhIXqXdE64Djku4H3MIw2f6FJD8UQOdzyBWPHxnKkHqzsjfuqAx74tc7PfbH
	LfRTpcGgUA6vIb7qI5EzScHJxZKdH1tzw2EHx5ynAKczmKMwX7lq772/fITAzm+dNL9tHnXnFvM
	gHY48a7J5EOMFdBn1q+R+mvBHz7VP/Ms0qNqZdiy8bOizHyPnHO9sn/PmJuPJGKYxvW9xLtuJid
	Qke/nIMhk4RIeSHq3LfFmVtnHf79YBpN+Vutnuf1VMcRrHDvadrVtusKDKBQFoCrGuhg38upguS
	gBwfift+5xURyoYPkiOLZ8RJqikSeIh9dN0+VR3mQKoDuM4W2vwKQjLU91eG9SttddgLB1iPXrX
	QmHp0KxynnHvowEqH7tR4TtOYHuito8XvPcMBgY95wxQfiztQLAgnQ==
X-Received: by 2002:a05:620a:3f97:b0:945:fe1c:82b9 with SMTP id af79cd13be357-9562c9bae92mr664076885a.46.1797974480317;
        Tue, 22 Dec 2026 13:21:20 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm919120785a.27.2026.12.22.13.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:21:19 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Tue, 22 Dec 2026 16:21:02 -0500
Subject: [PATCH RESEND bpf-next 1/2] bpf, parisc: Add support for BPF_MOVSX
 in the parisc64 JIT
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-parisc_bpf_jit_movsx_20261112-v1-1-6ac19397562b@gmail.com>
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
In-Reply-To: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

RFC9669 defines BPF_MOV | BPF_X with an offset of 8, 16 or 32 as a
sign-extending move, dst = (s8,s16,s32)src. The parisc64 JIT does not
look at the offset and emits a plain move, so r0 = (s8)r0 with 0x80
gives 128 instead of -128.

Sign-extend the low 8, 16 or 32 bits of the source with extrd,s for
ALU64, and the low 8 or 16 bits with extrw,s for ALU32. Zero-extend the
ALU32 result unless the verifier inserts the zero extension.

Under QEMU on a 64-bit kernel, with test_progs built as a static 32-bit
binary with jit_insns only:

  # ./test_progs -t jit_insns -d jit_insns/helper_calls -w 0
  [...]
  #201/33  jit_insns/movsx:OK
  [...]
  #202     jit_insns_blinded:OK
  Summary: 1/46 PASSED, 0 SKIPPED, 1/5 FAILED

Without this change jit_insns/movsx fails as well. The five failures
left fail without it too. jit_insns/helper_calls is left out because it
does not complete on the 64-bit kernel with or without this change.

Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
 arch/parisc/net/bpf_jit_comp64.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/parisc/net/bpf_jit_comp64.c b/arch/parisc/net/bpf_jit_comp64.c
index c326fa737ec8..315ae2a3ead8 100644
--- a/arch/parisc/net/bpf_jit_comp64.c
+++ b/arch/parisc/net/bpf_jit_comp64.c
@@ -619,6 +619,17 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct hppa_jit_context *ctx,
 			emit_zext_32(rd, ctx);
 			break;
 		}
+		if (off == 8 || off == 16 || (is64 && off == 32)) {
+			/* Sign-extending mov: dst = (s8,s16,s32)src */
+			if (is64)
+				emit_hppa64_extrd(rs, 63, off, rd, true, ctx);
+			else
+				emit_hppa64_extrw(rs, 31, off, rd, true, ctx);
+
+			if (!is64 && !aux->verifier_zext)
+				emit_hppa64_zext32(rd, rd, ctx);
+			break;
+		}
 		if (!is64 && !aux->verifier_zext)
 			emit_hppa64_zext32(rs, rd, ctx);
 		else

-- 
2.53.0

