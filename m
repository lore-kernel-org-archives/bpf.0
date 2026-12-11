Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011840;
	b=g4vbv69DMbqjq1TMBza3t39lZzq0efqJNh+hEpWQKJ5G6kaO+W7X2/MX49LrplYtSyD7
	 BYOapGjqxfPDg7iXCxzRj5RLAgAvjJqvh2zKcz+C80zSzoRxocjLMFL/6vW+n4nz4K5DD
	 ewwySNJRLg4Lk9HVUN1J+XeC9/d/vcTcOhhBlXQzs+Kp0PqeaNFLibDbson8T6Ylt2d7+
	 HSRZ79UlEeaOyLYjnsabwYLh0CsJAs7Ozr0PfXYkzXW2d+fN8U0HsWq+XKv8BGn4xjRzi
	 kQw5ODJ64PEusGg+mDBInVA+sylYFGgZzGp6bqf7P3tcCO4FwT8IBorIpEIduxWW+Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZTJ+Ct/xRfWId8LxJKnurJa+4KEDuRzMX9Rr6x1Jakg=;
	b=ZmusQRZpbD8hIcg26jqkP5myu3eJotI+Qg5s4J4OmtJkyxW9SJjEVR4Vci4Yy37s8/WE
	 H+fF2dLbwjwsZNuDtGdVFNUwfRz/8fWvjA54TH/kNxG3whxKp4PKq4wqnjy5Ly0bLSAWs
	 Jy/jxWwMpQRrHZurzBdolDxAyWJhyzFsOofyV52iT94ONnL62u/DE1zJNe+1UxbbVwcsV
	 UilJ0ublCT/Mz/lWxvT+myJ7osOk2+NjMsvcu4gwq6TPXvpI0CqcOHaook/OZg0wVGCti
	 F3YrCp4v3H+bIWj3PEyem7jI6saWbIIqER1ZB4Y1ADsMQb5F+j5j7brUwaiNaGf23Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=MMHiXKpd;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96264606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 17:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96264606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=MMHiXKpd
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14f644f55so544172a12.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 09:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797011839; x=1797616639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZTJ+Ct/xRfWId8LxJKnurJa+4KEDuRzMX9Rr6x1Jakg=;
        b=MMHiXKpdHpyhB9eI4DGDBVEMfsyl5NIVk+9+TlxExBVq2Jl0MNN3dxh1CQdfRT/hs+
         ZDgjxt8U2E3Lr+6rJ3aQRpBCAy0f29Wh3kpyU7SbHFBTPejL8lirl56RgtaBG01cQJFk
         mw1e2/wuD9xyB6smDL8kiT96SG/Avlvcwa7RtCjzd0xCL84xoBSDbPeARisR6clXfuzf
         hh1UojTzh0IrvV5inVPfb00vtfbzAr/YPnqea/VEhSitjx9Nx5R0qGtbHMqlgC/plfog
         I+8VR6nllE61in0yYsNKCiBqMuurSgajFSH8zBx02FQ1ENXpPkkvtMCfAHgYZ+3gfTNh
         387w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011839; x=1797616639;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZTJ+Ct/xRfWId8LxJKnurJa+4KEDuRzMX9Rr6x1Jakg=;
        b=yVGRtFRz82Nk10tcG5R7b368hBCgqq3pcZDWrUaq+bg2RxeIC3KupUrG/VPXZedduh
         Z01wgPJZii2IgYmAphM5KvxK8s8YZk5UyDJU0J9u9AFltvclBxtdqQjwvYu4dd49BYof
         XKKTjEc20tulTQ8sPL1W601J8QfxOKNulQvCysFPog8skEYjoKXT82KjPrCsCPGC/xIK
         GTnTWCo/wEKsMXchkVG8oc8upYozmPTwy9Ybor+H5vpAsRp6pgjLH+12+y5i5YrqzJ6W
         PZuxj31tIDJ/UKM1lbI11W2WnNQGsXRfhslMP72DGdKoy9q6w98mgoVhmikuRLPL5GmB
         kszw==
X-Forwarded-Encrypted: i=1; AL+hErHDm4vTGEExS3FIUbNAJSDT2pIB4EN9DC8yIw+Bly41jZAe1lpKw7njhObLbGEaxsusNa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrCB61aQOjbqAGO84dIDAAAah6JgaRvgcVOHPXI88KWxZYfLgX
	um7jEiXIfFlm7myRoAaMDT0hbPZbUWYuEAs+WoEZdnSt8oVDihP6bxIhQ85wzm2y2Jg=
X-Gm-Gg: AZFdTZcCINDAUhJQlKXppwnl4SNMG+YBQM58h9W/fJXTMUXJXFCYUBi8n0GC1qeOtpo
	zIOxC7p3/WMUOIaoygxgcXncWPuUnQACNaeTObDRltcmB8WjUXluoEFlZxRRvF6p+7+HnYm0UXk
	MS6bxB82DP4wpzJmYbjQtbByMN8Lm4bEwuPhr9hyQnNCiEVwhgBUgGDkYRaBemjFiDTxvD70Bd1
	jSC5YBOrbeXZj3NevVVCo1E9PWMZTN5REAbzDaEChHsTEVcXJPahWhlcHltMYspC0aU/RoT+h8b
	LosuDxHTPiQpkps5ybgbVA142G1SPuzp9n+xiv+X8f9ngZ9CYb+zvkHBZPgTYlhzAF9iwXLrt+r
	w1V8LUR0ElIOZps/p0iQ+qvmiIqJcL0JUKGnQ7RIGsUDs9PwcMISXfZCIfgBcfV3FtkRGHBnnIj
	nN6hl/oNCEMMZgl2E1Cj5Gcs397WT08YxBmohruB0qt/ORSASkFTLJdyYCkpwq668/AEwQhcuEs
	AU63PKQJlvqWeyzHPL+uJ/nqBJie9nA9s+M/8iMEtqKfJyzsxnJZvzlCdi6pUhHjJiVuzSZ0Yar
	1NfflzWd6FUxP3faRCN5bwizJS4lVJAY1G+sr+6UWIG3OSk82uscUivNqRmY4OGXYdYxXihedYq
	w9cL9+gm30i5pjGRyyaF8BXYYVTIbVITHycg3BswqBbD9df6NTqVGdZVEwBNlFsOANHt36Udxvf
	Lg1yxDf33Pj135/quTPOm1KEgXrJmB6w7ZZDb6LE2goFvnCV7mA3X0+515T5UggP5T7EIzoP4aV
	WkMZuwLORsICyWc7hWlGriNP8SekBnuFslNBDznIuyvTspwzIybAhQiu3Mo80sYYi64ig==
X-Received: by 2002:a17:90b:4a03:b0:3b5:c654:bd84 with SMTP id 98e67ed59e1d1-3b8ba803374mr3321076a91.60.1797011838714;
        Fri, 11 Dec 2026 09:57:18 -0800 (PST)
Received: from langston-ubuntu.galois.com ([2607:f0db:500:3::2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a35b3esm2236643b3a.55.2026.12.11.09.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:57:18 -0800 (PST)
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
Subject: [PATCH bpf-next v4] bpf: Preserve stack depth reserved for tail callers
Date: Fri, 11 Dec 2026 17:57:10 +0000
Message-ID: <20261211175712.19533-1-langston@galois.com>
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

This affects kernels built:

- with the interpreter, i.e. with CONFIG_BPF_JIT_ALWAYS_ON=n, when
  net.core.bpf_jit_enable=0,
- without a JIT (e.g. architectures that don't support one), and
- kernels using a JIT that doesn't support tail calls from subprogs,
  such as x86_32 and arm32.

x86_64 and arm64 always use a JIT.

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

Testing, on i386 under QEMU, with a reproducer whose target also calls a
helper between its stores and loads:

- With the interpreter, the kernel oopses in ___bpf_prog_run() without
  this patch, and the reproducer returns the expected result with it.
- With the x86_32 JIT, the reproducer returns a wrong result without
  this patch, and the expected result with it.

I didn't add a selftest, because the standard selftest configs all
enable CONFIG_BPF_JIT_ALWAYS_ON, so it would pass with or without this
patch. I can add one if it's wanted.

The bpf-ci review also points out a case where a tail caller falls back
to the interpreter after the JIT fails. That predates 011832b97b31, and
I'll address it separately.

v3 -> v4:
- Describe the impact on JITs without support for tail calls from
  subprogs, such as x86_32 and arm32, and test it on i386 (Sashiko,
  bpf-ci)
- Drop "interpreter" from the subject

v2 -> v3:
- Rebase onto bpf-next and send inline as [PATCH bpf-next] (Alexei)
- Describe the impact and how the bug was found in the changelog

v1 -> v2:
- Add commit message, Signed-off-by and Fixes tags (Sashiko)

v3: https://lore.kernel.org/bpf/20261211163317.4035150-1-langston@galois.com/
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

