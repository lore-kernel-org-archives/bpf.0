Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584216;
	b=WOw1Bxn3FVAHmcExS5Fvu8qpWqxc2YoYCnpWVB4ScUJPNdxvPfapYBztBh7zF1WtJ2c4
	 t8MmNik+jUaU6E9oCrQQCdcnD7qbcs5BB3dzrI7tfTbsoWeJ6/zVAo0W79Mu49zi56wJ0
	 Qv3lHN1b30ARHhWJqeqKoVO6LsRWYBT92uvjf8hmsZKO2ZbU+bwa9n4HSHTth0nd1T7Gf
	 VsLNmGVGuDmEb7ecoymQPCrjIzlv4313WvYLWJzkqB5qXT1L7fjZH3lL9jGDqO61V46i1
	 XCibUgK7be07kvRc4if8aV2T/o9zG6NV9gRF/VbMfyi/F80m2DhHiScPrxeKhGn07DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FDHBYwBt0sKMCaE+r/fjkZpBR6/bKUrRIx6ua2vHdmY=;
	b=VzrEpZXUcMfKaR0mbneo0XwrcBhi9gN7XGneUmevknn35pfJmzko+KQ4irFdhBYjx+T4
	 CO7pBg3K0V2srj4go5ltfVdLBXi3aRHm4LV3CsWqh0CmJZ4HVxM+8Dlg4OlsuJPlE48uZ
	 b/GmBEj4r5GHMRwt59k7Bhfg7/VsI//NVlhmT2rPATyNR0rybZYQqBdrPNPrytPbuERae
	 3TuGu3e3mxvxRCcS3x8iSQTDt5/abjDWQLDLL3FCFCf9RsItoWfiA1mWeFYJCsWU702C/
	 lFXaiTqllRHOY/JSxZ1YNIGKydz5OWdrKMr8mBAnXg2L4nBMB2U0kqfsjEzp6zHZPIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZitFjY7e;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E81606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E81606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZitFjY7e
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so9357457a12.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584214; x=1799189014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FDHBYwBt0sKMCaE+r/fjkZpBR6/bKUrRIx6ua2vHdmY=;
        b=ZitFjY7eX5eMawIQbfypkPAjB76aVDTiHJ2cQiLuJhTk8qKwsAYuPI9py5nOrPfTXZ
         4yNk6o/yweFYzCUF8D7X9dzjNfTDwoyx1U3bi0YqQ8UiZRSh7K2t6eOqqC677Rxw8jfa
         LzX3Hex7gSVBDoofH7igg4jLqy6JLIulH5jeb6Jcb0hhroJ/g4LqQ0hpftr3iIqBYAyI
         XpL1rbS/4PUViju45ZG5RN1Phep4tnIjCV+iLvNh3V5UxqdJ0v3FhHAjW3gUR8kHj4a/
         7d23nULkOyfCnzYmP0056IHl0JyYdo8zdhRAD4Cqz06DTZIXGhAfN42VEYLhnJjfeOnz
         Q2EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584214; x=1799189014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FDHBYwBt0sKMCaE+r/fjkZpBR6/bKUrRIx6ua2vHdmY=;
        b=VqAevPSs81ljxjTxT0nXL92i3B36yAXO/szL1MWE3vguJz4/WwNjCn1wsKJ7nsrb5p
         /5gYAcch9qr+MM+Peljs/tBOCbK0cxhbJSz9s8A/ZsuGF5sQ5wEIp+Hejg9l5PuowFBt
         Mjdiks8BebOY2LbqVObgejYUwi+CWKSl3xS7LnGWhhtiwp6KDkgEJmjZnsOGimAgSkK5
         StE7XKaH/DurPEvWi9ehNTIWOg8x/ZW60fX+qaBn8xTdlr9psd17xXeeMag0fuc9LdrJ
         O9VWKdA3ufGYc+wkgDJhyT3GYGzyzsvMM5WwYEyatmWhVbhp59u1yelosvimxr5hzqnl
         ulCg==
X-Forwarded-Encrypted: i=1; AL+hErF+C3VX1OfORpHidt9T46nuBC4+DlKCCQqSesxRpair6ckEFxGhGBcw6Z0xZskDK9gJ9bw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOK8Xr2ysUDzC56A8URGMU/RsI12/5IW1j9szCnDtphrJk75hv
	Knq0GPMnVg72Ry9lVG1uSes3ymLmo11mQGRbIzdbKPhQuaF/DZNa+G14
X-Gm-Gg: AZFdTZei+Y3pNh3JkNYefaOtvAtoverZE6SuRBPnx2v/I5rMed9d5I7zYcpWU9dE5R0
	VwQEZBA2gqleNqXFqvtgmyvLV7UljEJsAU/M9Bi1WDAM19/A4ObbxkLy90Ep1VfAsb3XUHShNQY
	h1EQc99GNoGEQNDEBcDKWN+DrhC7SO+meA4MNfxiMHCKW1HVFAOYLEkIw0bEKnu2V69ACEYj7UH
	/8Ijj/a4xMAixaiqFllMGRIxASJBKPix/oBRwQKJmd5h4M+wG6DqXq3josgJVq0wUS2mMp35A/A
	HO2ERylJov//9QHgNl2vl1DFrG3dy679kaxgH8KeuCH0TClUIvs2olOBtPJ0e3Pr7kjTrJmkMWD
	wjmYLyX+rgQFJTDzLFM6yLabnrLz7OTQP6HKcmnxFSoK2f6U1T4jzsVzH4lYQkwrnwKCAkN25+N
	Twh/W/Qzjojue1DEAwdrQqkzMwvPVVSRSdB5gtprLpyJL5A2Kv/uRwpZh0q9nNfAlt9Dy8t62xN
	JnZLCfb6DrAJsPkygSwPukOlre9s84d17XtDoTntr7fkY1/hJbJIgVFZwOJyS5l4da6XNnW/XCi
	j/KARHtUo6GQw4yQ/BL7wSkz5tQ6w/OXSLw1ZzrmhcIZtyuxdHEN2I54JrF6VNmKTuRSNUsLHhW
	Q2nVD2CBjU3bSoasQfhhsaEKyl7H8b+ODjfHGwymhoSKAPohGVWvaMA7Md3t6MfkB03QBelH9iz
	v00WpLVZmvgJOez07XSyV4R6XLrVqsXNDflPvfAaOb
X-Received: by 2002:a05:6402:1ecf:b0:6bb:aaf:5d94 with SMTP id 4fb4d7f45d1cf-6d2ff8cb12fmr13200574a12.25.1798584214366;
        Tue, 29 Dec 2026 14:43:34 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm8084924a12.25.2026.12.29.14.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:34 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	hbathini@linux.ibm.com,
	chleroy@kernel.org,
	naveen@kernel.org
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 2/3] bpf, powerpc: Fix 64-bit right shifts by the same register on PPC32
Date: Wed, 30 Dec 2026 01:43:22 +0300
Message-Id: <20261229224323.1656722-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229224323.1656722-1-utkuerol71@gmail.com>
References: <20261229224323.1656722-1-utkuerol71@gmail.com>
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

The 64-bit right shifts by register write the low word of dst before the
last use of the shift count. When dst and src are the same register, the
count is overwritten and the high word is shifted by a wrong amount. For
example, r1 >>= r1 with r1 = 0x5892c1e70000ffff gives 0x5892c1e700000000
instead of 0.

Write the low word after the last use of the count. The left shift
already does that.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-ppc
(mac99) with BPF_JIT_ALWAYS_ON=n, over three boots each: 105 test cases
gave a different result than the interpreter before, and none after.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f83787234474..3acef5dac17c 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -735,14 +735,15 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			break;
 		case BPF_ALU64 | BPF_RSH | BPF_X: /* dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
+			/* dst_reg may be src_reg: write it last */
 			EMIT(PPC_RAW_SUBFIC(_R0, src_reg, 32));
-			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
 			EMIT(PPC_RAW_ADDI(tmp_reg, src_reg, 32));
 			EMIT(PPC_RAW_SLW(_R0, src2_reg_h, _R0));
-			EMIT(PPC_RAW_SRW(tmp_reg, dst_reg_h, tmp_reg));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, _R0));
+			EMIT(PPC_RAW_SRW(tmp_reg, src2_reg_h, tmp_reg));
+			EMIT(PPC_RAW_OR(_R0, _R0, tmp_reg));
 			EMIT(PPC_RAW_SRW(dst_reg_h, src2_reg_h, src_reg));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, tmp_reg));
+			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_OR(dst_reg, dst_reg, _R0));
 			break;
 		case BPF_ALU | BPF_RSH | BPF_K: /* (u32) dst >>= (u32) imm */
 			if (imm)
@@ -774,16 +775,18 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			break;
 		case BPF_ALU64 | BPF_ARSH | BPF_X: /* (s64) dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
+			/* dst_reg may be src_reg: write it after the last use of src_reg */
 			EMIT(PPC_RAW_SUBFIC(_R0, src_reg, 32));
-			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_SRW(tmp_reg, src2_reg, src_reg));
 			EMIT(PPC_RAW_SLW(_R0, src2_reg_h, _R0));
+			EMIT(PPC_RAW_OR(_R0, _R0, tmp_reg));
 			EMIT(PPC_RAW_ADDI(tmp_reg, src_reg, 32));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, _R0));
-			EMIT(PPC_RAW_RLWINM(_R0, tmp_reg, 0, 26, 26));
 			EMIT(PPC_RAW_SRAW(tmp_reg, src2_reg_h, tmp_reg));
 			EMIT(PPC_RAW_SRAW(dst_reg_h, src2_reg_h, src_reg));
-			EMIT(PPC_RAW_SLW(tmp_reg, tmp_reg, _R0));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, tmp_reg));
+			EMIT(PPC_RAW_ADDI(dst_reg, src_reg, 32));
+			EMIT(PPC_RAW_RLWINM(dst_reg, dst_reg, 0, 26, 26));
+			EMIT(PPC_RAW_SLW(tmp_reg, tmp_reg, dst_reg));
+			EMIT(PPC_RAW_OR(dst_reg, _R0, tmp_reg));
 			break;
 		case BPF_ALU | BPF_ARSH | BPF_K: /* (s32) dst >>= imm */
 			if (imm)
-- 
2.34.1

