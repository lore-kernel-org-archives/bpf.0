Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451292;
	b=IGhQX7MRqMNxxJ2a3UqPNOjhscnjk8fUlfKcO96SWxn3AtnEpYmUdMtLE+MWGpmhxusb
	 rlaHCqlbbN3kVYiyalLPWSWCZXMo2V7AaZ8H5yLu/FdGAVHmcph8HDRr6Ct+MFXmFecw3
	 eGj/wRu2PQummfLRAg0fV3fLumHCKyfFDpvfx3zao0Rem6YGNUz+Kg+/K2H+GmZ+Rq1od
	 5StPOnO6R55z1FEXYsPxn38XuzwULkpeasHJIAJKpyTxDQL7ObhkjXnQxDMuMyQ6VKSxE
	 bn++DYyc+NXkMT+5ir1PJ1GrUcT+o5ZiiRsMxLpIdx13q5FrMoyP/YSKKlMeL8sBsKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mnzrWu3YbgyI73dTqQTnAoEqGe8ARWN2/pVgCyvE2RE=;
	b=XtZNnIAZCqZy+STFGn2/my+S3eNBohacCbI2qeGeGQFRYjJz3i+5pIbexDXwvUU4/HsK
	 0UHytAO9fqEGGz0oYpCv0Q4LLFKJJhVS7LkWmqp1nv01nRNAJMTctk1YOuV2IX28u15FN
	 lb2Qxz+ynYP4Zruo5yq4Vybb2FC01FYSzrw+fNI8IeNS0uKqI1B63ucdhczBa/f0yghHR
	 zhjgQZKgon2G+M1id7R3tX8gUmslfVZ+GVdUxWKSpQDpQfZrOpAjFJ845Vdg3oO7dMU8f
	 gharZ9UMTcTY9Ns4Inx3B5LIC4d7Dy4B8QPvp8A0raLA2lIBwbAmNWvaEosBcSnzBcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAXOLk+Q;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B36606A332
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 20:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B36606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAXOLk+Q
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a43c0b706so3782031eec.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451291; x=1798056091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnzrWu3YbgyI73dTqQTnAoEqGe8ARWN2/pVgCyvE2RE=;
        b=mAXOLk+QA1uW/Q0NOmEjMHpSy9Tc5PybPZB9fDA8rmZlt6mq5Oa/TRN/cEFXlOVQWY
         IvVB7SQjwLo35/R5HhhrAa+tBsR0moQDA9ST29ILd+sIRCeg0pHpVGd7gyM+Xm13R2Xp
         7ZyMbPNYeq8Awy5MWUJXeJ7JT6Vg5336uznlEsJEfQZxDWl+ajwzLJxYd9pSmzzlGCiO
         Ynire0TW1cv0m1lJMlbXigopG+HOIYzOMqG3hvA/8bTaWPYNHNsVkdJ6lRK94WX/RTIl
         VWyvj4ke3Y6ChkCECe96XT6gMotLwhDjv2C6F/sBtjrogIWZKVLW8hyJCSTkzbQeB/6F
         j1Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451291; x=1798056091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnzrWu3YbgyI73dTqQTnAoEqGe8ARWN2/pVgCyvE2RE=;
        b=RjXvIAB7MwG00Gz06JWkb9V0MjEgvp+DG7anbqJcuTZOz8rTYohtFZl/d66GW/PH0S
         qF+k6CE/uhsX1E+oaE9BphPubKSfKMrVWgyuezGggt5reSHbHl9PKs2hqq9UonvnP9yC
         wTc39WhWEPPTGkegE7S6x2V3MWJQwAjjcV1PcBqgpRsclo2K3Qov0iDBlIzDt2o0bk6x
         4hcJg1AsgjbPshbREd5Syz2ser4SlTI/3D44w68fVFvFCn+qChkuYovliIY51Hyis2Pv
         WEJAQfLKQ81cWf/OJzQR+ybwkAYNmZ1L91w3beSW8gbU+lJNXBGKw+wDrpMr7U/BoDsE
         WMzQ==
X-Forwarded-Encrypted: i=1; AL+hErHoGIWF6gCTXjcq9ex2KzJBHcRusrnuCY1QN4foCQv1o7zkgCrARKcXeOb7p1O0AB8E2Gg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoPWtwDSLurGCKStllpJTZ6h3EJXQ1km5Nw6eVNm4sVMKa0Q+D
	yKucS5lt64MiIzo/IPEv9l1rFCkKvl2s6Eozx/qyr8SpqOVRZrtRJPOt
X-Gm-Gg: AZFdTZcgZ/EH9RKw+Y9KhTe0yHmXantQb+tQaIUwT6svBfl+I+elK+gtcLvUQogjv3O
	/ENz3lsGXiebrI2MM7mnUYKr3t7FJqutk/26gPgfHU9hfIQiwNkNm06fisi8cNCv1E4U0PnPruE
	uWybF8EdwRdVKivNqERf1cwjKnmdjXW3XvZUf2RRihbHzfANVwSVpL9o7nej+AFKYd5koofK7qI
	V2xfx3FfJvq5y28PNsxJwxJpgEatHxQrdm38gSIzML/ezmMuq5t0N82QLXVslwWay7LiRAOS8St
	8BPzq4l7YEJZTkTRFiMPrHsQtDW3iY+SFRlSxY6F5H7bNSsj3Q1Lh1csu7GUa2fgen8h6dhENI8
	n23Jh6vuTxpqtKlRg1IDQtF4lYC3E66BdpLVQw+wTLzMBPqxs2kJhiuIH+MiO0LJSrNhZ1O7hUU
	h6Tv89t1D6zSC02eYoNMDHy+FAXbkzEJXV+fm+VLJ8eWvurndOFdzeYMn5/pzieSwrmlpa8etGy
	fVfXx47i+RLF8H2eDOHWVB2Y0BIfNF/TDZ46AtDsa/nHAplGIeHSGsjvuhOIWJuVyu6prErK5CR
	GhrqkGXwJKclK7p5+KOqW9VjwbY8lltuJ5GqC5MfHA1O0U+eXkXyEWOLL8xCiBBeuKkTIfwIyCB
	0ijoqzVlm9Lw4xUnKWlZJWP2K2uIcQ/hjxUJAj6xiCVd4zdDf73ZROe12914u8g==
X-Received: by 2002:a05:693c:2d81:b0:386:b526:251e with SMTP id 5a478bee46e88-38a57603baemr4161077eec.10.1797451290490;
        Wed, 16 Dec 2026 12:01:30 -0800 (PST)
Received: from mx0b-00164701.pphosted.com (68-181-17-225.usc.edu. [68.181.17.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm14375660eec.6.2026.12.16.12.01.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:01:30 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Emil Tsalapatis <emil@etsalapatis.com>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tools/sched_ext: scx_simple, scx_sdt: Clear SCX_WAKE_SYNC in select_cpu
Date: Wed, 16 Dec 2026 12:00:09 -0800
Message-ID: <20261216200009.99151-1-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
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

simple_select_cpu() and sdt_select_cpu() insert the waking task into
SCX_DSQ_LOCAL whenever scx_bpf_select_cpu_dfl() sets @is_idle. On an
SCX_WAKE_SYNC wakeup, scx_select_cpu_dfl() can return the waker's CPU
while the waker is still running there, as long as that CPU's local DSQ
is empty and some other CPU is idle, and scx_bpf_select_cpu_dfl() sets
@is_idle for it as for any CPU it returns.

Two tasks that wake each other through a pipe can therefore keep one
CPU busy through its local DSQ: each wakeup is inserted there, and the
waker then blocks. dispatch_one() doesn't call ops.dispatch() while the
local DSQ has a task, so that CPU never moves anything from SHARED_DSQ.
A task that may only run on that CPU, such as one of its per-CPU
kworkers, waits in SHARED_DSQ until the pair moves away or the watchdog
disables the scheduler. On Linux 7.3:

  sched_ext: BPF scheduler "sdt" disabled (runnable task stall)
  sched_ext: sdt: kworker/2:0[94407] failed to run for 30.480s

Clear SCX_WAKE_SYNC from the flags passed to scx_bpf_select_cpu_dfl().
A CPU it then returns with @is_idle set was idle and has been claimed
for the task, so the local insert can't land behind a running waker,
and the CPU calls ops.dispatch() again as soon as its task stops. What
is given up is placing the wakee on the busy waker's CPU, which these
schedulers could only do through its local DSQ.

Inserting with SCX_ENQ_IMMED, as scx_qmap does, also removes the stall,
but it costs much more here: every wakeup that can't run at once goes
back through ops.enqueue() into the single SHARED_DSQ.

Found by model checking the BPF programs against a model of sched_ext's
dispatch rules, then reproduced and tested on Linux 7.3; numbers below
the cut.

Fixes: 2a52ca7c9896 ("sched_ext: Add scx_simple and scx_example_qmap example schedulers")
Fixes: 36929ebd17ae ("tools/sched_ext: add arena based scheduler")
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
Clearing SCX_WAKE_SYNC in ops.select_cpu() is what Andrea suggested for
schedulers that need their own sync handling:
https://lore.kernel.org/r/axLiLhjAB9KwpVjp@gpd4
scx_flatcg gets the same change in a separate series.

Tested on Linux 7.3 (AMD EPYC 9634, 168 CPUs, bare metal) with the
samples built from the 7.3 tree. scx_simple.bpf.c and scx_sdt.bpf.c are
the same in sched_ext/for-next; the patch applies there and the samples
build with it, but it was not run on a newer kernel.

Reproducer: two threads ping-pong through pipes on CPUs X and Y (after
starting pinned to X), and a third thread pinned to X sleeps 1 ms in a
loop.

- Unpatched, 45 s runs: the watchdog disabled scx_simple in 3 of 4 runs
  and scx_sdt in 2 of 3; in the others the pinned thread didn't run for
  5 s and 25 s. A later 90 s run of each stalled at 45 s ("pingstall
  failed to run for 44.846s" / "44.605s"). Under "taskset -c 2,3 perf
  bench sched pipe" both processes sat on one CPU in 42 of 42 one-second
  samples.
- Patched: 90 s of the same test, and 300 s each of unpinned
  "perf bench sched pipe" and "stress-ng --switch 42 --futex 42" on CPUs
  84-167: no watchdog exit, the pinned thread at most 21 ms late, and
  no per-CPU kworker waiting longer than 21.1 ms.

Cost (CPUs 84-167, other jobs on the machine; pipe: mean of 3 runs,
ops/s; switch: one 10 s run of "stress-ng --switch 42", bogo ops/s):

                       fair    unpatched  SCX_ENQ_IMMED  this patch
  simple: pipe, 2 CPUs 87.8k   79.9k      52.6k          63.9k
          switch       6.55M   3.97M      0.21M          10.4M
  sdt:    pipe, 2 CPUs 87.6k   83.2k      43.5k          68.0k
          switch       6.55M   3.93M      0.29M          12.0M

The unpatched switch numbers come from batching: scx_simple did 1.4k
context switches/s there, the fair class 14.6M. With SCX_ENQ_IMMED,
81% of the cycles went to native_queued_spin_lock_slowpath, mostly on
SHARED_DSQ's lock. Against SCX_ENQ_IMMED, unpinned pipe, hackbench and
schbench moved within their run-to-run spread, except one slow
hackbench run of scx_simple with this patch (12.7 s against 7.1 and
7.2 s).

 tools/sched_ext/scx_sdt.bpf.c    | 10 +++++++++-
 tools/sched_ext/scx_simple.bpf.c | 10 +++++++++-
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/sched_ext/scx_sdt.bpf.c b/tools/sched_ext/scx_sdt.bpf.c
index a1e33e6c41..014e91d43d 100644
--- a/tools/sched_ext/scx_sdt.bpf.c
+++ b/tools/sched_ext/scx_sdt.bpf.c
@@ -616,7 +616,15 @@ s32 BPF_STRUCT_OPS(sdt_select_cpu, struct task_struct *p, s32 prev_cpu, u64 wake
 		return 0;
 	}
 
-	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
+	/*
+	 * Leave SCX_WAKE_SYNC out. With it, scx_bpf_select_cpu_dfl() can return
+	 * the waker's CPU, with @is_idle set, while the waker still runs there.
+	 * Two tasks waking each other would then keep that CPU's local DSQ
+	 * occupied, the CPU would not call ops.dispatch(), and a task waiting
+	 * in SHARED_DSQ that only this CPU may run would never run.
+	 */
+	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags & ~SCX_WAKE_SYNC,
+				     &is_idle);
 	if (is_idle) {
 		stat_inc_select_idle_cpu(stats);
 		scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL, SCX_SLICE_DFL, 0);
diff --git a/tools/sched_ext/scx_simple.bpf.c b/tools/sched_ext/scx_simple.bpf.c
index cc40552b2b..90804968a1 100644
--- a/tools/sched_ext/scx_simple.bpf.c
+++ b/tools/sched_ext/scx_simple.bpf.c
@@ -57,7 +57,15 @@ s32 BPF_STRUCT_OPS(simple_select_cpu, struct task_struct *p, s32 prev_cpu, u64 w
 	bool is_idle = false;
 	s32 cpu;
 
-	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
+	/*
+	 * Leave SCX_WAKE_SYNC out. With it, scx_bpf_select_cpu_dfl() can return
+	 * the waker's CPU, with @is_idle set, while the waker still runs there.
+	 * Two tasks waking each other would then keep that CPU's local DSQ
+	 * occupied, the CPU would not call ops.dispatch(), and a task waiting
+	 * in SHARED_DSQ that only this CPU may run would never run.
+	 */
+	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags & ~SCX_WAKE_SYNC,
+				     &is_idle);
 	if (is_idle) {
 		stat_inc(0);	/* count local queueing */
 		scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL, SCX_SLICE_DFL, 0);

base-commit: 8c5152f540fb3d9811aef1c94b8c3c959c62a2b3
-- 
2.43.0

