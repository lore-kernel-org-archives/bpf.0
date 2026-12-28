Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459319;
	b=RC1jOxzvLMgn212COJ9kahkWoKQdeqbJggO2hC3oMYN54qc9lhK+TKnzeoB3Dj/r4Ico
	 ufqntHFV5dZK1V7jSzmvHmpVph39jIIW9cN8LArGcOBHl82uYCmk80vG2j25+VkVphOIP
	 JbSujci64cLfVd1GN/7TETvTZlmfWx2nXb4aJzR5vJppzDY6H/JpSEO3eby455Ri7j9Cu
	 H8yJV5WuopEEPNnUuTIWvVxnbuP54UVh9V+Rtfc8kBWSetgiaP99xM7iDkmpQlkCevdfc
	 M7yR40CF7do3lO4mJKxVJmMxYSKbafG2dtYSzBqR9fQMpTN96iUDL1P9AdyE7b8hl7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lEDzx3EhVg9su5ROgenN/FOfDA+A4fY4EVsPzgOIR5U=;
	b=VrD7bxMo8d5RYXHUla824KlcFT2FTscg6BgE584f54btf8K3XacSM63TY47sGbblPHiP
	 h++3zr5fqWREh4DDswyzZuSgOki46aSrBoQrvqiuAPadoc1bqaIA6nL+u6OqCh7a8i/Iv
	 x4J6lGjgIEEqCxmsF/AhsnXmpGOX4MabIzP1dpLKi/mpmwcXY0FidV3eotJN0jX6FUz31
	 5XCBLtpUbBayftlio47Smh6R9IXVL+d2Z8GrNGFOf1/wyrVRTNcgww95yiu4MpYHqNwwO
	 cvMP9zxEn1UP4IbnX+B8MQ3sMuVuCrb6fbaoizdjaWPL7stARywrPJCQIk7uiYfY1dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5B08rim;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DFD606A686
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DFD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5B08rim
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efdb556955so2834984f8f.3
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 04:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459318; x=1799064118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEDzx3EhVg9su5ROgenN/FOfDA+A4fY4EVsPzgOIR5U=;
        b=u5B08rimOXGwev502dDxE9MdQEd3A/m7DQRbPFm3974shUEIkv0qev2Dig0O4diSWI
         C5e/D+RpH8uWgQ+gY2rrQjfYaZ2WeWGpY3LhsX67d9HntX142b38VAbzeA9Uh7yZfHiF
         IH8mYyyUKH0lv1NDLVa1Y2Lb2Wzc/WzUWW6B2I6YIMrVxSXQPNGgzKEmOa5qY5oQU6Mx
         iiEaCpHrpo/wXpOnz7pbsRPEAT83th/7PLFtiLekCxbGKx/eCBSR1PPdZ3+dPc14lBeU
         zeLtBM1dYUPDiaMnBj8aKvm5gURVtoErianiFvT0FHO0n8GQs2ERfF75UqwdK7UTBOuR
         FEcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459318; x=1799064118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEDzx3EhVg9su5ROgenN/FOfDA+A4fY4EVsPzgOIR5U=;
        b=glzFK4qu/s1Apwa6SRE9eRsV+GFQ1gdB1jLyDWdE76xYTJqbJaEPNrME9N+bhN8F3/
         /DBdT9M/gek+qld0SDUJQPCUYu0DGs6I8ldkBWdb+s5uQlZUUVjV3b1F4aGqUokhJM0C
         gGeYPGTbHPCxBhCFeCmmK2nKRKL3Vjz781YtYmGQAFfS/RS8JjuTa6cc6eDK0bqP8twK
         4GlG46JEFilBO5pEuc3jT5ilYrtTZ2ovP1uMpao39Z4jywRXDhxDsFA9sF1RojCY92DV
         Sr4/GiZ+A5OtEYF1rDNuhHg0BEqX6T8u41rYvEyBsnsPH6XV42Cp31TlkHHZw4hNRdX0
         A9HQ==
X-Forwarded-Encrypted: i=1; AL+hErEtCz7P3f8lr5S4LfORAqLm/bJC3ZMS/BaG0n7Qjpcre0VPlC9/vMVIsD94Wi/dV2QW8K4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBuYakO/wLrGOEJ9B0W9Z5kR4gA0AqwiZK5dQylfkHb1ccKSma
	qOpbxDaUDt//nXo/9LTT1v7qWImP8l3ppKLNanCi0Hk/u9/sSwpTIw4p
X-Gm-Gg: AZFdTZf0sPF4D6dNMI4AamBG5dmv+oExHoy67KNvB4JHTtY3uX055B3eGZ2j/5Qq20L
	IyLTtDqB23hZ6f/iLytoXm4CzkW1TGo+UdKVg9QVtLbwSCvzrFHBssmAEJFJqE3JVCVQqRpcVqa
	02U+Y9mZ4ni+N6myU8taZfo/iLYFQKkPsrZEy0od44ckzpmPrDKxTfZWHEIZVdNRIpI8bMSXQcl
	Xg10Ue/cxF5Os4XfXgulCb7qUVekWQT4v52glYMj0fvudk230pQSPk3J2iXAdTzeXsNnYjkTSC9
	dKl0UGuk+yx1pTVF9WfdPaA6GdBT6TrLSgJDHJ36trdZ/MAucWyUjfyS99qP4RRuHIcUdLaNus0
	XnjCGXR0SANPhiMZ65i8pJWGTTbADYRpfz1Lnonbx7jyDXA+6jwYxh4TZ5aWUKMxAw3j9C7GwOK
	vb8F65OP9TcS5sHDqaPdldaXozqlZwD0bkXUlCBJqquUW1vj5D2Bn49mgay2r7p0dOxKIHwv0Wt
	Ix47fujSh1NoBAfnGFHqFs8L8K93JrJYChDjn2OY6pK/z7D3ffIrhapdSUsZz76/ho+jTcoMsjK
	vsZYEPjP5N35depKDT7nLRO8ORJ2hu1uXlgeIdLftVbp+yWVKn9MZOpbQn1WBntfgFYCUJo5uI6
	u1k5IvvjYzrRqKYznfkvkxmuzU8Cyuu8FpKR3HMCPGyg1WlQIXMT4w0Iwjns0uomL2RI/M+y5+y
	kSWcL0kRlYouJ6KDX73AGrD3Fv3LsPXdhtMceuRwknFbPYo5mEKoRj1VR1rjvLDe6EdAgd8nF++
	yT+B5d8x4IJHV15KZ11lAfE
X-Received: by 2002:a05:6000:1889:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4f0066a8a8amr30893297f8f.11.1798459317570;
        Mon, 28 Dec 2026 04:01:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm28086500f8f.3.2026.12.28.04.01.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:57 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Paul Burton <paulburton@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"Maciej W . Rozycki" <macro@orcam.me.uk>,
	Nicholas Dudar <main.kalliope@gmail.com>,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: [PATCH bpf 0/3] bpf, mips: Fix the use of gp and two hazards in the JIT
Date: Mon, 28 Dec 2026 13:01:52 +0100
Message-ID: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The 32-bit MIPS JIT uses the gp register for one half of BPF_REG_AX, but
the kernel keeps the pointer to the current thread_info there. When an
interrupt comes at the wrong time, the kernel hangs. This happens with
constant blinding, but also in normal programs, for example with signed
divisions by a register. Patch 2 fixes that.

Patches 1 and 3 are only for CPUs older than MIPS32. The JIT ignores two
of their pipeline hazards. Patch 1 has to go first, because with patch 2
more programs restore ra in the epilogue. I do not have such a CPU, so I
made the JIT generate code for it and checked the instructions of all
test_bpf programs.

Tested in QEMU (Malta) on Linux 7.3.10 with test_bpf and on bpf-next
(204d9a62039b) with jit_insns from the BPF selftests. I built jit_insns as
a small standalone program without its arena tests. All 14 subtests with
constant blinding pass on 32-bit big-endian, 32-bit little-endian and
64-bit little-endian. Without patch 2, the 32-bit big-endian kernel hangs
in one of them (xadd_chain), and in alu_reg even without blinding.

Josef Schlehofer (3):
  bpf, mips: Add a load delay slot to the epilogue of the 32-bit JIT
  bpf, mips: Do not use gp as a temporary register in the 32-bit JIT
  bpf, mips: Do not write to HI/LO right after mfhi and mflo

 arch/mips/net/bpf_jit_comp.c   |  3 +++
 arch/mips/net/bpf_jit_comp.h   |  9 +++++++++
 arch/mips/net/bpf_jit_comp32.c | 16 ++++++++++++----
 arch/mips/net/bpf_jit_comp64.c |  3 +++
 4 files changed, 27 insertions(+), 4 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)

