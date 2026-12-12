Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034218;
	b=1TZsdMj7knd9MeeDPtWBmWtGqPXJEAM6o7aE7J45DzTB+a2+6PlWMtfsyHFWE4l3uDtK
	 EzH24wMdUvNGK1BwjieVLdFxXlFN4UYVWU2i0znn/w1C/77c/devXASPXpyjEJedzyRRR
	 MDQwzQfmBIC5nZWjzJPLM3/XgoWFl1GhBYOW3v7Htzv23lx59TFKHD/O7DwavEEq6UuiS
	 pIdO7paDkS5dloFohqpU99jgIQc8mlHkWZZ/zTKQRu0ueNIo2fTy/dvT59R0KUAvR4aNh
	 0Se0MWXbHVTimARYznq4c7oYYM3Yehs+CDvYKKW5eXcMwulW2cgjHHgGgzQKv2bSN4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=FHi5jxz52s07yex+uIXoZkmDkzvF5LS7XT/t7cPGwwk=;
	b=FUEtT1yNyWdA5MxDsbW2/uygtpMSHBq2yjZpolu2ZysS97CgN8AgU57aIRUm3z2yb8wm
	 NKxoXp01h3QaQ+ouEV2wxD4GJsBxL/SgeDg/pZ1YPZM0lgjoNEcXMMCmQuN4rRIQ6YCtJ
	 hckpWfOJCQN0QpXidwvQfBxys/HYSMYeJvKIWpLtX38gybQaHPr+eDmZAz0Tj1T8JM9Sq
	 p/flj6AyHF9g4ER8/fby+nEyZ0//SuDZWvmm2wbmAqfdBBmq67yo4U8jfQBA5AgYJZIXw
	 8Voe0h2OD1NCcwvajwKuRjZCVsZuKSNCS24psCO8Ju95ghPxb+xZxHR+PQgU6+oURAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUBJPsRZ;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9CE606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUBJPsRZ
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so888016fac.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034216; x=1797639016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FHi5jxz52s07yex+uIXoZkmDkzvF5LS7XT/t7cPGwwk=;
        b=TUBJPsRZPkUnMtQDPIyE1ZUu/+R5rVX3S6J4d1RiCoEEn4uk3n+x++o4DVZK4orORP
         vS9tV7+7p9BKf5nV6cNhSLwNm8H5XPUaLLQh45qKqEJviCqwOTS521LWD27UHXD7PRfv
         Ft5N+f6TpIeWFX+kGuV1rvtbujNNRvReKSwarz/e/NKqWqeURfayYa5CV+3ZBds3iiZj
         IDyY+2RsscuBfvOpkFAoX+wt5v0YGNzEUaR3lXV7Np1hT8x0m/0b3br3/+ForFMs4pEi
         YA2MwQWqD2cC9ZG4UTRDBoRWXoVtdErEPNJc8+DUy08mAKYFniZSbrCjdd9btXch35Ws
         TGhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034216; x=1797639016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FHi5jxz52s07yex+uIXoZkmDkzvF5LS7XT/t7cPGwwk=;
        b=rtEsb2r4Qh+yT5UK9p73DAT1Y5+07UkqJWuHcFwrpgQVOPlJZsaESO+ko2HvGszHWZ
         aHS/3efVKkz/IMhwwjOfP4jY9LgFE4KhjfnlIA1nO4CnuKP9qCLxmcdU1GrQbLnj6gGu
         zfICoUlT7psxBmZxelg1hIkO20oqCCr5NnflSfdzYakrO7qPAc2E8EVtY/StGPGng5WD
         lt4ScV0Wu4by3xuSceOwNTJUsmfl+qUlSoUbaUC5r0gYzFeNU3SqeNmIfYM8NFO5VDAE
         9a+G/QIhEmtW3HbSnwq9eo7Kwr+1grsEsdLeeOSj3AVceMbzJWFvwglhSMx9AWXfRXbj
         imkA==
X-Gm-Message-State: AB4q+uECAAigO28UN/thdezBaAZDycedVEq8YNfo39yhTEJB6/LrZrVK
	KAQR7wlNVOufE9EGTOnd8gvrHMnF2UhuTnOHfJMBDf6k2lCDeHAbYdtUHRnuXy44ols=
X-Gm-Gg: AZFdTZfvTvC8e6KzAyZIGdjlOsvTxe+PiCltzEEApN7vc9RsREnNgx2uKo3JTqXktIQ
	RaKsKlgWPCocCNrUqK6v6kacq4bE9e0fkPBUY7zvD8kwHt5MtfseBDniNV/VTq3c35hgzre5PVk
	+GHbzYHoRWtII4N0yEGyIjSaT8GRgyr8PNwT+xzJHBIw3/tOWPRAgNsKBRZrdh95dcH/3MaJVcn
	WJ4nER+l6TgxObda9DSSvi1AXQJf5SWwDsk5wfPpb7pdwEnDxWj4fpPNV4M1K622uPtoszwpwMl
	EQYZb9r1ys1taH5ZMWAl7Ca4bWA2xfrveKK7ezawBQRUZijyMs/36bdDdNtHRQDZYHolgzRakf6
	qHIMCATBPUtoAHVAO4/5RvPPoXHaKR18dC3keGiIfQ3UG4efOp+3iSgysBrlrhRoXF8YE6ZmNjG
	t6Uq6DelYyudms5LUsOdkcTyUSW/Slybgt/l7fD+gBNXD+YLbPyyhKxpxtq20cXBu6NnSXG9RFY
	dfsV8PaBUUySMOvogf9HScKIhmTE2JmjBpaYCPzrpapnelupL8hIBahQgvK8vi4JsjWGsJOS6rD
	dbkz1tRLJmk45peeHthCVtaqNRUD61rt0tlu3DJNIzVSr1Mdy/Fm3PiZaxhCLEV2gr8X33HqBWm
	aoixM/FIyoalTHub5VlRAEN3ewVGDb4cT8aUK
X-Received: by 2002:a05:6870:b528:b0:494:116a:b0f1 with SMTP id 586e51a60fabf-4fac1edb6d2mr3834816fac.21.1797034216469;
        Fri, 11 Dec 2026 16:10:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fadf53dbcbsm3316013fac.16.2026.12.11.16.10.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:10:16 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: BPF CI <bot+bpf-ci@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v3 10/12] selftests/bpf: Fix stack_arg may_goto test for JITs without unwinding
Date: Sat, 12 Dec 2026 01:09:44 +0100
Message-ID: <8b22fd7b8b1c35f5786b3a144e6d958d7ad5b4f3.1797033492.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797033492.git.memxor@gmail.com>
References: <cover.1797033492.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1955; h=from:subject:message-id; bh=q/IiLDUEFfIX//YMhxa98uVD6bVFUKZbgy7XCWzFlt4=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumT6xwK3tw0BStw2XpO1w+3968UFvMUaFv+7YzfE6ba0uM lHg7SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMJHt6Qz/3ZI/34jI1nqWcsBv5rdHDh K/SlcdnDRl8/oNj5QEaxddF2ZkuMK6+WfP5cNfrpartJW1HvHzu/79lc16CRMp6XQL9UlMbAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

stack_arg_may_goto_timeout_in_callee expects the callee to be cancelled
when its may_goto runs out of time, so that the tc program returns 2 and
the packet is dropped. The test is built for x86-64, arm64 and riscv64.

The riscv64 JIT supports the timed may_goto and stack arguments, but not
bpf_jit_supports_unwind(), so a subprog cannot be cancelled there.
Instead, the may_goto of the callee takes its jump, the callee loads its
arguments, and the program returns 876, which is what the test expected
before programs could be cancelled.

cond_break5 and the subprog subtests of may_goto_far rely on the same
behaviour and only run on x86-64 and arm64. Restrict this test in the
same way.

Fixes: 16a4ef70ff73 ("bpf: Cancel the program when the time of its own may_goto is up")
Reported-by: BPF CI <bot+bpf-ci@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 tools/testing/selftests/bpf/progs/verifier_stack_arg.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/progs/verifier_stack_arg.c b/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
index b6cf910dc1bc..66b608da53b1 100644
--- a/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
+++ b/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
@@ -984,10 +984,13 @@ static long spins_then_reads_8args(long a, long b, long c, long d, long e, long
 
 /*
  * The callee is unwound when the time is up: it does not get to the loads of its args, which
- * are behind the jump of may_goto, and tc drops the packet.
+ * are behind the jump of may_goto, and tc drops the packet. Only the JITs that can cancel a
+ * subprog do that.
  */
 SEC("tc")
 __description("stack_arg: the time of may_goto is up, the callee with args in the stack is unwound")
+__arch_x86_64
+__arch_arm64
 __success __retval(2)
 __naked void stack_arg_may_goto_timeout_in_callee(void)
 {
-- 
2.53.1-Meta

