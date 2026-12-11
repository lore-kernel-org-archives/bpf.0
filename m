Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968266;
	b=QyeV6lDyr7xNWpUasDl/bCn45l+ciJJ7AZ8tjCwJyUvHf2+a63WCZEx30XSRWobB6kMe
	 a2xW/aE8DOl6WWurWebsuNUZz6VKIeT+YuGSRZwWlHDMiErM+jIY5tKq9KgDPO9mVQ4/u
	 LhaEfasQ3//KtFGD+b4s+HcIqrNZAVoLAf090gAU6SSNA5v7XUjhYDKXiLYQS1YoJeWGp
	 h0hrF+C86V8BbPcMxKvSvmvIuk/vTWY1TR6EK9KuDT3O8kfp+axarI3zzIYLtGRPOgVht
	 pfCZJb7PzAB56Bf0KMSXJjl+obFdUG//S2Q3uJ1OJfVLq14ncix86697dreSGkFc5bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=0yOKQpht5aKm7wSmCRiU+STVFsF4IYVyajQQ6KZiUG0=;
	b=DOvOVPekd/+CRa3Slu9mnE6tjwHjlAoWSlMqqY3do7T2MuRtBVPI0XTN0CvZBCrwFUaP
	 mTOE0Q3Zdpz+bmesg9/wGzEfP1wA16GbbaVeN0wYKPKloYAZcBSjdACU2jJ7imzz7tY9g
	 EP+Ki0d0uJ7tnlyV4REBN7k+oJ2cM8FLdIyWAibBZltkp+ydTooW5t7cYFQj6gogeka9l
	 iwNW4hvzJ9tShXdzmGJy4eFJ0ZpisL7ztx8W27F5of95I4EkGZGngRDJazLCYB4HufHYy
	 OVJbQUBJBdOMjpJfASmM2x26JMdbIOJChdwujOcRxskZr+eRs4Ul5mOvPqTuqP/tQLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocIMwg+y;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9A8606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocIMwg+y
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-716d85c01f6so240541eaf.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:51:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968265; x=1797573065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0yOKQpht5aKm7wSmCRiU+STVFsF4IYVyajQQ6KZiUG0=;
        b=ocIMwg+ykrZVH6oQOFrjJ0ajxB/ZS/+NWHqSJ7TE5lyij/z6vQ7GZb+Xdm7j53niMb
         ocb3danoaWSIFVPJxdn+gWezAvSRaZolY9bep0QJtfUHP0WBoMhfTBygYRRxknC3WoR8
         bmgJdjMYNN/niMoutRIvEQmno5e7TpPy3DSRn2gY+80Gkh/E6ahIAh7/f2YdtajIB0o7
         dlVwdlCR1HMTP+2W51w+ai2GDCUs8AJwr18zXIKaRypsSnHSjPv0uFGGrLVs2WUXk+P2
         6bxKwfHUapZBCA3WQRJ2s6qiOgAhrmj5HGMdkM7b2GyiABLyov2BqqYLP3KK9CvrW0Tn
         QtAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968265; x=1797573065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0yOKQpht5aKm7wSmCRiU+STVFsF4IYVyajQQ6KZiUG0=;
        b=NTdMKYNUFUk14TlPOttAOvHanJDl3d5q99LWuoudLrhksJjLEQwAJJb2/Rm72ihcAA
         ZRMmLm3lhI2Q8FhjhiBR6rSGplts+AZ2eGZmJEk4NEljJRSwf70Pcw+nisEPYMpGWim6
         R77WfmuRfOcNefAQL1RlQ+pZ8L1P+ciHsvGNw/k4PIKuuqTsZZcs/hWt//j1kpGIjy0K
         A+M9waCrz47VYG1GTmBT5P+DyNGMAxS6SXWQUxs14Feo5bAVzDfJuY/Ld/KQcSexyc9x
         ed87xzwvAcbA88FogrLCMCg3wTvA1J8gFbZxbmgG9nW06M+EN/VrQRYMXPvO0jc8jqmg
         GoSg==
X-Gm-Message-State: APuU4Z9Z9FGnJ4HcD3pBF7E8GqHa26yi7hq0nTrLi5GZttrBRw8iqpjI
	Wc8s3WErJLghvma87u5qoEx/wNQYXoTG+3OvUl52TlxcFjd9iauWLptcY2Yv4d+Llno=
X-Gm-Gg: AZFdTZdo/43WzMerFgRKrot4EwMASefJXujZdec3I2b9WH4T8ZGNzHarOjIKmSrzIU+
	AdKuYKO09vZlKP34XoMv8rP1kEyR5Q7ElPPpU4kizSfAWCjdxjCK/4xuOiWeuEZb1qqTtXe5iCe
	gXbn2AfrFZ3kimW+uZgulroGl44KKxbynIEf54JKFEOVH6fQSB9sdrsgdLTtsqyXKy34E1Qb+B4
	u2ae3ybqlaz+HCuVMk26mzszf0c3GODZ4QMwqQzwF0QnzQmvUSVggerLJlL0O/npk9MOHw7Lhnq
	hpc3OpN82jhxCGdvY2h2SzE6fwIX7FYU37agkLb/DQzV0vsFy5XnmTRqDz6B03GN8mylWbN+cr0
	HrMXxJQHHjfJOXa13kTS+7Kyt1bK2/XLVHl8lRX3B8tkaPwDkhksfS0AEIE5hX9pskSQpG3kVri
	5XWBzfyrV0FBtt29lhaUoLtblrD0Gn3hQg6tc/2nUodQq8uVSZKFfBYwgERXdXh1oL/Qd9avcw6
	c3QzrQHMs1gu8cF7+Ya45WyMwl43Io5DImUxJq6J7tNSyWwOk2Ru5ofhq2PODCsZ5+dfdmPIvxO
	ZZe84SQCSiVNkxEUkjWrzQV57MgRxEiYzRWfr2BXVDrirp+/8fGHiEPrC9DjuU0kUi0isZV3Gnw
	ZEcI/nwtPGoUajYPL/5X3dAsNbtP7BNNng+mL
X-Received: by 2002:a4a:e71a:0:b0:6f8:2346:cd8e with SMTP id 006d021491bc7-71c4cfbf0a1mr815002eaf.80.1796968265043;
        Thu, 10 Dec 2026 21:51:05 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:72::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d5778fsm635809a34.16.2026.12.10.21.51.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:51:03 -0800 (PST)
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
Subject: [PATCH bpf-next v1 11/12] selftests/bpf: Fix stack_arg may_goto test for JITs without unwinding
Date: Fri, 11 Dec 2026 06:50:26 +0100
Message-ID: <7767be28ee4f33297c6103dc090f400af3e7ba96.1796968068.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796968068.git.memxor@gmail.com>
References: <cover.1796968068.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1962; h=from:subject:message-id; bh=NeVlRZf9B96S2DXmjVxbVceFDb7b8RNwqO5d+56ygu4=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r+2sy6P7uTv827y7TVfPXT3lu9DdNxL7HO72ziozVXZM m5TVUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIlUOTMyTPh5SfXpniubuLes0iud6/ tReoEBo7Sh5BmOYyFvGbzepjH895mx+sQFzpn/Nq/umzqJh1n/77ntaUcKGTr2vlwQnlenzQkA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

stack_arg_may_goto_timeout_in_callee expects that the callee is cancelled
when the time of its may_goto is up, so that tc drops the packet and the
program returns 2. The test is built for x86-64, arm64 and riscv64.

The riscv64 JIT has the timed may_goto and arguments in the stack, but no
bpf_jit_supports_unwind(), so no subprog can be cancelled there. The
callee is marked as one that cannot be cancelled, its may_goto jumps where
the program says, the callee loads its arguments and the program returns
876, the value that the test expected before.

cond_break5 and the subprog subtests of may_goto_far depend on the same
thing and run on x86-64 and arm64 only. Tag this test like cond_break5.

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

