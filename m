Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373024;
	b=qEsGtArPPBeNM/1VL6j1nJbEoSz9koNiCEplnxKlup4tzOcbVDcX0qNxc3octp6/C6ic
	 0YMQnUBPR7fM+svj1VMXRbe48fNzPYMWtbXOG42JRWjVGfLhNR+mcGKgAXorG2LvOBIwa
	 g37oZS5CXNXPHMEXB4JcFRfukSgkY5n92CVXu4v2oFz8aWiwn8A/niZX1EKfTZS+cT9hk
	 8zjM07NvxA61x40ETO5E+bZ6wCZ93NLHht0b2B0S7MAXNzHiSjYWcWHcCxgIFGXE+eurb
	 vBUl0EUAYoRaUuj8Iyvrsu3AvWrHWxNL5eT1D/dB427S5fZTOgj7Z7tNX8gT5bonk/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0e6WAu7OID0EQR3oug75dJPw1EJIJdnNWlzLpLcBrhM=;
	b=oGMkOvTPRiCXI0CeNTdzaU2OA3SD2LBiWUNz10ym80RM0FoKXYt7iJRf2FOg5l93IX8a
	 GxHg8qNp3zCnlhiLqAKKtbC9TXSiznreo6nj9ZmUl2Phnb+S5qSXw14bpNT4B8AdXnXa1
	 OWZnt0wvjiiMuOffQ+6S9tbxEgwjz2WdUHutS9ry+zqU55kvRf2xvssffZVJDaTdM+Bgd
	 7V/Z5mFM3bjt71wtZ6xwpurf4nJJDf+2zyzprnk6K8yS/g9rbh0BshTuQmZLFB6mUoM5b
	 07oABJlYdLZORgCNKz4RLz21/Z+TWIk6/9pIQoGpQP1c2KzBDjijBGq93XXZItrHROA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4TzW8GM;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EC5606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 22:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4TzW8GM
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5603d476bc8so4749041cf.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 14:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373023; x=1797977823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0e6WAu7OID0EQR3oug75dJPw1EJIJdnNWlzLpLcBrhM=;
        b=F4TzW8GMc2sQdMlrpgU3ou0/+T0d6C9uziAWAawI5ayzaZlh81HBUtB0/HM5VEBZ/L
         lxm+MadOJ8HvystQzWI3lU7kVh1OxoQ0LAOExGA25dktJ3t82/Cct7aFlu8+0LhRGn/r
         TNWY+ucndhcR7GXRRKWnTVOkI8hTl6H7TEKylJ7u5kIIG0pXmmsSuYOa6RT9w9iK3d91
         tBaBA4MmI85VA4+2YPtNG/CoXKmbwatZ35iY94Gkbc/dlQubabpTIyLZTV/AQpzv5Zyc
         dgW+k6KGahyTo89LvHZJ/Ulu42tDUIjWbdjCvLMYyjqE8aPehvY0eAJ78ibZRl4iAmE4
         yK/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373023; x=1797977823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e6WAu7OID0EQR3oug75dJPw1EJIJdnNWlzLpLcBrhM=;
        b=fAEFxXHuK+12muAZIZ1WtC7i5RzNjq9KSviQSYVqJPOBucgCOik9aZUtEvlhOqPTm8
         MaFozcibxPtVAlfiuntEo/W4iZs4rTJ6QYkhVGyfzptbK74/j6HulzeEDc6JXgsGNOvn
         JNCvwXi2ZInGjo3kRsAxzexkr8XawyVGLO7VdgGj5uzyG7/qH/p/gjWag6PmmpiHNf8+
         3aaUYyZ3+ElrfMTdeA008hWVPfHTsabNcUVZutjVeYWxLDnhepMUTMIkq0QqVIoVtXZb
         H4/S3XUGNEy7IHKzBb/L3wykF5ZNe8NqB3zaNQOZxj5YVemKBtDxmtfeIr0wsgTjcDZd
         kIRA==
X-Forwarded-Encrypted: i=1; AL+hErGzOVq3FviF6SIIY9m7TN+c/cAcEHa+JDz/C2jH6PIQNCzQtBI973Lv8fbR/v3Rstpiunk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl/GheXuxs8+b4AYe3CUk9jIlxdHIIYUsuqxV1Mh7oBaCPhx2H
	HVISOPqLbKGe/twFWYdIe7l32AkiCL6ufEfJ/hwCZUvHzgbPt4HOYxP0
X-Gm-Gg: AZFdTZc09SnCAE24Rs4A4ku7CUChPcAzyhcY9v4Bg8RiDH0PbLH0Z1wvWxMqNwvwbf6
	BJBWaG5N5B2qJVaYZmQvQFhPajCFSQItJvaQDeyf3E1qFyVLWDDlVso2Rwji7Ea4NWTb2DDl004
	Ksi9FQ67wqeRuq/VwVZPW4PWamZLglhLSu63pxzqRPjMuvenKg7IJmdlY0ij8O5HAYt7Arr8fzC
	9O6RheB2rbU/0MbGJi4Kpa9nuFQPsu/HShGXFqiaYacQvrNigkW24HGds0VvBKyyg54NzhN5xtq
	fUEfS0J6dEbX2rikzuf+ltzhZmTetGabKF2cp06rQej7ZJxWiZhemGs3vqpVpTGFbewRwGKL+mo
	PMt+nmm0ksavSQOK+2CnNIHb6a5/i0SQFK1wktrS3nX2gkpoh5AQUDlpiMFDuOIW1Ywz/M0Kbgc
	N/2NtAa9tgeXj5WmrboeT64kZAlzEb/FG96jmy1zKCjRSxcaWjkwU6iCKRRggGtQt+NEYNR7mcS
	q5O4bD/fSotwimpEpGxRr8RAAiuU3jA2gC8FjrNAMcEDsuFLlw5z868q/dr1VanRvrUt1n5Qn+m
	RzgzpEbjpNRYFfMCFsYM5PC3UJ2WqmkUMG/REqe1CY9tBWtQeOQaYwy7+5sOGqWM4S2s4KfKvPr
	aaab1LsgdURviluL7m/L6ePQZBw==
X-Received: by 2002:ac8:5d48:0:b0:535:1d90:ebcd with SMTP id d75a77b69052e-5603dd93bc7mr13015451cf.27.1797373023000;
        Tue, 15 Dec 2026 14:17:03 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm4825181cf.7.2026.12.15.14.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:17:02 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Song Liu <song@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Jiri Olsa <jolsa@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH bpf] bpf: Fix 32-bit page offset truncation in stack_map_build_id_offset()
Date: Wed, 16 Dec 2026 01:17:00 +0300
Message-ID: <20261215221700.111-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

stack_map_build_id_offset() computes the file offset of a user stack entry
as:

    return (vm_pgoff << PAGE_SHIFT) + ip - vm_start;

The shift is evaluated as unsigned long before promotion to u64.  On
32-bit kernels unsigned long is 32 bits, so mappings at file offsets at
or above 4 GiB lose the upper bits and the build ID offset reported for
that stack frame is wrong.

Cast vm_pgoff to u64 before shifting.

Reproduced on a 32-bit i386 kernel with CONFIG_BPF_SYSCALL=y: a BPF
perf-event program calls bpf_get_stackid() with BPF_F_USER_STACK into a
STACK_TRACE map with BPF_F_STACK_BUILD_ID while a child executes code
mapped at file offset 4 GiB (pgoff 0x100000).  Before the fix, the build
ID frame for that mapping reports offset 0x5; after the fix, it reports
0x100000005.

Fixes: 615755a77b24 ("bpf: extend stackmap to save binary_build_id+offset instead of address")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/bpf/stackmap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
index f25f5585e578..2d59641083a5 100644
--- a/kernel/bpf/stackmap.c
+++ b/kernel/bpf/stackmap.c
@@ -162,7 +162,7 @@ static inline void stack_map_build_id_set_ip(struct bpf_stack_build_id *id)
 static inline u64 stack_map_build_id_offset(unsigned long vm_pgoff,
 					    unsigned long vm_start, u64 ip)
 {
-	return (vm_pgoff << PAGE_SHIFT) + ip - vm_start;
+	return ((u64)vm_pgoff << PAGE_SHIFT) + ip - vm_start;
 }
 
 static inline void stack_map_build_id_set_valid(struct bpf_stack_build_id *id,
-- 
2.43.0

