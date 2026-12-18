Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620895;
	b=CcqloOAq6btiZloclj4ecp6YI+/saUcv6aKYk6Bgv8fqgRb1fktGKv+RfZg3+LQMTEKu
	 u8DmzMvNdxqO/Pe0lZG697mJqv5vz2FlowwM4y+VyygjUgPjLphxyLLVQhjZULKUE2DjF
	 aLykPLRnSg6SGC5etbU7OOsixGxciE4BLbA6GvyANhvmBDeOQgjfJGD/gD8JlD8XSSBH7
	 ZvDzeiHNGf/hAjP3ArqWDQHexhe/fEtjtJJYa+SpFG8VFmhW7omYPk91Vd2lSwWg0kB6b
	 c57etulQuHZ0x8RZNISCjDVHttbtTTLWqA6M4TL8NU6Nq44T/4bS5tB/sYPpdv02WQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620895;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RLNNMnHGnGUr74NEBfXPS98dE2t5fUoBY0QAszcdNY0=;
	b=GOVsLb5LAuVyen2ubTk2mRQA9ESW7XWdXwgj/miK4EtqefZiXu+G5bgOoHq+l5lTgpmy
	 lqbyoHWj8C8xqlxrzVwOQXiOs863mBLEN5ETSvbnCb7UZSB4WDibMXPRHSZGTSytnCM0C
	 G2OQsnCt/CyL2pQRHx/Oya4qopUg1sHpH2x8DcIlG7/JeqoGx4BrrIuU1hKPz/nhQQWZg
	 9vdXK57PnWXadPqiyq7OAUvp8IcSIswYYAQfHuIKT1okAPULWyFg/7mE4AJqbqV3HDdCk
	 WlxIbTKpGvedvb1gIAdgEqNjMc8zccRUK2ouJHUixdQH8W6cmpyOslw/pQCQ4FBy1ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="da9/kpmg";
	arc=none smtp.remote-ip=91.218.175.251
Received: from mta0.migadu.com (out-251.mta0.migadu.com [91.218.175.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA14606A685
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 19:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA14606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=da9/kpmg
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8GwO1NU9vgXFxlhwQl84epdY7JfT+THKGjRULSsNE/s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797620890; v=1; x=1798225690;
 b=da9/kpmgHlvy55YM5gsD6CAZk8Kun+pTBXJscdF72DCbTzctBBD/4rnLyqWt7QJqr/vE9yoI
 WHGDJ+Z6hctnR5XtwDhuiQuNkmNYIcbUM0BNLXTBGHbx4ITo0U6pIY1FHORiBosds4YtQaSnz1w
 sPhpcvLMcdCl9k8vbG19ty7M=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ae7f2ddd5c9a95bc;
	Fri, 18 Dec 2026 19:08:10 +0000
X-Mizu-Trace-ID: ae7f2ddd5c9a95bc
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	yonghong.song@linux.dev,
	song@kernel.org,
	jolsa@kernel.org,
	ihor.solodrai@linux.dev,
	emil@etsalapatis.com,
	yc1795@scarletmail.rutgers.edu,
	santosh.nagarakatte@cs.rutgers.edu,
	jemarch@gnu.org,
	david.faust@oss.qualcomm.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test tracepoint ctx reads at a negative insn offset
Date: Fri, 18 Dec 2026 11:07:37 -0800
Message-ID: <20261218190737.622110-3-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218190737.622110-1-vineet.gupta@linux.dev>
References: <20261218190737.622110-1-vineet.gupta@linux.dev>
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

Add two tests where the negative offset is in the load instruction and
not in the ctx pointer: the 8-byte read at -8 from the report, and a
4-byte read at -612. The second one is no_rewrite_tp_neg() with its
load narrowed to 4 bytes, as GCC with the patches for PR124419 does
(there as a sign-extending load). Without the previous patch both
programs load.

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 .../selftests/bpf/progs/verifier_ctx.c        | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_ctx.c b/tools/testing/selftests/bpf/progs/verifier_ctx.c
index 9d42ba824408..7fc6e29fd796 100644
--- a/tools/testing/selftests/bpf/progs/verifier_ctx.c
+++ b/tools/testing/selftests/bpf/progs/verifier_ctx.c
@@ -859,4 +859,33 @@ no_rewrite_ctx_access("fentry/bpf_modify_return_test", fentry, 8, u64);
 no_rewrite_ctx_access("cgroup/dev", cgroup_dev, 4, u32);
 no_rewrite_ctx_access("netfilter", netfilter, offsetof(struct bpf_nf_ctx, skb), u64);
 
+/*
+ * The offset is in the load insn, not in r1, so __check_ptr_off_reg()
+ * does not check it. Both offsets are multiples of the access size, so
+ * only tp_prog_is_valid_access() can reject the load.
+ */
+SEC("?tracepoint")
+__description("tracepoint: reject 8-byte ctx read at a negative insn offset")
+__failure __msg("invalid bpf_context access off=-8 size=8")
+__naked void tp_ctx_neg_insn_off_u64(void)
+{
+	asm volatile ("					\
+	r0 = *(u64 *)(r1 - 8);				\
+	r0 = 0;						\
+	exit;						\
+"	::: __clobber_all);
+}
+
+SEC("?tracepoint")
+__description("tracepoint: reject 4-byte ctx read at a negative insn offset")
+__failure __msg("invalid bpf_context access off=-612 size=4")
+__naked void tp_ctx_neg_insn_off_u32(void)
+{
+	asm volatile ("					\
+	r0 = *(u32 *)(r1 - 612);			\
+	r0 = 0;						\
+	exit;						\
+"	::: __clobber_all);
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.1-Meta

