Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855238;
	b=BCL1X92f44urepQh6EEoo0hKYHNRRFj20NMYUoHTE8I4bINKuWjE5O0n6XE6OP21isUV
	 hiB78ZOEYURUTbCZVocErLz+4Ws0TIpOuVdDrlNzGY2v+gKQAD9RQNG0C87tELbv4eb6t
	 Z/zP7V79q4+ZJvdPnjUx5i+EIA0hjCC3CEH2rVG3h+xwD+5atc+GrFZblSlGN3GL0av2V
	 B7Z+iIFvWAWxHWnadkxSl1iKHycrIcdqTEuRmvfjmGmbNK098pggnQ9TgSfPCeMb41MMV
	 E3a1Od99CjmmM333Y5hM5OQey87Q7A+5BZAEpWE+OiMBeNI4ZXHDJ17xao0nIIAhOTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855238;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x4ZAoyHMlBIYog6WUn+/lPd//FU9nJApjFqb8/AmC74=;
	b=hMOKSJ8a8HZkBQ5NAo4CNo7QpqYWzHTo2anFm1d3ZhmNaVC5Sz9RYxqxSwuQIxbPZ5X5
	 gtjLAydAV3DdjLr2T/iF7CXvYji79Qo9M3Vl9i31FugAUpXRYNvSsDkffy9lYozgEVSAH
	 ySAuWTOid+lsFW+zmsZzFQ/ztt7+0WhLcNFmEdE1B/xOsWeYM5ph6QKcizhNPdJBV7q5V
	 an7Hff0KTz3CIm8p2gqp05HKiZby4bWNDbYupymFzDqwokhJQaamPVNc1Zyv2po8uFzNx
	 Wfn/PRayXVyv7iBrDQU/uUlS5yyBjDfiKXeQu73nvl0kkrbyrFS/oTPlx+kMjny/3Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hDFhbca8;
	arc=none smtp.remote-ip=91.218.175.243
Received: from mta0.migadu.com (out-243.mta0.migadu.com [91.218.175.243])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDD1606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hDFhbca8
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qMxXMWaQU+iRZlH8IZy47wCGYOEAVQlMHZBU4cFDIjI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796855235; v=1; x=1797460035;
 b=hDFhbca8ZcDAZJuFhEYRFJpRPeTdyHt9kidfZ8Htavi1MIfidZKUw8sk/Qc0ZaSVAwemQYBU
 i7wEQBJnvnOqm6XEYXj26m9vS6gWZrxrNqDInxj6/RBcc9Kii3ctT9Y11EY92XEFrOMJafMW7J1
 LJBEcRwcDYS9UODVt8WXQ0eU=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 40cf4d02d2ff76e3;
	Wed, 09 Dec 2026 22:27:15 +0000
X-Mizu-Trace-ID: 40cf4d02d2ff76e3
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	sched-ext@lists.linux.dev,
	"Jose E . Marchesi" <jose.marchesi@oracle.com>,
	David Faust <david.faust@oracle.com>
Subject: [PATCH bpf-next v2 2/3] sched_ext: Use GCC's __arena keyword for the BPF arena
Date: Wed,  9 Dec 2026 14:26:25 -0800
Message-ID: <20261209222629.36046-3-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209222629.36046-1-vineet.gupta@linux.dev>
References: <20261209222629.36046-1-vineet.gupta@linux.dev>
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

GCC spells the BPF arena address space as the keyword __arena, and
defines __BPF_FEATURE_ARENA in place of clang's
__BPF_FEATURE_ADDR_SPACE_CAST.

Introduce GCC support in sched_ext by defining __arena as the keyword
plus the "arena" type tag, unless it is already defined. libarena and
bpf_testmod.h use the same definition, so the headers can come in any
order. __arena_global is __arena too, because GCC places arena objects
in .addr_space.1 itself. The GCC branch comes first, because libarena
also defines __BPF_FEATURE_ADDR_SPACE_CAST for GCC.

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 .../sched_ext/include/scx/bpf_arena_common.bpf.h | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/tools/sched_ext/include/scx/bpf_arena_common.bpf.h b/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
index 2043d66940ea..cf238f281fa7 100644
--- a/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
+++ b/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
@@ -14,7 +14,21 @@
  */
 #endif
 
-#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && !defined(BPF_ARENA_FORCE_ASM)
+#if defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)
+/*
+ * GCC spells the arena address space as the keyword __arena, and places
+ * arena globals in .addr_space.1 itself. A macro is not expanded inside
+ * its own definition, so __arena stays the keyword. libarena and
+ * bpf_testmod.h define __arena the same way, so the headers can come in
+ * any order.
+ */
+#ifndef __arena
+#define __arena __arena __attribute__((btf_type_tag("arena")))
+#endif
+#define __arena_global __arena
+#define cast_kern(ptr) /* nop for bpf prog. emitted by GCC */
+#define cast_user(ptr) /* nop for bpf prog. emitted by GCC */
+#elif defined(__BPF_FEATURE_ADDR_SPACE_CAST) && !defined(BPF_ARENA_FORCE_ASM)
 #ifndef __arena
 #define __arena __attribute__((address_space(1)))
 #endif
-- 
2.53.1-Meta

