Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545806;
	b=2+qspGBKoUhC/t7jZXowTxdrUSfVgQM1hJD4+eVvXMKs840Phx+JsCS/ADdt+hSBbvor
	 4/2ofVab+w1gKg6A8lpyXglZGAmTz1cx0WlfJ1ll3nOkTipc3VvULMJY0/n/ol/N7Ooof
	 6esOPDruhMVHvQDiLVhW8NXKWnVUJjCM5xRGPKfE9wVRyc+WkdUIgjtedCRFTwb9Kg/FE
	 prVCfmj3l81vA+E68khjuF2lU8kkrPDyJUpCLRjS2tfLcqi9H2ylbxbLjHo/t58mQEORf
	 g6uJz3HG/uQvc0l3P2Ykdc71FlA3mFVDG127JB4MJUq7bzjZB1lPrSDh1dDs9MS7WKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=6527OMf6y6mYlGxuYArRj52ihoYdudqZLRoBcX8RrHg=;
	b=C7oUT6j0V/GXzJr4E1HLh6oe2CYzGBYFqcv7nkNFWE8/6AkQ5fPFTlX2hU+Z1M5lBuTl
	 wDzbg/5ciVxAFb1t3oDa9cx6Zo0gAI7CjhRUc4ZUIxmPqqe5Gu7iWWgzP/7SAkPuFQKts
	 zTfWoHxoWBqyOZpsApTBssVZYJH8yXY8LLO2+dBIF8JsALwhi1szLhRzK1dphAyMMT2i7
	 ODnfsjgF2RG1SNrRHEzS8Ge1J/7lD982+8nLg9D6EqE3PdHI9uwpQXwbidQb81mXeNgeM
	 CV4ZC228C0gmArwjdnUrYMrgQoCUpDNGTbLCJhFCyq9UqzYZbVVH6VoVj7qTVsrpRZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iAxQRDUO;
	arc=none smtp.remote-ip=74.125.230.203
Received: from mail-qk2-f11.google.com (mail-qk2-f11.google.com [74.125.230.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9A3606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 22:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iAxQRDUO
Received: by mail-qk2-f11.google.com with SMTP id af79cd13be357-93f1c16a058so90937285a.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 14:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545805; x=1798150605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6527OMf6y6mYlGxuYArRj52ihoYdudqZLRoBcX8RrHg=;
        b=iAxQRDUOfD6/wwRBLUupQw7nBWp/MKNDB7nnZyA9ufRCP8Wj2JbM3ix3sut//rHqYX
         qohUITrlFXc0e+SIS/PGHADHnj2ydMrGZqZ0TXCMn8emdHxjlO5c/X1ai4PUaQkYx3cz
         UlXyXDENpXv/ZLxFYvI2JwClu7aRFFIlDeQZpsdHqTVvoWGgz4akKvLkpIDotzohK7qI
         Yg+98Odhso0fR9TyuCofHi05Blz4R4b2ydkfMzneozdWTQyVhaL2n+8uh4zh96kWU7+m
         T+7VZHfbeF+3uA3U1p/ASJC/jAz8a+4MFlgcvdteAGJebwkVWZjR2dDPFHMuZIsq8q5/
         xKVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545805; x=1798150605;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6527OMf6y6mYlGxuYArRj52ihoYdudqZLRoBcX8RrHg=;
        b=fZ0S6bwc317dOT66C3ZcFYzjlFsk0ExJrwlWPZz/fCnCpMVfWs/sNp1AFZLZeA9fl1
         vgYjhk7rkN1U6nIYfjCZl/Dqsek8X+v4LQ/aLkuw3pO/d67tBBv0vHfZKhM2/bFQ3ivt
         R+Q4saSsN0WETBLfUIXW5CIADGvNktyEg8hdc/139qA7+XJ98cXh38qFy53c+ClYpTwX
         576VR67RVpSCcOhiTJA0FMs1TOAxRCwAHdw8fU9Zmw8SZLQXMIlHotNGg2afIk0fyBjS
         qUOmyFF0jgBCHH6lmrOeArb+W6Ry6EZ+39d01MfHN8plfmPpWpaDk1bl41K+HZPExHNX
         qdqg==
X-Gm-Message-State: AB4q+uHRjuIaZp33/0EqYVipvt3raqCgTu68VTLn6xzR2SarH8qnetNH
	d8DscZjFKJKb4oyEGNRJekEZCEx3EA+k90OP1JY2zq+yLc9kihUmd9ZP3hPlLETNYrM=
X-Gm-Gg: AZFdTZfOr9Yg9bShPh5pJxtwflXmWphfdMnP+2/8eMrCUHFXFn5B1eSa/SCfl9E+eFJ
	A08/4BUnvfSerp3zJz4Tcg1XEqANtI/Rn4O40zibAuLVFoAXEElUirSqUgfdY1R+XiFLaqIoG8V
	XqG6vrJ1MixBCAKmIMMp8UhvM4jvDM60GaZj8BmD12xAuMbpKChJA96lQT+FCy/A8gabIuypFRm
	5UFxn+Vy/yGpUpaxK3d610l9CK/6TCSL0Cn8Le8sR16qmlKQUJRrdUOR/9FAAcrYYbts9B3aJzY
	WkI7ihwKbTBNtF4mzXtVY64ThxKbBGQzpax4dXVUhFUYC4p5rLoVydBcbB8hnCKoH9gmDqyWf2X
	QEMnupdRndjdUHOukDvEkXcylkOvLEE9HH91yqeHDmW6z/z7xiZAyPUt4FvFNx+cfFh/5bhfp1g
	a4kwOIHK5ggiZ+ocnA5vQh+KCsxvJ4QIF4CGifARuwhMcjin1Jf6CRVArQHrzK5ct9/oUChseH8
	gYwmqtMmWfj1XPvZCCZHm7HBhVLp0201a+D70b9gPSXOxFIXBEJAHgUabtVvwnTyT+ka2MgjjkA
	DMOHzZ5/7B3IMrIAiZprHhiU0m7nz2qa479OKumeGMgPe/EMFzIZRCcAPq6loiOzwZqPseVYv1X
	oQx7ieSoEkvJfMRfBkMNtD/g/jJAkpPVZj3gYXtAUAJKrr5vOEUOt6abUSn1IY13qXwX66pNyeI
	kEhOE=
X-Received: by 2002:a05:620a:561b:b0:94a:ce14:df79 with SMTP id af79cd13be357-94f0f328183mr520017085a.5.1797545805037;
        Thu, 17 Dec 2026 14:16:45 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm508471685a.4.2026.12.17.14.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:16:44 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1] bpf: Read the clock for run time stats in program order
Date: Thu, 17 Dec 2026 23:16:43 +0100
Message-ID: <3471abfd684c4f8ac8f67c7126f11375cd77b5be.1797545797.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6972; h=from:subject:message-id; bh=mKq4D652D4k9BwDAknOD9slYbWzAWKU4yzpaCkMFXgE=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsl3vX83T3fnE1MdB8eKGn1NcsNvvuAbfv6/oIPLoIGLcGb Bf50lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCL7DRn+F9XP/3d5/tHGVZs/PG5mu3 3PPjD/xV6Nz/xTPC0LX/GblTH895K47v79m8o/zspJobZztuUUlx0/Yt3QUHFgYjCLdt5uZgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

When run time stats are enabled, the kernel calls sched_clock() before and
after each run of a program and adds the difference to run_time_ns. On x86,
sched_clock() reads the TSC with RDTSC.

RDTSC is not a serializing instruction and does not depend on the result of
any earlier instruction, so an out-of-order CPU executes it without waiting
for the instructions before it to complete. The comment in rdtsc_ordered()
says so too: "an RDTSC instruction can be speculatively executed before
prior loads". When a load in the program misses the cache, the second RDTSC
can execute while the load is still waiting for memory. For example, with a
load that takes 100 ns:

    program order               executed at
    rdtsc                         0 ns
    mov 0x10(%rdi), %rax          1 ns, completes at 101 ns
    rdtsc                         2 ns

The stats record 2 ns for this run. The CPU still waits 100 ns for the load,
but that time comes after the second timestamp and is not charged to the
program. The same happens to every load that is still pending when the
second RDTSC executes, which can be any load within the CPU's reorder
buffer, a few hundred instructions back.

To measure the loss, a program follows a chain of 8 pointers through a
128 MB array. Each load needs the result of the previous one, and most of
them miss the cache. Timing 100000 runs from outside and subtracting the
same for an empty program gives about 1.2 us per run. The stats report 70 ns
per run when the program is a socket filter and runs through bpf_prog_run(),
and 51 ns when it is an fentry program and runs through a trampoline. This
is in a KVM guest on a Zen 5 host, with the native sched_clock() in the
guest.

sched_clock() has no variant that reads the clock in order, so add
bpf_stats_clock(), which executes barrier_nospec() before sched_clock(), and
use it for all clock reads of the stats. On x86 barrier_nospec() is LFENCE,
which rdtsc_ordered() also uses to order RDTSC on CPUs without RDTSCP.
LFENCE waits until all earlier instructions have completed, and no later
instruction starts executing before LFENCE has completed. The stats above
become 1242 ns and 1271 ns.

The read before the program needs the barrier as well. Otherwise that RDTSC
can execute while loads of the caller are still pending, the read after the
program waits for them, and the program is charged for the cache misses of
its caller. With the barrier only on the second read, an empty program that
runs right after 4 such misses is reported as 569 ns, and as 26 ns with the
barrier on both.

arm64 should not have the problem. Its sched_clock() reads the counter after
an ISB, or through the self-synchronized CNTVCTSS_EL0 or CNTPCTSS_EL0, and
barrier_nospec() is empty there, so nothing changes. x86 guests that use
kvmclock for sched_clock() were not affected either, since kvmclock reads
the TSC with rdtsc_ordered(). Other architectures were not looked at:
barrier_nospec() is empty on them, except on powerpc, where the clock reads
now get its barrier when the Spectre v1 mitigation is enabled.

The barrier only runs while the stats are enabled. With an empty program, it
adds about 30 ns to a send() that runs a socket filter and about 50 ns to a
helper call that runs an fentry program, because the CPU can no longer
overlap the program with the code around it.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/filter.h  | 19 ++++++++++++++++---
 kernel/bpf/trampoline.c |  6 +++---
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index 24400661e1e6..2a3af2e7e2ec 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -24,6 +24,7 @@
 #include <linux/static_call.h>
 #include <linux/u64_stats_sync.h>
 #include <linux/math64.h>
+#include <linux/nospec.h>
 
 #include <net/sch_generic.h>
 
@@ -918,6 +919,18 @@ struct sk_filter {
 
 DECLARE_STATIC_KEY_FALSE(bpf_stats_enabled_key);
 
+/*
+ * The CPU can execute the clock read of sched_clock() (RDTSC on x86) before the
+ * instructions in front of it have completed, so a read at the end of a program
+ * would not wait for its cache misses. The barrier makes it wait. It is empty on
+ * arm64, which synchronizes the read of its counter itself.
+ */
+static __always_inline u64 bpf_stats_clock(void)
+{
+	barrier_nospec();
+	return sched_clock();
+}
+
 void bpf_struct_ops_update_stats(const void *func, u64 start);
 u64 bpf_struct_ops_enter_sleepable(struct bpf_run_ctx *run_ctx);
 void bpf_struct_ops_exit_sleepable(const void *func, u64 start, struct bpf_run_ctx *run_ctx);
@@ -938,7 +951,7 @@ static __always_inline u64 bpf_struct_ops_enter(struct bpf_run_ctx *run_ctx)
 	RCU_LOCKDEP_WARN(!bpf_rcu_lock_held(), "BPF program is called without RCU protection");
 	cant_migrate();
 	bpf_set_run_ctx(run_ctx);
-	return static_branch_unlikely(&bpf_stats_enabled_key) ? sched_clock() : 0;
+	return static_branch_unlikely(&bpf_stats_enabled_key) ? bpf_stats_clock() : 0;
 }
 
 static __always_inline void bpf_struct_ops_exit(const void *func, u64 start,
@@ -968,12 +981,12 @@ static __always_inline u32 __bpf_prog_run(const struct bpf_prog *prog,
 	cant_migrate();
 	if (static_branch_unlikely(&bpf_stats_enabled_key)) {
 		struct bpf_prog_stats *stats;
-		u64 duration, start = sched_clock();
+		u64 duration, start = bpf_stats_clock();
 		unsigned long flags;
 
 		ret = dfunc(ctx, prog->insnsi, prog->bpf_func);
 
-		duration = sched_clock() - start;
+		duration = bpf_stats_clock() - start;
 		if (likely(prog->stats)) {
 			stats = this_cpu_ptr(prog->stats);
 			flags = u64_stats_update_begin_irqsave(&stats->syncp);
diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
index ad78686ba721..973cf1905e32 100644
--- a/kernel/bpf/trampoline.c
+++ b/kernel/bpf/trampoline.c
@@ -1316,7 +1316,7 @@ static __always_inline u64 notrace bpf_prog_start_time(void)
 	u64 start = NO_START_TIME;
 
 	if (static_branch_unlikely(&bpf_stats_enabled_key)) {
-		start = sched_clock();
+		start = bpf_stats_clock();
 		if (unlikely(!start))
 			start = NO_START_TIME;
 	}
@@ -1375,7 +1375,7 @@ static __always_inline void notrace update_prog_stats(struct bpf_prog *prog,
 						      u64 start)
 {
 	if (static_branch_unlikely(&bpf_stats_enabled_key))
-		__update_prog_stats(prog, start, sched_clock());
+		__update_prog_stats(prog, start, bpf_stats_clock());
 }
 
 static void notrace __bpf_prog_exit_recur(struct bpf_prog *prog, u64 start,
@@ -1481,7 +1481,7 @@ static void notrace __bpf_prog_exit(struct bpf_prog *prog, u64 start,
 
 void bpf_struct_ops_update_stats(const void *func, u64 start)
 {
-	u64 end = sched_clock();
+	u64 end = bpf_stats_clock();
 	struct bpf_prog *prog;
 
 	guard(rcu)();

base-commit: d4c2f1852c7e4fac2c291eb804715c485a54ac01
-- 
2.53.1-Meta

