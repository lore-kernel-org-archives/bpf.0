Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206405;
	b=NjzQOHuo7o+6rkxNgwlZeQR4dKCAQfrQTHYis/oNloTxAsYlSAAOc/kt5NmQq5T8yQwO
	 qzSHZKuJ7LZl5gvKs+8aWE3w1IhJN3syIWRIdKzbrG4KgwrNxsrVfK7WYw1+NSHolM0jl
	 29PcUV8gO3n3x1pJ3mWlCTS2ZLpQ+RAeLAjoibHXn7f2jLELvCeFTbclH94XZzIh1sSi9
	 4fNCdBRk5Fw2d24BkFuu4tmElsAk51Yc7ksX5bYSY15fXLOobaF3++98d3tEnn/7H7gL3
	 MJOOYwEt+wZ26UvcQ8Dxf1gVBMEDCrW+uwc6ZgnuZ5GqPJJBTuags0jp3u+wTqrxPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dNx67AAOObW3d5q9ZMH0pwBnVMTThkoR60oQWIgX42o=;
	b=yp2CSqftKBQUCvVfzaFfDClaznf6SvmSAkP38YapUJmTK4oFV5U7o4Gg/By9umtWv6e6
	 N1EBnmmcJw4VZJilqIJaN7XdDy894dFDpFVYGZqvY+JNi5ME0eYTC4OeBEeMRdx8/HCq2
	 iWdRW9NtwV0gXdeKuQzyQfBC8hmFdY1DIznILghY6HwLu9wjjADAylpjkeEhRsDvjDCH/
	 UsTQfK8bRCcjBN3N1uwo/8lHFffti8c8cy5JeDSaBBAOxYz0Vtvd7yqEB/6xf1vvdhiMi
	 SNKKUYDt9tawDums+U8UlOUjxfBF0CtildYHBiR4aJBUdBN7I9mnLJj9epqM2r4ji4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNHcKdRS;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF9F606A320
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF9F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNHcKdRS
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso4962665ad.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798206405; x=1798811205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dNx67AAOObW3d5q9ZMH0pwBnVMTThkoR60oQWIgX42o=;
        b=dNHcKdRS+Hwp4tyWfKWz92808mKodkzXTi5m3enDHzG6V8j57be8hVg/HyLn5if+o+
         g/ChGfiIpoEQI9TIPejsYTWGQfBlVshAcNH3mOy2P3o8i/hX2fqhdusltLzMQXT2tBtF
         ilG5zGAu/yht1GxD/1NYPcG7fqeZ3nwgnfWlsL3BR68GoAzxQo5bZ4vOX7I3NbLBeR3p
         JokSu4tqXmXuZ8DdF5NMdfBJ3kSNWo+a0zjv+NILKNg2toQX58XOI3WYeiM0jjSHtIlb
         xxMS0ENrA5Gidg55MQBqhi3JuLU2uI4BNQIWh4HdSE5AEwpILizbFd8XTJ2kjWwUfVs8
         M7bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798206405; x=1798811205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNx67AAOObW3d5q9ZMH0pwBnVMTThkoR60oQWIgX42o=;
        b=cu3IZr9qA0qKZ02prIh9dHDDkozYxUoiXr2xa2PPiN6qB4HktfgJ3iAdS+GMHl0JTp
         GxUhFfMbO/hee3312GRlsfQHsHiVV9n7skUvQgpeKAEfvGyl3Ht3oVeHrC/pYH+91ERN
         zOms8hoAYPWC8JwYENBZTXPc1DwPZ8ROGsVOZK0YATZZgi26pLyQuc1M4KIz+t3NtLmv
         CXc/IwM+tTRZP4nWiYyCDKHJwSiRGBYWj0ECWVqY5VRe550xBJx6sN+YRjyDJSaFrtQ1
         A6l/I+gaifJ7ZjFt7Hftmd3bFhP8FeNse7Tt1D2dLOGCXawAxnTD7BhCVaAExfCjsHQW
         deLw==
X-Forwarded-Encrypted: i=1; AL+hErEZwgm3UdjjjkSHpXf3wWPmiNSy9xCOe752H17ogAEEeJGvf/wWHzvk9rKSYTU9OzR1MBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7JAwH5VRLhNx4/eYjttbXI61SGDCgNaTVhOsSXQtuupFBXXYF
	NDpLD44v+R0dFskNzOHBywpNk3I9NCshqPahfBIdmBRUV7eaPip3JtyQ
X-Gm-Gg: AZFdTZeR0yME+A6GMPam5Qeb84jOcPw/2Q8urTnfgVN8+bxpITCkBoFNomwGzGc99PC
	xFfLR7lKfo+5JBnuENlV1HM1D/0QnbugVL0OL8VeXZ7pnuMMODkZTAIllZGlfx++Qc/Dxz70byT
	sKUQEIHIWVIC6HZfNj5fdCv2VDkVOl7mHpS3lYI4FiclvYWfWLmTbLHOzp3/7ns2AL4P5hyZUAl
	fWDChIkf0lHym2WglGoYgmav1f3r8X00+xoTt1ibKYiP0wD4HANsl3YsypUtEfEEi4gj7l/nq7G
	4dbcr9u5MF/813AxjzLgo852z7/a47Nh1xQyry1ESSSzSY5UIKZsOUEkXqEXGKZVcX2X8AGGX8n
	QJ86RneWFcJB6eKpFE5HK1F9Lys33US93ED6Sv4GHvto5Km9ojUC3TljBeoiOPfTKX32X0BtJXh
	F8iN53JlNjw0WpWF3N6UvsVKzIw1gSLR4/ehCJgKkjQIbaMs57wn3JYAs28xV+VChkwD2tYvea4
	rO/ef10cFb8xs+Dcmx4Yph64K1tB/EgaAH56SUcPXdCRg5ie1yDeY6NO82HrWwchYTHH6xl92Ix
	OHC25BSfOAVlcb0hYJauNM7GxwMgNQ6+sCexsuot8Fo2C5VHWQVMik//fx8VKmoAtsds/k38Cwk
	52J6wByadxxeW
X-Received: by 2002:a17:902:d54f:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f7722e886emr107300005ad.21.1798206404616;
        Fri, 25 Dec 2026 05:46:44 -0800 (PST)
Received: from MSI.localdomain ([14.245.68.170])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm131457045ad.37.2026.12.25.05.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:46:44 -0800 (PST)
From: Nhat-Trieu Huynh-Pham <vikingtc4@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH] sched_ext: Mark tasks cancelled when root enable fails
Date: Fri, 25 Dec 2026 20:45:39 +0700
Message-ID: <20261225134540.330298-1-vikingtc4@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When root enable aborts after some tasks have completed ops.init_task(),
those tasks remain in SCX_TASK_READY. __scx_disable_and_exit_task() then
calls ops.exit_task() with args.cancelled == false even though the
scheduler enable never committed and ops.enable() never ran for them.
The sub-scheduler abort path already reports cancelled == true through
scx_sub_init_cancel_task(), so the root path is inconsistent with the
documented meaning of cancelled and with the sub-scheduler behavior.

Fix by tracking whether enable has committed in scx_sched and setting
cancelled=true for READY tasks when it has not. The flag is published
before the enable state transitions to SCX_ENABLED (and cleared if the
transition fails) and before sub-scheduler bypass is lifted, avoiding a
window where READY tasks exiting concurrently could observe a committed
scheduler with the flag still clear. Tasks remaining READY on a normally
enabled scheduler, such as partial-mode or non-ext-class tasks, still get
cancelled=false on unload.

Steps to reproduce
==================

On virtme-ng with 4-vCPU, 4-GB VM:

(*) Start stress-ng to keep more than 16384 tasks alive

root@virtme-ng:# stress-ng --loadavg 1 --loadavg-max 17000 --timeout 120s &

/proc/loadavg reports ~17080 tasks.

(*) Run stock scx_qmap with default settings:

root@virtme-ng:# scx_qmap -i 1

Root enable aborts with:

EXIT: scx_bpf_error (scx_qmap.bpf.c:1035: task_ctx slab exhausted (max_tasks=16384)) on CPU 2
[   46.875469] sched_ext: BPF scheduler "qmap" disabled (scx_bpf_error)
[   46.875476] sched_ext: qmap: scx_qmap.bpf.c:1035: task_ctx slab exhausted (max_tasks=16384)

(*) Observe SCX_TASK_READY tasks passed to ops.exit_task() during the
    aborted enable (e.g. with a kprobe on the exit_task call): all 16384
    READY tasks are reported with args.cancelled == false.

root@virtme-ng:# grep 'scx_exit_call:' /sys/kernel/tracing/trace
 sched_ext_helpe-17240   [003] d.Z2.    46.842931: scx_exit_call: (__scx_disable_and_exit_task+0x180/0x230) flags=100663300 cancelled=0

With the fix, the same run reports args.cancelled == true for all 16384
READY tasks.

Fixes: 9753358a6a2b ("sched_ext: Fix SCX_TASK_INIT -> SCX_TASK_READY transitions in scx_ops_enable()")
Signed-off-by: Nhat-Trieu Huynh-Pham <vikingtc4@gmail.com>
---
 kernel/sched/ext/ext.c      | 5 +++++
 kernel/sched/ext/internal.h | 2 ++
 kernel/sched/ext/sub.c      | 2 ++
 3 files changed, 9 insertions(+)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 09e8b0bed..d40c80345 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4826,6 +4826,8 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
 		args.cancelled = true;
 		break;
 	case SCX_TASK_READY:
+		if (!READ_ONCE(sch->enable_committed))
+			args.cancelled = true;
 		break;
 	case SCX_TASK_ENABLED:
 		scx_disable_task(sch, p);
@@ -9111,7 +9113,10 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 
 	scx_bypass(sch, false);
 
+	WRITE_ONCE(sch->enable_committed, true);
+
 	if (!scx_tryset_enable_state(SCX_ENABLED, SCX_ENABLING)) {
+		WRITE_ONCE(sch->enable_committed, false);
 		WARN_ON_ONCE(atomic_read(&sch->exit_kind) == SCX_EXIT_NONE);
 		ret = -EBUSY;
 		goto err_disable;
diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index 82491eaf3..144e38ca5 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -1782,6 +1782,8 @@ struct scx_sched {
 	atomic_t		bypass_dsp_enable_depth;
 
 	bool			aborting;
+	/* enable has committed and won't be cancelled, see exit_task() */
+	bool			enable_committed;
 	bool			dump_disabled;	/* protected by scx_dump_lock */
 	u32			dsp_max_batch;
 	s32			level;
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 8850894ce..52302b6a5 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -2534,6 +2534,8 @@ void scx_sub_enable_workfn(struct kthread_work *work)
 	ecaps_enable(sch);
 	ecaps_report(sch);
 
+	WRITE_ONCE(sch->enable_committed, true);
+
 	scx_bypass(sch, false);
 
 	pr_info("sched_ext: BPF sub-scheduler \"%s\" enabled\n", sch->ops.name);
-- 
2.53.0

