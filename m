Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926628;
	b=ldyrG91Z1Hfv22dkOzI0smEkGYcUkalr6FJIYwz98447xiu2K/CsuvT2dz4n30+o+Zlx
	 DfYr78st3kWRi7sAiayr8PrVhWptzEt7ltm8VD5UGLLvYKujH36l7sh7dOUpkEwUpvVBi
	 4igkXBoJNjnlB0OrKhS3Z199BQbOnhcQqwYV80xMeLAYL2g3dw+6zVxAGja4f8nqDo5ND
	 64aTfg6aWJmn5BqqIX0KnvoEW1zFxpcMfoqVd2hfee1AYIWKOvQt/P5e78KP1A5WQOfaA
	 S5goT+SnGOjHT4SBa+PrPoBzgsaaC/T0RRMiIWJqTt2WshaNG77OFKpCOBYkzUXTEYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9/wUiL+9kNLVbQBf6+rZ3hB2lgjRDTNKViogEo4r+OQ=;
	b=5WQIfC1BB8hwdZMhK/yjIxuZD6xWFbrwI5Ib5ZKeRbAiz3QNrZecP8kTzpK5aPQU+7L2
	 wPeqOGMVViwzYbP/ZcHtZ7Z1VEqh824r1a1BPCjHSN9JNairNAPhphvu1H3ioau1OxPbg
	 3/yvGDiIHWmS6rfd7egwEkZqhdY1S84bxJhqF4Axiz7FTlezhrgorj8z/hw0gdBFnsVoz
	 3wISlvIsXFqN9GyVjScc1fz3AoUgo5t6WgNckuGWUbncBP/I35UvycrRNVMblzyeJtzrm
	 LjSIewSMC1OvtkAE9BOGX5gXqk+8+Vmke3fr68f8CVPC9O2irAnuDR72Ks78JFZ1OkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsBKyEl5;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11130606A68E
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 18:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11130606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsBKyEl5
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so58569a91.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926620; x=1797531420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/wUiL+9kNLVbQBf6+rZ3hB2lgjRDTNKViogEo4r+OQ=;
        b=NsBKyEl5QBStzoXZJe5ClqvkuFbJ4FDKH42sOc679oOtYD6HGaNUD6ROwlcJHHVlPq
         2BDR+ecyj4mgDAOOtGCIAOLmNMHXsLGiMG+VA6FrMSyeq2mmO9gzTwn5bdmojieeZ9wY
         39aBqv6Wpgyq1ZQc0EMhYI/u9J1UKoI9+L8ikxdqk8MizmizrkKO9u9bd1LuXlGqnOqE
         bi52OXJ9wt8f9K4zvpS5uxT5VNN9/0OMIPxo1RzgS8ePQpT2p1RKH7LeMgNtLuSbGWcB
         VQbtZh34E3tfyFTfo9Nqs/UST9tetJwPG1ZAFqpdHicAYtChwhS6zyiyfaJ3XBebC8oW
         rFGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926620; x=1797531420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/wUiL+9kNLVbQBf6+rZ3hB2lgjRDTNKViogEo4r+OQ=;
        b=WbwRhX3l37n3Ays600MmQtDtfXhzHKJLCiuJSfYkKE63cYYasddQW3nH84hlUz17gW
         8n8RboHq40miFv8aeET8KxV5FMcGI1lENMp2iUjP3PNTX3/P+8o1+nq2Og7hO8qUDT/Z
         wTg+rqOPrZfd//fpEQRBQCnr7CXuzDFg7eciaEUEqSh1DqnwoeUR/XinA1xSvF0n+JbK
         zS3hQYc0czPOlrvvVzm8W3t3zdEDyzbg0blIwOtBZDoTrrb9YBlLDDujb+Wyy/puhvU7
         9s4Z840PG1hgbI5o/oCtmmkkUyZQJBIhvML1xRduL8vFS/uuu9wEe55dALK6gzcS1kjR
         rWiQ==
X-Forwarded-Encrypted: i=1; AL+hErHy+cMZwBQiKrt0kYZhOolbjbAQl3F8hfY21jgZRiMTbqQO9aBIvTSJ+ZuLOyBmqDZKl30=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3Hz3/GCT3cRxCoEAZ4KciHfnwoFOZ41tJTTV+LcNWNcvAqcao
	gYsz03u/yM2Ti6xJiiSe9kQjGVOT2xAN5o6Y8FHOGKcitf98V2XXwvlX
X-Gm-Gg: AZFdTZehc4qI0kQ8XKjSjIGfpeb+F4leM2MgQViCuPhn9E9HkhoDMmETbT5PdRWVv36
	i8THYXvL+f0NedqURDypFSgBYn+WDPfdCxk8FlRPgyOXZM8TPd81HMOA+kFCO6Usj3Hd07yiU1n
	85ayY/SnuQjKL48W+KF/KycCPJg4ggwVexldtVzZkJEIHGzZnMDbnZgeaJJYHYySkgiNraVugPw
	C9PueyWoD/ouzD/ql3LG+oeLC9dvgREgacAhikbMuFMdlQNy4BkpL44WPKehkLkDJCKUfqb/ilZ
	WcFnI83rTbWRqioeo6FeJU/hnSzGgdFKzWrZW5HhnUJgiDdc5QpWoWRuAvkNx294m8IWZzagomc
	cvdGXPyLlpk68FuW1PpMF0NVbTrHj+atLFzoFyVDCVbwYzRFJdNJy0wh4lHhmFEoZWO8UG8YRuW
	oyK9wRlM7ltHRo1yYUxenBGAGQ2YPZXyzGFPo5RSWWAkbnf0WWXe/6M2ymuZrLKy5MVe9Ipqlg6
	eCOo/4b57Eq/JHK/7xDCwgjmj0RkbUBEqBm8n3EZDoiUlcNnqrLNr4/I2S28yyXWB7Rql38aQni
	wvByAK4O24PdVKfIeKLWQPJzKpcF00bVnT2HRJl8JxhyutQ5P8vVUJmKTc/QFO6YTu92Lo6pww3
	IcmXhlktpXAn10ZWxNBTmbVlxOlljDRolfZzsh2FCPeGNKuPUudiA4QkW3AUpv+fXtCbCOtKFzQ
	==
X-Received: by 2002:a17:90b:33cb:b0:3b7:d30f:9ca with SMTP id 98e67ed59e1d1-3b89d1bb8eamr2810878a91.20.1796926620380;
        Thu, 10 Dec 2026 10:17:00 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm4357915b3a.51.2026.12.10.10.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:16:59 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiwei Lin <s921975628@gmail.com>
Subject: [PATCH v2 3/3] tracing: Skip get_lock_parent_ip() for untraced preempt toggles
Date: Fri, 11 Dec 2026 02:16:25 +0800
Message-Id: <20261210181625.434538-4-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210181625.434538-1-s921975628@gmail.com>
References: <20261210181625.434538-1-s921975628@gmail.com>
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

The preempt toggle paths in kernel/sched/core.c and kernel/softirq.c call
get_lock_parent_ip() for trace_preempt_on/off() on every toggle, even when
nothing consumes it. It may walk the stack up to CALLER_ADDR2.

Skip it unless trace_preempt_on/off_active() reports a consumer, with the
same rules as for irq toggles. CONFIG_DEBUG_PREEMPT still computes the ip
for current->preempt_disable_ip.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 include/linux/ftrace.h          |  8 ++++++--
 kernel/sched/core.c             |  8 ++++++--
 kernel/softirq.c                | 11 ++++++++---
 kernel/trace/trace.h            |  4 ++++
 kernel/trace/trace_irqsoff.c    | 10 ++++++++++
 kernel/trace/trace_preemptirq.c | 15 +++++++++++++++
 6 files changed, 49 insertions(+), 7 deletions(-)

diff --git a/include/linux/ftrace.h b/include/linux/ftrace.h
index bdb6ee6bc3b9e..34f4568e64fca 100644
--- a/include/linux/ftrace.h
+++ b/include/linux/ftrace.h
@@ -1187,9 +1187,13 @@ static __always_inline unsigned long get_lock_parent_ip(void)
 }
 
 #ifdef CONFIG_TRACE_PREEMPT_TOGGLE
-  extern void trace_preempt_on(unsigned long a0, unsigned long a1);
-  extern void trace_preempt_off(unsigned long a0, unsigned long a1);
+extern bool trace_preempt_on_active(void);
+extern bool trace_preempt_off_active(void);
+extern void trace_preempt_on(unsigned long a0, unsigned long a1);
+extern void trace_preempt_off(unsigned long a0, unsigned long a1);
 #else
+# define trace_preempt_on_active() false
+# define trace_preempt_off_active() false
 /*
  * Use defines instead of static inlines because some arches will make code out
  * of the CALLER_ADDR, when we really want these to be a real nop.
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 8f5e15af3c4e1..98374908705a9 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6063,7 +6063,11 @@ static inline void sched_tick_stop(int cpu) { }
 static inline void preempt_latency_start(int val)
 {
 	if (preempt_count() == val) {
-		unsigned long ip = get_lock_parent_ip();
+		unsigned long ip;
+
+		if (!IS_ENABLED(CONFIG_DEBUG_PREEMPT) && !trace_preempt_off_active())
+			return;
+		ip = get_lock_parent_ip();
 #ifdef CONFIG_DEBUG_PREEMPT
 		current->preempt_disable_ip = ip;
 #endif
@@ -6104,7 +6108,7 @@ NOKPROBE_SYMBOL(preempt_count_add);
  */
 static inline void preempt_latency_stop(int val)
 {
-	if (preempt_count() == val)
+	if (preempt_count() == val && trace_preempt_on_active())
 		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
 }
 
diff --git a/kernel/softirq.c b/kernel/softirq.c
index 7fc2200392cdf..f4f61505c70aa 100644
--- a/kernel/softirq.c
+++ b/kernel/softirq.c
@@ -414,10 +414,15 @@ void __local_bh_disable_ip(unsigned long ip, unsigned int cnt)
 	raw_local_irq_restore(flags);
 
 	if (preempt_count() == cnt) {
+		unsigned long parent_ip;
+
+		if (!IS_ENABLED(CONFIG_DEBUG_PREEMPT) && !trace_preempt_off_active())
+			return;
+		parent_ip = get_lock_parent_ip();
 #ifdef CONFIG_DEBUG_PREEMPT
-		current->preempt_disable_ip = get_lock_parent_ip();
+		current->preempt_disable_ip = parent_ip;
 #endif
-		trace_preempt_off(CALLER_ADDR0, get_lock_parent_ip());
+		trace_preempt_off(CALLER_ADDR0, parent_ip);
 	}
 }
 EXPORT_SYMBOL(__local_bh_disable_ip);
@@ -427,7 +432,7 @@ static void __local_bh_enable(unsigned int cnt)
 {
 	lockdep_assert_irqs_disabled();
 
-	if (preempt_count() == cnt)
+	if (preempt_count() == cnt && trace_preempt_on_active())
 		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
 
 	if (softirq_count() == (cnt & SOFTIRQ_MASK))
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 77c8ab0508933..ded1ac37db6b6 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -2364,9 +2364,13 @@ static inline int register_snapshot_cmd(void) { return 0; }
 #endif /* CONFIG_TRACER_SNAPSHOT */
 
 #ifdef CONFIG_PREEMPT_TRACER
+bool tracer_preempt_on_active(void);
+bool tracer_preempt_off_active(void);
 void tracer_preempt_on(unsigned long a0, unsigned long a1);
 void tracer_preempt_off(unsigned long a0, unsigned long a1);
 #else
+static inline bool tracer_preempt_on_active(void) { return false; }
+static inline bool tracer_preempt_off_active(void) { return false; }
 static inline void tracer_preempt_on(unsigned long a0, unsigned long a1) { }
 static inline void tracer_preempt_off(unsigned long a0, unsigned long a1) { }
 #endif
diff --git a/kernel/trace/trace_irqsoff.c b/kernel/trace/trace_irqsoff.c
index 4b81ababfec62..1bc26b3d744c8 100644
--- a/kernel/trace/trace_irqsoff.c
+++ b/kernel/trace/trace_irqsoff.c
@@ -705,6 +705,16 @@ void tracer_preempt_off(unsigned long a0, unsigned long a1)
 		start_critical_timing(a0, a1);
 }
 
+bool tracer_preempt_on_active(void)
+{
+	return this_cpu_read(tracing_cpu);
+}
+
+bool tracer_preempt_off_active(void)
+{
+	return READ_ONCE(tracer_enabled) & TRACER_PREEMPT_OFF;
+}
+
 static int preemptoff_tracer_init(struct trace_array *tr)
 {
 	trace_type = TRACER_PREEMPT_OFF;
diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preemptirq.c
index 8bd51fd4ae511..009ff0622bf98 100644
--- a/kernel/trace/trace_preemptirq.c
+++ b/kernel/trace/trace_preemptirq.c
@@ -136,6 +136,21 @@ NOKPROBE_SYMBOL(trace_hardirqs_off);
 
 #ifdef CONFIG_TRACE_PREEMPT_TOGGLE
 
+/*
+ * Whether trace_preempt_on/off() has a consumer, so callers can skip computing
+ * its arguments (get_lock_parent_ip() may walk the stack). The "on" side also
+ * covers a preemptoff section this CPU started, which must still be closed.
+ */
+bool trace_preempt_on_active(void)
+{
+	return tp_enabled(preempt_enable) || tracer_preempt_on_active();
+}
+
+bool trace_preempt_off_active(void)
+{
+	return tp_enabled(preempt_disable) || tracer_preempt_off_active();
+}
+
 void trace_preempt_on(unsigned long a0, unsigned long a1)
 {
 	trace(preempt_enable, TP_ARGS(a0, a1));
-- 
2.34.1

