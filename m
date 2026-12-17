Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477625;
	b=JFc6KKyLYP3xXKmEkjeP07d2KkGcpE8VpIXc3bzbj/AS6MnPGgIOoM70zcOz575h0KvK
	 09mEyT7eyCQV6EGBuAiI3I4/Vp0n3RcPJpKqHp81mp9CrQtoz58FfWW+UTqFSPes+oKxu
	 OA1rtIe/BHbH1JROv22I7gfYYzZQVBStYBxwj2APSRftfvT+HVQE88f+tAzfRiB3N+Pj8
	 aj67UBtsOIVXafbypgsxC8v3FQSoGJec75x3Yq6LWptdwZsjyqEAMyy66JOBVMi6yGVV9
	 56pl0AN+gYZJ7lCBthBoa1l9NI17qqmN131r50QOIQ6XP7b12QT2AWY91hZ73OPV5Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=L6xLLnZJBWSckGswSAP5K3MkIbnyHFHfwOqYxETGoJ8=;
	b=HGfHlaI90OmIucthU92rkrhvWr/Tp5ci8Dx2nvp5j5MA8zj92mGKFBJ2MQlZ+fi7yiDb
	 h47eLiRrbqwgX25YQs9PeWWkhIu7Gqh+bgdoW2r36UqGkrvqAvWCYFw/SX4ElSCYMDEcR
	 T3Y/+qnSIZ9q4rrvaRPCi0+o/M2BEJuUVEL1gzJzxN711cMuUGp77x8+GuDv+8uAbu7yZ
	 HlkS90O8XhPniLJ5utEeyviMOnHnZt8vufGAeK13nyj492UmwTW8v3pYPgY+2IVac0Cgm
	 dcM4Fzdvo/Bc/PwJjqoN7Fdd5u7ayXA26cvuvQIMllypTyoBqTTuetlc24bx0nCvu4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlU3Uy8X;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D79606A321
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 03:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D79606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlU3Uy8X
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7cc81984fceso74216137.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 19:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477624; x=1798082424; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L6xLLnZJBWSckGswSAP5K3MkIbnyHFHfwOqYxETGoJ8=;
        b=LlU3Uy8XB9QeblJSv0+nAVYlBWc3HuXGife++/YJqnOQmw+KS0qZx1N6SEZY/9+Vy2
         raXVPvbszS7z03FrDFV6qKmA2F6M15suLqz/OaFnG1JvfCMvk8bKS0DHOjP0uo63gzbf
         QBTmL5iLsDunnYG6DNGTQXo1LbClTZkfwGjPOO1u1L37ellC9DG+D889hc8p3E4p1Ozv
         RDmhqH+4Y2dk+4ExUMcjj6ousHfzcH4OOceME77JCoFCieYiBQ6w2Er69+LkeBOAh6vb
         uOsSenltkFZlBWWHRLkLY3NfxpvfGls/9gvzb5TItzHpPyLSL7jOZxcZI7bAs0+YLDa9
         ScvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477624; x=1798082424;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6xLLnZJBWSckGswSAP5K3MkIbnyHFHfwOqYxETGoJ8=;
        b=dTXehL6ieUvwa6uIDGfD5PEXoPhC7DQXyLZzw2Wg9mcrSoxpxSN68tO/fWF78QvDbK
         DOvmOCjuANMerH1S7fpZEeQaP6A/xzWyBXIUppNfy6u9+huX6Rk+mLDirfMvvDtKRdGt
         2E1ATpGkNKh4aCJ7zQkHcy8nisURFtcCtIjwBXegsMdcx2aphisuJRrUgeQi4pKXFv7y
         xNmC+Xdeuq1XFVwxPjUzo5qL2DG1FJgD/nr2jPj4QizB0MnP6UKWa8a+dBJn7lILx+VM
         bdkepkuVxkKIBxJLSmyGUOLEbNqhY4MzenIBdjVJSRNAekQzkwfXD/f9pbku3XxE5/xz
         aMlw==
X-Forwarded-Encrypted: i=1; AL+hErHBRx0VTXmNIWAL0M37kmFXF7zoKuvPF8zy5xQ0zxLCwcGPhne4AA1BD32t9cXO28a3G+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjBg4IJOIMSdx5hfgfeLyxyZYRzRyZi3Q4XHJb8h2sdAdmhlkj
	fvLeLo7Yinf6inQDjo/Wa7jX1zW86N6zpFU7pWc/lAZTvlntBtWIuK8p
X-Gm-Gg: AZFdTZdiyMG0SmonGY/PXC538Yakal1Va/apFQp1gC6SoOXzd20vukinWIkJOfGEDiB
	Dp277j/QklJKXx6ClWtGQUFSTgJ+SmKTc7cn/SZVWa62CFwpCjSYkgN+zcDrms1NAHE2RO9zy07
	fCasiZfljeZzMPyMj+Q0ZpNAMB8E4kPaYoln2eMZMpSb81y4qDMJK+EqMpM0zXNuTuE82Vyn3Nr
	LeJ54RBKjGchiIM/SsfEMsd+NQyUOrWio+cDcMMU9T19okOmdmpWcs4cptyYnMB+1zFXvvb1g/8
	Iab0fg3xKc9xb0Swx/k++MqI/zbUEuoWsIBumnelK5ZEJTWlJmKpS+KIdIyYcDfr2xWHuH1Fe49
	ybH5xL7N06NCPBb+eI2Fk7f93HJk6Sfy5bd3F8Nee3u+72esJzDUWtNMxttu52fXORR+c0AHwCV
	WxM2tLPHBxUoX2Lfk0LtydoRqskgthp/BppzAaA1xuVRHTJ6bZIhTgmwmhneRkL1IfX5kk37lQa
	I2LJBJmspM2z9p4jONYv8qttqJ6VRHEEXKeYJpD/WLPVuu/Ql38sChYfivWDOBYI25EpO8o/HFP
	S+NXF/FEyywZHtMQ+pnmn6M8B5tiVeCWNzIUl5/RkzgRNjI58zo7L7zanpxJAkth7/1Xfhw+lSP
	M6f+ABXn6hoqU68jtNTyQLjhpumxZS3peF2nhC9Hsfxg5uQOszyzde9TpTVzRO+TqYsnvOeq3EF
	7b
X-Received: by 2002:a05:6102:374b:b0:7da:d322:117b with SMTP id ada2fe7eead31-7dd6c2fc67cmr101793137.24.1797477623486;
        Wed, 16 Dec 2026 19:20:23 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a18a9fe419sm778015241.6.2026.12.16.19.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:20:21 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 19:20:18 -0800
Message-Id: <DNMOMYGOUFS9.3I0HV4F3EFTHJ@gmail.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>
Subject: Re: [RFC PATCH 0/6] cgroup/rstat: Scale concurrent cpu.stat reads
 with per-CPU locks
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chuyi Zhou" <zhouchuyi@bytedance.com>, <tj@kernel.org>,
 <hannes@cmpxchg.org>, <mkoutny@suse.com>
In-Reply-To: <cover.1797406441.git.zhouchuyi@bytedance.com>
References: <cover.1797406441.git.zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 11:15 PM Chuyi Zhou <zhouchuyi@bytedance.com> wrote:
> Each read of a non-root cpu.stat takes and drops rstat_base_lock for
> every possible CPU, including CPUs on which no task in the subtree
> has ever run. Only after taking the lock does the reader check for
> pending updates to the target subtree on that CPU.

That's worth fixing, but the series still takes a lock for every CPU.
In both of your tests a cgroup runs on 4 CPUs out of 240.
For the other 236 the reader does:

  __css_rstat_lock(css, cpu)
  css_rstat_updated_list(css, cpu)
    if (!rstatc->updated_next)
      return NULL;
  __css_rstat_unlock(css, cpu)

can we check updated_next before taking the lock ?

Locks that one read of cpu.stat takes:

                           today  series             my diff
  -----------------------  -----  -----------------  -------
  global rstat_base_lock   241    -                  5 + N
  per-CPU rstat_base_lock  -      240                -
  cpu_stat_mutex           -      1                  -
  rstat_bpf_lock           -      4 with a bpf prog  -

N counts the other CPUs that have a backlog or an active flusher.

Then no need for the three new locks and the static key.
It covers memory.stat and io.stat too.

>   2. Flushing siblings on different CPUs can update the same parent
>      counter. Drop the shared cgrp->bstat and keep the existing

This breaks the cgroup_bpf_read prog of 'below', the resource monitor.
In veristat 6 builds of it load today and fail with this series:

  failed to resolve CO-RE relocation <byte_off> [47]
  struct cgroup.bstat.cputime.sum_exec_runtime (0:28:0:2 @ offset 880)

Pls keep cgrp->bstat.

> With 16 readers splitting the files, throughput rose to 23.1 times
> that of the base kernel. With one reader it fell by 8.7%. A single

The first test in patch 3 is 27% slower with one reader:
1.003 ms -> 1.273 ms.

Pls run both tests with my diff, with and without cpusets.
It doesn't help a cgroup that runs on all CPUs.

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index cbfe893..505ec58 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -877,7 +877,7 @@ struct cgroup_subsys {
 	unsigned int depends_on;
 
 	spinlock_t rstat_ss_lock;
-	struct llist_head __percpu *lhead; /* lockless update list head */
+	struct rstat_backlog __percpu *rstat_backlog;
 };
 
 extern struct percpu_rw_semaphore cgroup_threadgroup_rwsem;
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index d72fe72..9dc11df 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -10,8 +10,13 @@
 
 #include <trace/events/cgroup.h>
 
+struct rstat_backlog {
+	struct llist_head lhead;	/* lockless update list head */
+	seqcount_t seq;			/* odd while this cpu is being flushed */
+};
+
 static DEFINE_SPINLOCK(rstat_base_lock);
-static DEFINE_PER_CPU(struct llist_head, rstat_backlog_list);
+static DEFINE_PER_CPU(struct rstat_backlog, rstat_backlog_list);
 
 static void cgroup_base_stat_flush(struct cgroup *cgrp, int cpu);
 
@@ -46,13 +51,18 @@ static spinlock_t *ss_rstat_lock(struct cgroup_subsys *ss)
 	return &rstat_base_lock;
 }
 
-static inline struct llist_head *ss_lhead_cpu(struct cgroup_subsys *ss, int cpu)
+static struct rstat_backlog *ss_backlog_cpu(struct cgroup_subsys *ss, int cpu)
 {
 	if (ss)
-		return per_cpu_ptr(ss->lhead, cpu);
+		return per_cpu_ptr(ss->rstat_backlog, cpu);
 	return per_cpu_ptr(&rstat_backlog_list, cpu);
 }
 
+static inline struct llist_head *ss_lhead_cpu(struct cgroup_subsys *ss, int cpu)
+{
+	return &ss_backlog_cpu(ss, cpu)->lhead;
+}
+
 /**
  * __css_rstat_updated - keep track of updated rstat_cpu
  * @css: target cgroup subsystem state
@@ -421,10 +431,24 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 
 	might_sleep();
 	for_each_possible_cpu(cpu) {
+		struct rstat_backlog *backlog = ss_backlog_cpu(css->ss, cpu);
 		struct cgroup_subsys_state *pos;
+		unsigned int seq;
+
+		/*
+		 * Skip the cpu when it has nothing to flush. A concurrent
+		 * flusher unlinks a css before it flushes it, so take the lock
+		 * to wait for that flusher.
+		 */
+		if (raw_seqcount_try_begin(&backlog->seq, seq) &&
+		    llist_empty(&backlog->lhead) &&
+		    !READ_ONCE(css_rstat_cpu(css, cpu)->updated_next) &&
+		    !read_seqcount_retry(&backlog->seq, seq))
+			continue;
 
 		/* Reacquire for each CPU to avoid disabling IRQs too long */
 		__css_rstat_lock(css, cpu);
+		raw_write_seqcount_begin(&backlog->seq);
 		pos = css_rstat_updated_list(css, cpu);
 		for (; pos; pos = pos->rstat_flush_next) {
 			if (is_self) {
@@ -434,6 +458,7 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 			} else
 				pos->ss->css_rstat_flush(pos, cpu);
 		}
+		raw_write_seqcount_end(&backlog->seq);
 		__css_rstat_unlock(css, cpu);
 		if (!cond_resched())
 			cpu_relax();
@@ -530,14 +555,16 @@ int __init ss_rstat_init(struct cgroup_subsys *ss)
 	int cpu;
 
 	if (ss) {
-		ss->lhead = alloc_percpu(struct llist_head);
-		if (!ss->lhead)
+		ss->rstat_backlog = alloc_percpu(struct rstat_backlog);
+		if (!ss->rstat_backlog)
 			return -ENOMEM;
 	}
 
 	spin_lock_init(ss_rstat_lock(ss));
-	for_each_possible_cpu(cpu)
+	for_each_possible_cpu(cpu) {
 		init_llist_head(ss_lhead_cpu(ss, cpu));
+		seqcount_init(&ss_backlog_cpu(ss, cpu)->seq);
+	}
 
 	return 0;
 }
