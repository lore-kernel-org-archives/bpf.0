Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288348;
	b=Orr/7jtRiicKnb0C3QRxtDsMZWwaTmP9pK8c2qd/51mUBEXa+IwWaUhEeM+QLLW4z8go
	 QPG4C8euFk3J3VY1O8C2RKDIvRUmufvrD1Fbur15ZaxTeQLatoiYZYs6zKmFPKd9emVrj
	 3zHoYHuDGi9YZQc9fM77JbgSNqNCctIk+1tJF83YL++BIIBFrfSE8SCOXpnENcJvXuOs7
	 ygtK67X+x6MowfeI+CDX+Gfvpjbx6FFwJKaqCc9mnfOCGIuTrZKvB+TT6QeDrEK28QPb4
	 eLMnheHf9KlEeccDtuy0GUQjzTo9eCc4i8IdaY3ET0C2OQxpkDu86par+BkqnRUv6IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JyxqdrO0im0RnUQYuFfbfoykbng1j3M6MN/J01gHH7s=;
	b=rODwuA9/uDF0h7PHXziFJFMuaMjJqMvhoqIWmZUcL3eCsLFICWhv/aZstA1N66tGcvSB
	 SGIsTidY/W1nRp8XWe2QCtQQFCiWPTw4Pdk0J+ODBJFSHWn10yOh7+lLRdAxqeCPHQkKA
	 A6sPqE2gcwONtSnffB5f5m0hGaEvCBB/WW2CTwDzyfcSx5KLpnQXzDzOgrmLI4Tbd5nCS
	 AOHUYxli5RG34Rw7EcNFTpP1kKnzfkIi925VVutxtvlJhXZWmkbljQKqFfIEalUhoe3Ry
	 10t2OVV5GqH2HS19WBERG/irrZcv2DlPjXMAv7yWkVeABoLoxqQNVyinKbAhqrD8Hrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=m+Ihv8Zy;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6C3606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 22:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C6C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=m+Ihv8Zy
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b2f59de176so55367b3a.2
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797288348; x=1797893148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JyxqdrO0im0RnUQYuFfbfoykbng1j3M6MN/J01gHH7s=;
        b=m+Ihv8ZyBIW8ebT/YRP27Izq5te/vWkw132zrlFvtqGQTG/zKnuiPV/5w40C3KNOk2
         UOh3ommolCWNtqDmcBW2gfN7cbpAT9z7ib7dy5c+x4DP5bGOTsAbL2CuPxa99zFABWAR
         +w9DQ5g62Yt92ojRmznwV+3UunV9J2yvqsBAhyAuU8AzzuFAC8oOecid4ibbL4mQqQVQ
         PqMTbez/5I+c0VN3a4Txecq9KOxI2IH1+DMaaIy/emHXKq8UlDMac8k16C6hCZ/yEnjx
         enjSbdG7Mj0QjIWHTHoOLeAKP8viMXWxBVMQShO2gjYrjrOuJw3aH0h3qwdfaUeJma7M
         rF3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288348; x=1797893148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JyxqdrO0im0RnUQYuFfbfoykbng1j3M6MN/J01gHH7s=;
        b=Phdp9pg8bcKUUfgGCzP0OpQvEbZ+jjeKka7+qm5B98+KoKcKVSOaU4n2PpgXnSRl6y
         igr+8/Z6HQfO9eKJ0p3W/XLpf3e6xbBm2Qdqn8AFMYxFlpc0sfLlPVg8yd4YxKg1ny1K
         GYAu/lXTgEy5jl0Qiur+Zzhqi58TCGvo1yMfsrtfgMR9LKccmtQoRBpbP3Q6bbS70nVK
         Z6RNLQP3272dIqi9QSbWq3KHCeOs5grr4rWQn0Gmahv3755KjC4fm8RagcRrdShSQOmz
         xREJDcGiDJkDQL+PRgJY1MbZ7OwBWcC0TLhwQIGhFBg+mgYrBa6cug/XrSzatdNxa6XL
         H/RA==
X-Forwarded-Encrypted: i=1; AL+hErGTIczyK/ceojNZsueeeE7OBRxSa9Yz5NbpWaJBJadSC06FasdMTAW+DB+uUWIyCaat9VU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmx806y1G2ZrWfUmKoioQFBGNVf52svOyQeMAAVQh6u4IchscN
	sV+U5yquhskS78ktPrk3BBfECJZwczx0uS+0h7nE8rsLWld8rZzzMOyMRZkntmiSDuI=
X-Gm-Gg: AZFdTZc/Zf7zEhV3Hr66jhq6xtnjVCY8j7IA5U8Y6Q8VLoeodRsfoF13ip3mAi53N6E
	Cqe+PUlGG24iqAIJ3XOO3y4/g4JTwIVXr+8HomjDMEXwGK2cnKsAuF/49S/mFNq7B3k0Xl4roa7
	3GdYf5Rm8b6Cm3QXz61HrL2B9EmuPJyRz6KH0i+ar82Dro/yfSq/6veVwJt7BKq8jSKVSEhsblH
	dLmgrR5FAc1ZdoSrcmLoz5kJLaD3KrZzChZapW0yTQki5sgiXuuuRpFY1Xip0LhynVXypjVKf43
	EAwhtE2mWnWmUHJ7WJe0ygpc44v8UpM3PkFTNL+chfFJhZ3FuP35twwHSn4N+jznHAaUjYV41+/
	9QnUnZBi4uLVPM4C+NoF0JopVdEhRGSMFzanBlhcGc4XtvBWoDXbHHvOmVm+7MppR0/KfYlCicc
	VpfzWMeVAxDu+rYSxW1S4c4n9EfUXD45o00vTAIusrmqsATO+M/jTvd4j0/IS46qG5Q3DIjfbel
	kBywHE3gobz2PkM4qp7b/wvyKTBnC7k1T7VjyFcJCuwN1WGv4lpD5+GOYTTdiRtZD0lQzjlxTpy
	9ILb62p+xoofKO+tPbZdrNP3T1onOhilXyjuql7DdaNbakr7eLRtgcSt1pxy4jemAd0juFxq1Xm
	GZPNEiHpPtqr0Sya9d4CrFPIaSATx3EVDBzpQDkCqSS66nnaCL0jbpQXVs2uUPNQ7FZY5jfKEGw
	3efktAljPX+VjeLfvWXokcQwFI4kW6wXUfV8dx7NVuTT6WFqGj/gJlGJpOlywq1CtVnYdivE8NU
	zNxRgRaxsuYOfuONr9gUhhy/ugtnOQekFJVmVK/xQHUJk7agPcK5+aaWhlk3Wfz73Rh4g==
X-Received: by 2002:a05:6a00:4ac4:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8e9eb095346mr6809693b3a.36.1797288347726;
        Mon, 14 Dec 2026 14:45:47 -0800 (PST)
Received: from langston-ubuntu.galois.com ([2607:f0db:500:3::2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef61c215f8sm25637b3a.38.2026.12.14.14.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:45:47 -0800 (PST)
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
Subject: [PATCH bpf-next v5 1/3] bpf: Preserve stack depth reserved for tail callers
Date: Mon, 14 Dec 2026 22:45:29 +0000
Message-ID: <20261214224538.483666-2-langston@galois.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214224538.483666-1-langston@galois.com>
References: <20261214224538.483666-1-langston@galois.com>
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
overwritten. In the interpreter, and in JITs that don't support tail
calls from subprogs, such as x86_32 and arm32, a tail callee can then
perform OOB writes to the kernel stack. With the interpreter:

  BUG: KASAN: stack-out-of-bounds in ___bpf_prog_run+0x9f52/0xb4a0
  Write of size 8 at addr ffa0000000c8f638 by task test_progs/118
  Call Trace:
   ___bpf_prog_run+0x9f52/0xb4a0
   __bpf_prog_run32+0xc3/0x100
   bpf_test_run+0x428/0xaa0
   bpf_prog_test_run_skb+0x11e4/0x2e40

This affects kernels built with the interpreter, i.e. with
CONFIG_BPF_JIT_ALWAYS_ON=n, when net.core.bpf_jit_enable=0 or on
architectures without a JIT, and kernels using a JIT that doesn't
support tail calls from subprogs, such as x86_32 and arm32. x86_64 and
arm64 always use a JIT that supports them. Loading the programs
generally requires privileges, but once attached, e.g. as a socket
filter, they may run on packets received from the network.

Keep the larger depth when finalizing the main program's stack depth.

The bug was found by Claude Opus 5.5, which also helped write and test
this fix.

Fixes: 011832b97b31 ("bpf: Introduce may_goto instruction")
Signed-off-by: Langston Barrett <langston.barrett@gmail.com>
---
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
-- 
2.43.0

