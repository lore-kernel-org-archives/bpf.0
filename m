Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006820;
	b=cegtWkI2l0wt/3iOpXvT+q/by3KKQTAbTXcoH5vyf8CL5s1NC+Qows7wgxcpGFJ10wR9
	 Dc24paYAavNDV/oJyWnchmhRSb+zFTNDMYmh6+A452ZT2UA2bbSEKLnMSka/1as/Eqj54
	 dYmT2Z91W3qBOBsNUJ6YXZJAfM3x7yDEtelc+/wylxrnsHqIyroOLXivv6c1utFZ22G/g
	 JGMBj8d8M2QW1ostLt2cJ6PmAn/DF+kU7ok8az1dA0XqGY5TUF0CUy4DaOiM76sfJWoGS
	 86pexMITxwVF+zHdFNcVw0ULxY79wJoEghI9uDZZch5xZoIjZiYJ0KJaOGXMi3s2bgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfEAq6GWm1nY5gR0O66MmPBGgfP3Yzf3lioXP9JhSzc=;
	b=crsliUPtJ7R9XAPXvbDmFDlklA9ero8rtLRMU1RX8AzQPBzqyGOYLacQIKWqMmE9dq26
	 aaplYR5vxJM+sWrMdNR5AqJ3ujgXOdoEbBQhbh+Faqyxg2D7de5dIwHE0ZlqL/aWCEqI6
	 AuYAqCMpzIpZfREDSKLVINqr2EvhkKEFuvySms7WRRMklJEbLg7WwXnCTZJ67lqzkpx62
	 Dpex703VEZblJYMY2ZRwuv/Tp4530ph32KWOjlzssenpLRZl8VruG4qgrwUbBZVQCyVwf
	 dN3q1J9dRLvXrj3MapjWMBmGl/idM6FBZnwbpKquan6JqoVmkVoKdL/4oCs88dLUrvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=EDG4u6T2;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9157606A33B
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9157606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=EDG4u6T2
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so714594a91.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797006819; x=1797611619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SfEAq6GWm1nY5gR0O66MmPBGgfP3Yzf3lioXP9JhSzc=;
        b=EDG4u6T20WiET/AfBo+0bO3z9n7cX5CJzzs/YsKNxuen/YoH+NDrnJr+EZ+UuhtpuL
         ADG9e7+XbeyQ+yh/upjxriLePfJ/JhTdqBCFyqq/mHNhTdBSL1K99E89YItacvUSWx0y
         udVSC5tpDPKRAxCFC8uy6c8VreEAAsecQrDJxVtEPIh5vz2Imnk8yfXbze/RcuUeyY9v
         sic41nBGyW1ByoAy91msu0sT+5iUsjk6JmkcbTBVW/oNu1DRlNGkYRONEkQj0eSe4xmh
         CY74vA5KgppRq+4mJVlHo+EHI/z/qK7acGIOEyl8pdnBFfgTaviDIkKgMPs4tNbxhesq
         w9/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006819; x=1797611619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SfEAq6GWm1nY5gR0O66MmPBGgfP3Yzf3lioXP9JhSzc=;
        b=sUhjkTs6Io4b/NGkuP/MyhvnVlliPcEYuIZJcHrRmrEkaQuGLfbRYvzGjYjUgKCYEE
         d8XUC5jQ3E71ndVSXWrVBLJr/sN/xlz2XgJAiJzVi2nobegEbsunJJWsorB4r78PcqG4
         QzDbNzNkpbQ5iYBC/NFlHv8+uo2759qR6ZZqLjtSAqKgVZZo+1JUMuX1PXIpuBC8qB+N
         8ED/rWve1BPSHC6QJggY/SDbALE9aG4A6nKdtJh9By4UDgz4TacI6j7yw721PmKC2SJR
         gMyvtWi2drmgaDzBxNLRvjQH6dXBCf7hcDVae/E5bF7Eetv9usyo3rFqt0mHw4M3g7TB
         8zAA==
X-Forwarded-Encrypted: i=1; AL+hErGcWrLbe+lJq3M8UrSZHjLQma8UzdRiZh8+M2G7Rok9wSfkIHx6HpBECzZZmDY/Y0hESDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpLWNuYJzztrSfM6vRsbRhVR4ECqEz2jqSzV4YTjPieLbAcCOV
	V+LsFcb+4Q1q6wEGpefkjFxZ3XuCqhZuyE1N474jby5Z6xA9jtlqui1z2R7aEm1hYJs=
X-Gm-Gg: AZFdTZc5+1OwSVlWQPdnVosksKjnLYPGfDn/6YsY3ueoTCENjm2B8Wn4MbLULp99Neh
	wguCrLrNqaqCIMj33o9/GoEMZt1Karovr2r+tplSoEKbdLFbj6OYw7Gs+JdlBq1IKuWDU0VqgNR
	SzPymtp1GCswQiJLuSwVi0diRiCkgZJc/2PCe5iXDxnwNYYgGKx/BH6Ho5fGj7zGvF85b1NJvFg
	G84yIJmW1lvJIOryJhDTDDRfW3I+L5fL9Kol/Lhv3iD0x8k+5/zy6WG70kEw9erCpWAf6376yVm
	OUER052DU+cwjUEo/Mmp6kpW21d1GwsxxZ2savCgJ2KJIl/upWbG4SEQsEbf4f8blhNRC1CXhKw
	K5HDtMsjZzIyXphL3Lexy/aAgzCY3n9SYfVdWoL/3pGpq3wqhzZONgj4bNkpD4VnfyS3FekTU0b
	9oTMGO8hHTu0Q1woDg6+mznXbXVBko8z/mDQ2mJRsL0p1TEpU4IPWaFQ6JHo2diUdNmJt/sL6cZ
	rDZo1kn7i3jj0wWliYAR5sXCsh7ou06B8eYLQIEYX8bee+ypWt6oRsKd1hau7NMGNlM84ho5MOj
	w2WwE5Iz2j2iSwV+/hSJ62lzdtjqZPC0iyB9hIzK+37KK4d6Wuhsx5uE0MjB3sjEvkgOMaGPHK7
	KmJOPquj5ce5QCoNQjlvPmlibSmgXUZ4DX/UxnPwn3Hca1usOYHzw1hSl9IBJeQVFNU92NcB3CH
	4zFUhMSPWQregSvm9EI4LeCraK078mVukZ/Oxz9rSFCgkSKpTACErpQ40mb4hBxjZzD0PGeHeJI
	ILXJEHGebmv9wxKDLQB1LKxStvvIWrOcOnx1gIH4ANF0/VM/AK28qvUcJeY2qxIAjDSlQ==
X-Received: by 2002:a17:90b:2e52:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3b8ba6d6825mr2694660a91.10.1797006819050;
        Fri, 11 Dec 2026 08:33:39 -0800 (PST)
Received: from langston-ubuntu.galois.com ([2607:f0db:500:3::2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm4425068a91.16.2026.12.11.08.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:33:38 -0800 (PST)
From: langston@galois.com
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Langston Barrett <langston@galois.com>,
	bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Langston Barrett <langston.barrett@gmail.com>
Subject: [PATCH bpf-next v3] bpf: Preserve interpreter stack depth for tail calls
Date: Fri, 11 Dec 2026 16:33:15 +0000
Message-ID: <20261211163317.4035150-1-langston@galois.com>
X-Mailer: git-send-email 2.56.1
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

From: Langston Barrett <langston@galois.com>

A tail call reuses the caller's stack space. The verifier initially
reserves MAX_BPF_STACK for a tail caller, but this value is later
overwritten. In the interpreter, a tail callee can then perform OOB
writes to the kernel stack.

  BUG: KASAN: stack-out-of-bounds in ___bpf_prog_run+0x9f52/0xb4a0
  Write of size 8 at addr ffa0000000c8f638 by task test_progs/118
  Call Trace:
   ___bpf_prog_run+0x9f52/0xb4a0
   __bpf_prog_run32+0xc3/0x100
   bpf_test_run+0x428/0xaa0
   bpf_prog_test_run_skb+0x11e4/0x2e40

This affects kernels built with the interpreter, i.e. with
CONFIG_BPF_JIT_ALWAYS_ON=n, when net.core.bpf_jit_enable=0 or on
architectures without a JIT. x86_64 and arm64 always use the JIT.
Loading the programs generally requires privileges, but once attached,
e.g. as a socket filter, they may run on packets received from the
network.

Keep the larger depth when finalizing the main program's stack depth.

The bug was found by Claude Opus 5.5, which also helped write and test
this fix.

Fixes: 011832b97b31 ("bpf: Introduce may_goto instruction")
Signed-off-by: Langston Barrett <langston.barrett@gmail.com>
---
Testing, on x86_64 with KASAN under QEMU.

- A reproducer (a caller with no stack tail-calls a target that stores
  to all of MAX_BPF_STACK) triggers the KASAN report above with
  net.core.bpf_jit_enable=0, and returns the expected result with this
  patch.
- test_verifier: all pass with and without the patch.

I didn't add a selftest, because the standard selftest configs all
enable CONFIG_BPF_JIT_ALWAYS_ON, so it would pass with or without this
patch. I can add one if it's wanted.

v2 -> v3:
- Rebase onto bpf-next and send inline as [PATCH bpf-next] (Alexei)
- Describe the impact and how the bug was found in the changelog

v1 -> v2:
- Add commit message, Signed-off-by and Fixes tags (Sashiko)

v2: https://lore.kernel.org/bpf/CAJgWQAoKc=wUghUkbzJvNQs+voLH-MgsUqzDmtyG+FQeUpkeMw@mail.gmail.com/
v1: https://lore.kernel.org/bpf/CAJgWQApi88Ad7cPOFLLFgCc9pk0CURQ8K5KFpxHGZeujn-x7qg@mail.gmail.com/

 kernel/bpf/fixups.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 82eb9185c..15c48bb84 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -4078,7 +4078,8 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 	if (ret)
 		return ret;
 	prog = env->prog;
-	prog->aux->stack_depth = subprogs[0].stack_depth;
+	prog->aux->stack_depth = max_t(u32, prog->aux->stack_depth,
+				       subprogs[0].stack_depth);
 
 	/* Since poke tab is now finalized, publish aux to tracker. */
 	for (i = 0; i < prog->aux->size_poke_tab; i++) {

base-commit: b44c1fbc3808f72bebf59bad1cc1a00594b7d715
-- 
2.43.0

