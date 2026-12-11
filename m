Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005056;
	b=pI7kC3IWfFvxbfwVUFkq5WpNywzfFEAZjAajCWs6KwsXfQeRzD/vaIMj45B+Zb4hvf7l
	 4JyHNXA6KLngbczwF47oqLb8Ta8zxGGtOC+JPnBVPXKgsqOkAZxWCWkNH5OdDMHkgf7lv
	 fSfaYUph9wBLaBuD7z9R8l5qf4dhDUzVRSg5S2l44hWuIgoZaAqUVFP3WLA1/s1SxGrS4
	 4x0MCJYVZS4HvzR9tuFw6zwootl3GL/7dqe5Xvbw54NnCEuNOSFWBjHXZRcHiT9W4eo/v
	 O/zXb5HFcK2/IkeAMplG0BhS0pGto8ea3apyFhFuc2r+SzXKQpSU3F2TmlF05PEgb0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=FHi5jxz52s07yex+uIXoZkmDkzvF5LS7XT/t7cPGwwk=;
	b=pEZBkFFBP/uQJl+TuJ7mZDyFb17+asj/hoYrg7x5wzKHgkzwltnlHsfOYqcBldpsjm/c
	 N/Y4lYDQZSHwMbBpZxiOVhzl38c33PrfyoPxqsgvhGdW7Cq7Dy2vq5tJ/gd1rtE7v+gmX
	 Be5g+KkHx3U7FoFqn90j/7nGmoGY1MNjGJ27bLeqh/H0Ex+KvzDuEDOOCy6lnpL1ioa0K
	 ShDZFnM1lvamDOK+h6Bi2HboJ4AVshArJ/VqX2cJeqd3+na5G9OTFYT/XPYg7tMvnEgOt
	 eFiCwXqaCOPltjX3Cd8sTnMV6WeM/jgY4alzFMMR/jIFbE3ZU8GV8QdhqPQNPsFB1oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uz+zr1cR;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35D8606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uz+zr1cR
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-53c4858eb76so466182b6e.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005055; x=1797609855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FHi5jxz52s07yex+uIXoZkmDkzvF5LS7XT/t7cPGwwk=;
        b=uz+zr1cRfQ0Mu0AwsqpVQhmmOeka6QB1wG7XvGM6HDaYymWKDzhrOl8OI6eVcHbLDg
         wzxiz8FapSzr+kld4CN5DeANSBKlEBawMd1HjS3t+3XIwEtTqU0/q2oVLDXeN+pGtdl9
         6FsCuripaxQWjXkTKhhU4Fx66Gw8U/aeceee6PHRwL5ETfRlI8i1xAx9uRpLteXTHDjh
         LsOIUY6bvn39/z2yTgEALGT73E8Bpors0v65ceklht7GJk8HzhPILo5NBp+r57LyWDUg
         14NWsZMeO3o51mrQkzBRf+I5Dwuv/Z0u0biGupbr4l2noRHsd72SV/ghNfTLFXGlGj94
         IH+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005055; x=1797609855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FHi5jxz52s07yex+uIXoZkmDkzvF5LS7XT/t7cPGwwk=;
        b=2yYVguwKPuQaXICwFTl4TMbmWbplt3mf3aBmWDr+5za0rCWiv934q2ZFZnk8z1Suep
         +YMFQI8TvVJK0iAzFRPwMqiBsQ2sNQLV1bl814PwkcThlfPFjh7IkhxArVj+/hU6oJJl
         9RlAB6hn/0s4N+hPMIYGNb7Oswr+2HUIqgPHBeUEbIuyfgXtJFWm6H5BQ1JIdxpVNi+T
         2Cw0DkEjcqNK6u9X4Pr4yptyq8/pY85pMAbQRWEOaRKnXITzfylOcDYKmp32aQ33cSzO
         NWEKuNja8/Q5wJPBH3rAb+VQvUl5C9uJovCk2/1Cn5ruabV9o2RsA4q9N+W6khj4R61N
         Ksvw==
X-Gm-Message-State: APuU4Z/kPKIoOXkdBxJBln199UxaT28KkLKWMYiOPzcthAv55in4G7sq
	Qz56vqRBIKMoQaNhY+1p3i7oxJbo50RJKveICq9nDCrH1nTM7dVueyha4tCUSBU6yNI=
X-Gm-Gg: AZFdTZemvG9tsr7iXgJsJ543jShTZFXKCfoS+/vDO/Cek8jyfqb1rSMsjZ4IRFam5jT
	4s25PUlIdUEgqA3wcUvrnO5eb2hYihVbT2uc80vWk+2rmougLDkw2jHgFg69vYBgRzKLLl0ad6A
	A7RNjOypEjTURmK6t/7I2DcJNK6bas5hgu5cmm5R+o9MO4sImdxLuhbYELd5vclial5bRRZA56Y
	1RabKY0+xOE5J/sDFUxx8rJ/hTGkdrJo+6JzqjjXSD2AC4nBON7iXl6FZ6oSx9JiOG2rQtnXQWv
	T9i40OscQyPG3aUvRB9s6HpmsKs3QiPwRaNTc3x7bpcW0Z/Kg8NGgu95Pi3B1gHtUnxB1kSMBpH
	008CAvkl3rfJ7YkWp+dkx3Ppk70YXBuRW0fsH3I869b/jFS+06JtaEKkyJRgE7ymJ5vZJM4OMEW
	YQ5tOlN/eL3TuFlWpMgpQgJCRQVT80QPE5NK0uQJLd6BJCZTQErOEG1rAUhKbiW1VQv8z4sak3f
	vDsJKCT1Qga48cjhrsJtP0didsmv9RFZ6WNLd0DuKI52e2LpdynXFSkIMvUugbOKGcymjaeKSbl
	nYdqFTWyBlAIv7qkzONFgnf2qhU1P68r+0xNM4U6zfLuCfvf/aSXq2zWYxbhBswa6jZxM0zYu+y
	fjTl0pqpRp9Dcyuk0NZc85qDjUkcB/nAegZnB+Og8sJ61s4/zmiJhV/mevA==
X-Received: by 2002:a05:6808:4fdf:b0:4d6:9335:d534 with SMTP id 5614622812f47-57fc62a0b52mr3592326b6e.65.1797005054658;
        Fri, 11 Dec 2026 08:04:14 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:54::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fadd20afd1sm2103133fac.6.2026.12.11.08.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:04:14 -0800 (PST)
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
Subject: [PATCH bpf-next v2 10/11] selftests/bpf: Fix stack_arg may_goto test for JITs without unwinding
Date: Fri, 11 Dec 2026 17:03:53 +0100
Message-ID: <0ba733cd6b577538a96aeb7a01e19743dbc321f7.1796973424.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796973424.git.memxor@gmail.com>
References: <cover.1796973424.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1955; h=from:subject:message-id; bh=q/IiLDUEFfIX//YMhxa98uVD6bVFUKZbgy7XCWzFlt4=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6caGS45IDNXLPo9sKXXKTipmORDwNDj3Yun7WS+4JK43j Pqp2lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCJu6Qz/lLrSj0dE71P6t0r3l/AqvU vb1a59WnNkxtzzraVNn6x2+DH8Yl76bXOFI/98EwvNH2eTHlU9PzFLbvoW19S3W0piJF3u8wIA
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

