Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849360;
	b=hNGBWpbFEPmwZ35CjIs9NbgP1IpOP7swH3hajunPWJ/TTmmK2mhWJM7KF7s7kJhxn/VK
	 qbupnNDEjxyr8Waz7kA+ptraNxoTCiFBplzrdJopn5drP4L6gVmwhv217k41gbAxuV18n
	 g6BCQZuC+g9p8GGQ613C+9dOqz3qw29BMm2iuAA9f9Gzw0tyKrH/FHPLYNAZn/aeJO/5+
	 txCAl2oaJrpTQxDTiJR0wrM52b7ipfaZL7ynAix8Imvp9BPrg09WMHwvAitzRvJydalOB
	 eeJxqBEPdF001czvnqhFvKx2D5P6W7T19dfSup2BzNH30qbEOSxbnKyinq3a6zBewZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=iHEP+nPF63HnULPauvbV5KVdd7FuS1yhtFuueO26xjo=;
	b=siyi74r47PQtCwsJ92Vc3eakQsK0Zq9A4FdWYO5uBVouZ5rWtblhLNAugUhNtC2ik2Br
	 uYY1kxh60hfZ3+0s1caEjAFykjLsgbaHzZyDtoeiJKMlUYTqUwk5P+P3Ad+ecSxefPfqf
	 VXRxStlKOOAdqCuLU7/e/vADW22gSUOwQ9dpGSsbH4oBBucFT5t9OY+dKuLhlsRg89ta/
	 SZWIprQ/Mpw54LjdFo8z4CwP0p+ho3OMrMoaACtKf3WCDtx5783lyrTq/UwrV8ju8+seB
	 7AohmlxzXH5OCZZn8EbzyxfDBca3mUwIHmmBy6BsyGg84dSv8RFSF1Ey4V14RPzDE+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxa4v+Td;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBA4606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFBA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxa4v+Td
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f03983bc4cso417020e0c.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849359; x=1797454159; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iHEP+nPF63HnULPauvbV5KVdd7FuS1yhtFuueO26xjo=;
        b=nxa4v+Td3caxy5KWbPbSrecfEk553iDMci23munJdlfG1wePisg4gpCkTn34gtdzvV
         zEXSAEctbFOUowJjbFOUYkGniIGcwSLIJ/1NXzlDPky2k523sJoQc6ZX96h6sdVMW6a1
         OJWR6Gpa5qCV4O/Cm5nnTaejo+/MMApPcG13bpqS8vayUggmheZdZbO058XzbtTzCjQV
         oG/l0jmZD1yBoMm52cBgiV+to5BXiknKrbzEzs1aWo4INAKzRhM7rDV0rq7rEEHLn9Jt
         kyxiykWQCiDIrkOckMsJZ8x7aGPnjiUcgpzzBgJLGMUxQCJLm1xEJ/LwhLIEGl6XZ5OI
         UWig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849359; x=1797454159;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHEP+nPF63HnULPauvbV5KVdd7FuS1yhtFuueO26xjo=;
        b=J5aFGVc/fyiQIo41YK/CrEGxvL9Hp9NxOnTEO1VCdg0R3kvaDQc2wPbFmU/yTXfTjF
         CjELCDBMgJxXIeuNgyHBiEyJOJXjsxR5vmPyViazSh6vOEPt96DnTC8GEUC6VmmTcEkl
         Y3/RHa2H/+4ANJLdtYxHOojtOmLA2DL2BycYX8TPFH60C7ogvHLqoYLr89CfwUEbUKPG
         h4dp3xriH/2d/8mtmwhnDURg4rT/2i0p8LrJPX66kvF+bCcfArh+JVfI5QtE83pVQN6l
         t9zZbdpVtHde0fXhSoSOshKF22edRHk9vYZs3lOzC5+tYdjawowjyiwtXF/SFznpdgw3
         GoiQ==
X-Forwarded-Encrypted: i=1; AL+hErHk0/XD2zVdikX0CULelAMaBZVN/xgXihZdculEeI8+QVJy0K62jtLc1uDx0gOjaFk8z7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHliH1iWzv4pwz+b5U1/Wsp5Rbaqp91OGrXfaIR2k3A1K6Z1uf0
	It8YFLL4uVk4Q6jMoKLVxXaVIN9aKj4MQKsiAcUBph5rbJ6DA8J0f9J/
X-Gm-Gg: AZFdTZdiir5L8dIEcphDqgaP57lVdpQg97VWxiQ2lIzD9zagVgxiOYLBZmR6HMeswqq
	uKnSXRZ9lLvNHffaQXnEon3GPCjGUzCtf36fPMBP8ftx2YFyARn7/20uc11N2sfVujonWtbCgmv
	1oQmaJ5hVXNd2DPTj/Alab7tEHiwLD3FefaPZlJYAogU/esddOToS99GbJZqfoLOWSAFbFng7Qi
	BzOUpioacq9E+hta1R4//meDp5jJ2SKeVa67pRk65n7qQH2dIc+XV+8yNKDligdg85+LTB6bDZr
	4zpjEIl9CzvSq28/w03v24wEwlNATbTACJCZ4ckFv/24VVSRhp7K2bL0OK1nkRSL5K+XIWzjaiZ
	MU3A88DUmi6z07trlvnjh82VT46LqxPPrQDJ9lXN8GCJNzNMKYdz2384hrEBjP111/qfkel+M6n
	66N8pUa5TgiMg6f8jBO+67P+95pVi70FEL12vou4LoRhuk8dxuEIRymJ8XnVjehfo2oK/kCKETt
	BQ0/u8svIpq//vy5GhFwZlE1rLiZimGkhZnXUwx58TkVoJe8uGJFH1YAxtJRQeoYQbpmRs3tGIx
	3gpGC8w8tfFYnrcaE66gMvNQ/yLYuK5uJyY3E9apq086CiDOh0uNRsKsQEDemmrz3HRvWBBSBff
	tFTKCAW6s51bT9hX7RP3Q1o1IgZxB8JADkQ==
X-Received: by 2002:a05:6122:d11:b0:5f0:4690:dcd7 with SMTP id 71dfb90a1353d-5f05315d616mr1557569e0c.3.1796849358674;
        Wed, 09 Dec 2026 12:49:18 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05302d45bsm1219361e0c.4.2026.12.09.12.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:49:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:49:09 -0800
Message-Id: <DNGHXNP2Y2HQ.26UHY4C7W53OC@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Quentin Monnet" <qmo@kernel.org>,
 "Tejun Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Andrea
 Righi" <arighi@nvidia.com>, "Changwoo Min" <changwoo@igalia.com>,
 <sched-ext@lists.linux.dev>, "Jose E . Marchesi"
 <jose.marchesi@oracle.com>, "David Faust" <david.faust@oracle.com>
Subject: Re: [PATCH bpf-next 0/3] bpf: Use GCC's __arena keyword for the BPF
 arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <20261209184915.3323180-1-vineet.gupta@linux.dev>
References: <20261209184915.3323180-1-vineet.gupta@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 10:49 AM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>  23 files changed, 110 insertions(+), 45 deletions(-)

Instead of touching every test, let's handle it the headers:

diff --git a/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h b/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
index 0eba529..67c99e1 100644
--- a/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
+++ b/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
@@ -44,6 +44,11 @@
 #define cast_user(ptr) bpf_addr_space_cast(ptr, 1, 0)
 #endif
 
+/* Once __arena is defined, GCC and clang are the same to the progs. */
+#ifdef __BPF_FEATURE_ARENA
+#define __BPF_FEATURE_ADDR_SPACE_CAST 1
+#endif
+
 void __arena* bpf_arena_alloc_pages(void *map, void __arena *addr, __u32 page_cnt,
 				    int node_id, __u64 flags) __ksym __weak;
 int bpf_arena_reserve_pages(void *map, void __arena *addr, __u32 page_cnt) __ksym __weak;
diff --git a/tools/testing/selftests/bpf/progs/bpf_misc.h b/tools/testing/selftests/bpf/progs/bpf_misc.h
index ab9ded6..e0f7623 100644
--- a/tools/testing/selftests/bpf/progs/bpf_misc.h
+++ b/tools/testing/selftests/bpf/progs/bpf_misc.h
@@ -166,7 +166,7 @@
 #define __success		__test_tag("test_expect_success")
 #define __description(desc)	__test_tag("test_description=" desc)
 #define __skip(reason)		__test_tag("test_skip=" reason)
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 #define __skip_without_arena
 #else
 #define __skip_without_arena	__skip("compiler does not support the arena address space")
diff --git a/tools/testing/selftests/bpf/progs/verifier_loop_need.c b/tools/testing/selftests/bpf/progs/verifier_loop_need.c
index b871dc8..a9e36f8 100644
--- a/tools/testing/selftests/bpf/progs/verifier_loop_need.c
+++ b/tools/testing/selftests/bpf/progs/verifier_loop_need.c
@@ -188,7 +188,6 @@ __naked void constant_argument(void)
 	     "if r0 == 0 goto +3; r1 = r0; r2 = 0; call %[bpf_ringbuf_discard];");
 }
 
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
 /* Nothing checks where a pointer to arena points to */
 OK("an address in arena is not followed")
 NOT_WALKED
@@ -198,7 +197,7 @@ __naked void arena_address(void)
 	"r1 = %[arena] ll;"
 	"r6 = 1;"
 	"r7 = 0;"
-"1:	r1 = addr_space_cast(r6, 0x0, 0x1);"
+"1:	r1 = addr_space_cast(r6, 0, 1);"
 	"r0 = *(u64 *)(r1 + 0);"
 	"r6 *= 3;"
 	"r7 += 1;"
@@ -207,7 +206,6 @@ __naked void arena_address(void)
 	"exit;"
 	:: __imm_addr(arena) : __clobber_all);
 }
-#endif
 
 /*
  *	p = NULL; for (i = 0; i < 3; i++) { if (have) n += *p; p = &val; have = 1; }

pw-bot: cr
