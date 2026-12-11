Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000212;
	b=kJZ10zrQtOYl+vhFV5TMwaECJ+tHyveq4mVNYcw9WXXZ+vzCFwMmDlvwkYRlV3WsCrlD
	 CYyttcCtRRvJa8URd8+fqfGScPlK3utwX8wJB6B2SXgklre4e3G77f91Prp6cccT/pvtz
	 bDhlPYmjsYeDPCNglEFhlxX2R8rpoybzmF8HnFgbgNkzZusnE7JEk1KDNk11z6lX06Snk
	 MKsGvHnIln3PQKC1S0CAFH3C0VGGa9VrAmnx1eO8d+3uFORYXPNosH3TrXqGX58mxloWx
	 ukK5TaQJpTaOnhf8PbMIYUJ8gYzrhPJS3CF+TnoiDoJaik/ss8P07G6QjteLvg8rCmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000212;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=fVyZMPYrC57u9w2k4EpM2wC0vToEQMHwQ3BAQ3W1hjU=;
	b=NeKMqozLfdLZuNXwcjd7+uDXA2wPOq6S1gGQ991LmTPbRvkorPlUqvB7v/lmWkMjGmrX
	 AwNKhVr8T8H4aYVFv6BJcmUWuutjdi8fwimKWjjNPjqncD7VQo6rg+HzghztzZlXNK+wN
	 4qo8ZmWDNLvljBpeiT2Q3LyYV8RIIh8jxFTxaaKGMbuzvgjQoGr7YRG3H9jHD90WAeTzp
	 9LM+kBW2mvLR8IpJj08rR+yk1/BQpewVB8OjNsl8hpnI4wxYAIuNwzj0LpXbRphSJBUFe
	 C2jBw+24O4eyZ4cAJGthP44W4BIdplUXbFSvylMPme+k6VPzS7I5jCwrGyu5oXVNDmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aZmolc7j;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A31F606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A31F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aZmolc7j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797000211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fVyZMPYrC57u9w2k4EpM2wC0vToEQMHwQ3BAQ3W1hjU=;
	b=aZmolc7jS6tBmvDxHxyqPRbvW8WLFFBztL3JgfdxrWhSnmWDBYLWgxyh14gMNLXYPSH05W
	tVjTo6jfVwwSh67OI/2NOlRplsQAeSJo/IF/dJQ6V47mFOH166mzJ/U40JeyLYjHPjLL6y
	01PND7c3ClM++sGgktFXzlQp9UAd4aM=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-136-GlenBjPgNqWjlEa4fw1C9Q-1; Fri,
 11 Dec 2026 14:43:27 +0000
X-MC-Unique: GlenBjPgNqWjlEa4fw1C9Q-1
X-Mimecast-MFC-AGG-ID: GlenBjPgNqWjlEa4fw1C9Q_1797000204
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B2CBE180047B;
	Fri, 11 Dec 2026 14:43:23 +0000 (UTC)
Received: from vmalik-thinkpadx1carbongen11.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C687430000E7;
	Fri, 11 Dec 2026 14:43:16 +0000 (UTC)
From: Viktor Malik <vmalik@redhat.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Tomas Glozar <tglozar@redhat.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Viktor Malik <vmalik@redhat.com>
Subject: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before classic progs on nohz_full CPUs
Date: Fri, 11 Dec 2026 15:42:54 +0100
Message-ID: <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
In-Reply-To: <cover.1796999810.git.vmalik@redhat.com>
References: <cover.1796999810.git.vmalik@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

The BPF JIT-spraying mitigation introduced by commit 96cce16e26dd ("bpf:
Support for hardening against JIT spraying") and follow-ups flushes the
indirect branch predictors via bpf_arch_pred_flush() when cBPF JIT
memory is reused, to drop stale predictions trained by code that
previously occupied that memory. The flush is currently broadcast to
every online CPU, which is a problem for latency-sensitive workloads on
isolated (nohz_full) CPUs.

To address the issue, introduce an alternative mechanism on nohz_full
CPUs - flushing before each unprivileged cBPF program execution in
__bpf_prog_run(). This will allow to omit nohz_full CPUs from broadcast
flushes while keeping the mitigation in place, since unprivileged cBPF
programs reusing stale branch predictors are the real attack space. For
nohz_full workloads that run no unprivileged cBPF programs during their
critical section, this drops the flushes to 0.

This patch introduces the generic bpf_arch_pred_flush_local() hook, left
as a no-op until an architecture wires it up in a subsequent patch.

The change needs exporting the existing bpf_pred_flush_enabled static
key as well as the newly introduced __bpf_flush_pred_local since they
are both used from __bpf_prog_run, which gets inlined into modules code.

Signed-off-by: Viktor Malik <vmalik@redhat.com>
---
 include/linux/filter.h | 18 ++++++++++++++++++
 kernel/bpf/core.c      | 14 ++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index c70b9f540080..dbcdd077eb7e 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -959,6 +959,8 @@ typedef unsigned int (*bpf_dispatcher_fn)(const void *ctx,
 					  unsigned int (*bpf_func)(const void *,
 								   const struct bpf_insn *));
 
+static void bpf_flush_pred_local(const struct bpf_prog *prog);
+
 static __always_inline u32 __bpf_prog_run(const struct bpf_prog *prog,
 					  const void *ctx,
 					  bpf_dispatcher_fn dfunc)
@@ -966,6 +968,7 @@ static __always_inline u32 __bpf_prog_run(const struct bpf_prog *prog,
 	u32 ret;
 
 	cant_migrate();
+	bpf_flush_pred_local(prog);
 	if (static_branch_unlikely(&bpf_stats_enabled_key)) {
 		struct bpf_prog_stats *stats;
 		u64 duration, start = sched_clock();
@@ -1695,8 +1698,23 @@ typedef void (*bpf_jit_fill_hole_t)(void *area, unsigned int size);
  */
 void bpf_arch_pred_flush(void);
 DECLARE_STATIC_CALL(bpf_arch_pred_flush, bpf_arch_pred_flush);
+/*
+ * Flush the indirect branch predictors for the current CPU only. This is used
+ * on nohz_full CPUs before each classic program execution to avoid broadcast
+ * flushes by bpf_arch_pred_flush() that cause latencies on nohz_full workloads.
+ */
+void bpf_arch_pred_flush_local(void);
+DECLARE_STATIC_CALL(bpf_arch_pred_flush_local, bpf_arch_pred_flush_local);
 DECLARE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
 
+void __bpf_flush_pred_local(void);
+
+static __always_inline void bpf_flush_pred_local(const struct bpf_prog *prog)
+{
+	if (static_branch_unlikely(&bpf_pred_flush_enabled) && prog->unpriv_cbpf)
+		__bpf_flush_pred_local();
+}
+
 void bpf_jit_fill_hole_with_zero(void *area, unsigned int size);
 
 struct bpf_binary_header *
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 29a5dc200028..83cb10ab902a 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -21,6 +21,7 @@
 #include <linux/ctype.h>
 #include <linux/filter.h>
 #include <linux/sched/signal.h>
+#include <linux/sched/isolation.h>
 #include <linux/skbuff.h>
 #include <linux/static_call.h>
 #include <linux/vmalloc.h>
@@ -1196,6 +1197,7 @@ void bpf_jit_fill_hole_with_zero(void *area, unsigned int size)
 }
 
 DEFINE_STATIC_CALL_NULL(bpf_arch_pred_flush, bpf_arch_pred_flush);
+DEFINE_STATIC_CALL_NULL(bpf_arch_pred_flush_local, bpf_arch_pred_flush_local);
 
 /*
  * Enabled once bpf_arch_pred_flush points at a real flush routine. Lets the
@@ -1203,6 +1205,18 @@ DEFINE_STATIC_CALL_NULL(bpf_arch_pred_flush, bpf_arch_pred_flush);
  * static branch instead of repeatedly querying the static call target.
  */
 DEFINE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
+EXPORT_SYMBOL_GPL(bpf_pred_flush_enabled);
+
+/*
+ * Flush the local CPU's branch predictors before running an unprivileged
+ * classic program on an isolated (nohz_full) CPU.
+ */
+void __bpf_flush_pred_local(void)
+{
+	if (!housekeeping_cpu(raw_smp_processor_id(), HK_TYPE_KERNEL_NOISE))
+		static_call_cond(bpf_arch_pred_flush_local)();
+}
+EXPORT_SYMBOL_GPL(__bpf_flush_pred_local);
 
 #define BPF_PROG_SIZE_TO_NBITS(size)	(round_up(size, BPF_PROG_CHUNK_SIZE) / BPF_PROG_CHUNK_SIZE)
 
-- 
2.56.1

