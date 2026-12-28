Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459279;
	b=4SWyCGRDk7zUoPNzYsyDs83E7TyweimBT//kDotRwAJGJMfYsz5Mys52GMmaePeHobwv
	 lVFYUjXUpn15bGUrapPkTGK6+0EdwOHt4XdFMQqM6QbPw4v3P0aON86Z3HT945FyAICCH
	 4an6WxFk8FlcgFYGCWx/5FvQ6dcSyMYNfv7GQBMiQsijTrmh2mzR0qXnkmpfmtRACplpe
	 HF3uaVRnKy0sK5bnbRJMrnr7a6vFQF7IJ5Y9dpdVyY08ywJNB606Se0MZL4sVMig5yqxh
	 W3GouEEXZJ+1naOM9nCcFAGjWHPhm/9ugrQZMFajsh8E/9y3aZIllXyhd+uNUoqna9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a7nZi3/fj7+/9qOVsAG40/m47mP6fgI/qqqUsVwmQvs=;
	b=bqZeJSM4tzqrCTJLktzhOV4CDj0cAK8ctq3juz5j040p/NeKAPpFZHnKVJAZRjBEjK36
	 9MdmJZo2fdeYyHjBfmmQ/aKZwoQLWAnuyvsPkl4nzlbAh3iP29O0ETZUL6MxcVZ+ZXo68
	 OxEPxb8ijzoYbXJx8d1DA6YV+dguQsfclG4NRpGU7WNsiMy+A9kawoQlPWJpR2HChoEM6
	 WimJINq+l31VuNLusY43qLIzzacOdbVJydUs7Ky3lPmsV5CzQmzZMbbglJIeOhlLj76Dx
	 zqK4iIR7dfnq3iqExKNaFUTy7jr7JctJcnRj5e/kZezM4QzaFsWS1dNVd7HTz1UQ1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3fevgOq;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B107D606A68B
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B107D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3fevgOq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so47341885e9.3
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 04:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459277; x=1799064077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7nZi3/fj7+/9qOVsAG40/m47mP6fgI/qqqUsVwmQvs=;
        b=b3fevgOqOlFz74bQ2dMwc9bdO0eRk57FodcZ4+lFntXNJv9NVtoPviLS6Hz/mE5IAJ
         jQfl4XqSxWi0Ab5SyZH/RK0NEFPkGShkSMBXL7JRHz65Hw96Rbn0gdh+kySwAcmWasfO
         oUiGLgU1uqxnCoJEss3ZxUIV12RdwxUJmBBn78jeHSSp/3+13jtBQCu4e+v8IIfkF2Li
         pPnHVqKLzyRlSCKVDCwiPdOMohUB2FWeCO3erjmR1lEqDCzCvmkTbhcgEjLm8aawJ8Hb
         xH642JkjZV+y4j6hzfrYiJlIYgrgoY06Kn22josn/BKw4aeBfc2CK7yu+qN5dKwzWnS3
         1VTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459277; x=1799064077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a7nZi3/fj7+/9qOVsAG40/m47mP6fgI/qqqUsVwmQvs=;
        b=vvswVcVOlQmOfZjkw9pwenAqya6qZOO/yqmBXI6IjTm7fgXKAUmxOWfm4ryJkPffqE
         HpuKp4OgH6DXQcmMqnDPvj01+qRwxCopaTG/Ylr5Hr0ne7faXLbwqj1djUU/WXmlntyk
         tp3n5d3L4M4gbCmYmCaxOe4boEVEwa6s0s6iiKxugBrN21tCkcRW02f91YRArH3wDbWo
         COAHwy4cd27q6Iuyw8CGj7NGxRwlQxVudQz50+opQgUmtoKp3u5mDqEyNZuL63Rlb6ny
         akAbKTVSLZ2Lwi+Y1f05Phl+oBT6AiljtyCxxrxyeThQI3eafwcRjd5W+G5xqXInpwuz
         NwDg==
X-Forwarded-Encrypted: i=1; AL+hErEGKESa5B1eeeX8eSLiXoG611YzKAxy8ZTtozp6hh9pcOGYJEg6ZpkcsYUV75rn33+KsQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHna7LcMaZD77wkRcDFacEnLVRjqGP0dSeh1xztL7b5fumo+g/d
	gr/ZdQN69/0mZLnhwAnjcSzLAEs26qKsi+Gmn9+++AQ2tBd/bFirOzVe
X-Gm-Gg: AZFdTZc2741nDxSd7nVLMs7GCtHHiXmaq0inFWRSRzt+C0bpbIFei0XaNNxTYIvFoAy
	06TUsOdF9Ur78doKfoNZftg3WUrl1REX1aoXbKjI4z5iOu+fLp7tPdm18YaPvsbOMeKJrKi+m6M
	MjWMh7OegS9iwhIDeVJbJ+mVRHOGQlkq4pc++ZyTIsI577coZsKR6ZVeBSg1SFCejKx+5eL3scD
	8UA4hYgM3MjyN9+K2NU52CKQ43LV/BKyMHYMePdnzs2zI4ceaZRAP3ux5dvPURInQ/PoQcevtg7
	YXHiEBUBzuBgWBVXelQbffAS9F6/sCAqX31NNH8zy9EpYwPFm2eDnXLgwN4/s3qvHDn0csBmBxb
	L3pZwvufMWKBTuXfHbg1R2eaUEUVU3UoonyU0WWsBHymjdkvkGSuipuuy1ljIzERiJR/HZlQqMD
	vC5nsSZJV6KFSm/wAS0GMcJfMXfJymmqquFVTVb6LPPXvvVWMCp/KhdOKRPi4U9g3ipEgUW73Vt
	p/HAwBg2bzMiR0TB8+oFsCxhTuISN6IJoWoA5uZAIwl+AK18yr5B6IHZtkwSum0Z7nZQ7mgi7Z7
	r2P964VlCBWSEQfK/UeyNuCFk8VjHonULNtd/Nmk1MY92ljvuxhlD88BaOdfHP0+WN7V+fK9Cxu
	lTXG85UE7UwSCNiK2snOxe9/aTVhOTVfVPvM23NCc9T3gMuBnCjpTt5EUf2k3Gx3Oh4yAOFaH1/
	/JqFG97vD2srzZ972G+pWakvcRaiwJU+K2mBGtSLo0uZ2TTAgru70zCZ1YFiwbAoaEQoi7mEpP/
	NNydFfK1NLCbMNy28/HkqO/
X-Received: by 2002:a05:600c:3485:b0:4bd:c354:3886 with SMTP id 5b1f17b1804b1-4bdcf8e79fcmr294531095e9.34.1798459276949;
        Mon, 28 Dec 2026 04:01:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lukas Stockner <lukas@lukasstockner.de>,
	linuxppc-dev@lists.ozlabs.org,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/4] powerpc32/bpf: Add exception table entries for BPF_PROBE_MEMSX loads
Date: Mon, 28 Dec 2026 13:01:10 +0100
Message-ID: <20261228120110.57898-5-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
References: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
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

BPF_PROBE_MEMSX is a BPF_PROBE_MEM load that extends the sign. When its
address is not mapped, the program should get 0 and continue. But the JIT
adds an exception table entry only for BPF_PROBE_MEM, so the kernel
crashes.

Add the entry for both.

Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index df11a67027fc..a29162d1e5ad 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1115,7 +1115,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 					EMIT(PPC_RAW_LI(dst_reg_h, 0));
 			}
 
-			if (BPF_MODE(code) == BPF_PROBE_MEM) {
+			if (BPF_MODE(code) == BPF_PROBE_MEM || BPF_MODE(code) == BPF_PROBE_MEMSX) {
 				int insn_idx = ctx->idx - 1;
 				int jmp_off = 4;
 
@@ -1129,8 +1129,16 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				 * emitted for BPF_B/H/W case. So, set ex->insn to the
 				 * instruction that could fault and skip over both
 				 * instructions.
+				 *
+				 * BPF_PROBE_MEMSX always needs a second instruction for
+				 * the higher 32-bit and BPF_B a third one.
 				 */
-				if (size == BPF_DW || !fp->aux->verifier_zext) {
+				if (size == BPF_DW || BPF_MODE(code) == BPF_PROBE_MEMSX ||
+				    !fp->aux->verifier_zext) {
+					insn_idx -= 1;
+					jmp_off += 4;
+				}
+				if (size == BPF_B && BPF_MODE(code) == BPF_PROBE_MEMSX) {
 					insn_idx -= 1;
 					jmp_off += 4;
 				}
-- 
2.54.0 (Apple Git-157)

