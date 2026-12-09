Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821253;
	b=XhUD2JqjdHGR5dAfwKhW62+AZFlrnICHaIbYrPWTpiI4KINmDxfTUdm0+25xT1CFSN+f
	 X7JLXg2wwi4zqxwYukpWaNy80K5afbAOabpFsBlEpNpGliUaLM8Qd6P+XnhOcWN8eY0Ll
	 akwQzb/TORzHTZD5A4WuvlP5Azs2rFPxDdjtqD4fvLI/iG09Ta5xB4ci5K6gug/tk874w
	 s99Z85F/hw7jg1SwDQvxqnEUjOvTbo5/GNaOFaK8BDE4ZBNVUiZX8qM4kDqLVPcE+OUyb
	 ZSkWHHyaccZVeyJ7NPw5f5CAB4UajOco7/F/COw/H/QPpys5U94U03/KvjcqNdKxhTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOVBhKD/vXsZXZ8/D4geCPLVmEi4J/iK69kdICvZDh8=;
	b=k0pFico8QxlZKcMB+w5XghQe9dsQ8pt5/YxxWUwww216wbP4L/NPObR7n75wDpJ99gTP
	 +QKfg9nVaUKy3rvlRvrXWocOD00gd18WZT4CsMyS5eCnJcK7fIOIvo7gaHddUbASijNBn
	 wrmJTv4ncNFSumScETdkc7wz495yttfKncz2ReimduH95Ue0PU8fxFizU8OWStDZwqVOZ
	 j/MEKs2Fq/N0K6rj4LFKogbC3GYdXhIgC7NvaI2etzUt2UGLpMs00gbOtbiugkdPorWa3
	 hfLnAUZ48cBjU7eakV5pMYHtx+XrVWIIfIKOr/H9zAh/c8RMOVmQyyapRYww600YHBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeQzDo+z;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C33606A684
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 13:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C33606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeQzDo+z
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa5103so467471f8f.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 05:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821251; x=1797426051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOVBhKD/vXsZXZ8/D4geCPLVmEi4J/iK69kdICvZDh8=;
        b=zeQzDo+znWxvEfjB6UndYojvAqgW5mo0Yx9OOg/QoGBaWTLuFjx6NU3nnCBKwKGqz5
         Ggqw1Jb0F4/uA3jsnODcfax/4UvCk9UKNpB6hsjrLFYKwLaqKgvaQAvBlUEpFYJ+w0YK
         qBoP79jDFaxyV7WltCDgJL2erhG8VksRNNoz3kLQ1v3KHa/DQspgAb42DOODAOJzmERg
         grthaGEYinFEbxw0PYzBs1ar7p5l3z6Kik4VhupKQ4v9q/iwmoXTjWfdbh/bE9QZI4MK
         R+1iRa3cyLOJfUv9YhDE6xPtW8vsb6KkqcV1ceZYKYCIEBMvIv56i6uZUWHT8Nmh5Mjp
         ZvDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821251; x=1797426051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOVBhKD/vXsZXZ8/D4geCPLVmEi4J/iK69kdICvZDh8=;
        b=FomgaBSMz4zrn6tIMlwRFSDSWaoQGuiPbujo6zjWr5Gn4C6FPq4co4LkZ06Cd0NxLh
         bxih8x5tLynPKIpoeMaV8hmd+TigDhZnw6SAOTOuqefinNCsXnjg+R1+UtLix+dpyOl1
         In34+PwnNOQqKNM/DlVYeECAiIMPXXB5rtTO5piVuHTssOY+AqTYBTIkwwY+Sz2D5TqO
         w29muf/yT9UWCVtwiJhkoU2tWAGZDgmyxI4XuPnCKXgpIDUCGVBY9JKeFL4+ASHAXWB9
         ETSo1mdTAItZ/JLtQ2uNsUfCcO0TUIGieHzUfLhiPvJO3gBbhLqOO9fobthy6PAuZfg8
         t9Tg==
X-Forwarded-Encrypted: i=1; AL+hErGxzeO6qTkqctE5aUg0rbqZj8FqvG0SdS5PkISjQBlQxU3RM7hh5nNWacA2/GT5hEvXIDk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+i5guVQIlwqgiSNFQ3/wiQQWI9AaseBh45O5/0zVxgsAGjIxkW
	qXN4pj47BeJFWW6nOqpvMIlPlBeOX/FLtMyidVT6kdQzJBKCIT0zpQb3qhfDrFJ+
X-Gm-Gg: AZFdTZcpIfDHAM9vSIRvjq8Sc5XB4CFfYeJuoyjW9YjJU6yV80HcVWyHrYaYIDnm4cQ
	SdQN716w6vyzMTUJ3DpExs01gQQK3dnPFo3hokiz+BqOmO3WOSK6SV1bcU2XF0p8gmAWpUubQI0
	UiOlL9c2FD0GUleqdrxC2t7jCHS5qCTIpwtXOKhOBe3i5dUEXBRbPemOWV9HzxhJrmVSZ1O7MAx
	SaUCGLV2LYhi0vckziQ+YsCpH2hhCBUpAUDxKyV53NX6RU7XU8hFC4qnNqtB2nR37ERo24s5I9o
	Qhrfg+R/OMudmcxja76ps3BAZc+E7n3I7Bt2YFNyKRZVY07B1lap6C+3FaERMQ+uWeyH3Vu48r2
	ktfqKVgvE++pemLaJvm5Ne28axrM3Q3Oxg80L/11JWw2tnWyHY+079ypP48PPvyIamcaD0XtK/L
	M6DVqfq1VrlUwIkty0rjvzJFhStRPmMA3ZXrvWuf2oT5TE2oyCWm1NTJYNEZbXF+fa5NzhzV6cX
	Tyh1rOu9o13MoUs7F7WJA5yXCJFjTS6jF56eX0rKgcvC08XpTU5bMGqgeZKIccA4FsaRJcDOkrw
	pSCs/JY4bparzt8qDSP2Rwb3FigYDMTJtYT0qTc6cfRQM0hsY5cLF5GTpri6wEpyL2w2L4acNzM
	W
X-Received: by 2002:a05:600c:c4a7:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bc0ed3913bmr50913365e9.31.1796821249836;
        Wed, 09 Dec 2026 05:00:49 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11da3e85sm49550125e9.9.2026.12.09.05.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:00:49 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH v2 1/2] tracepoint: Defer static call switching for faultable tracepoints
Date: Wed,  9 Dec 2026 14:00:27 +0100
Message-ID: <20261209130030.110787-2-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209130030.110787-1-parri.andrea@gmail.com>
References: <20261209130030.110787-1-parri.andrea@gmail.com>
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

Closing a perf event on a system call tracepoint can crash a task that
is entering a system call at the same time.  With perf and ftrace both
tracing system call entry, the task calls ftrace_syscall_enter() with
the perf probe's NULL data instead of its trace_array:

  BUG: kernel NULL pointer dereference, address: 0000000000000188
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  Oops: Oops: 0000 [#1] SMP NOPTI
  CPU: 1 UID: 0 PID: 106 Comm: tpvictim Not tainted 7.4.0-rc5-dirty #4 PREEMPT(full)
  RIP: 0010:ftrace_syscall_enter+0x88/0x310
  Call Trace:
   <TASK>
   trace_syscall_enter+0x73/0xc0
   do_syscall_64+0x446/0x4f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

When a tracepoint ends up with a single probe (2 -> 1, or 1 -> 0 -> 1),
its static call is switched from __traceiter_*() to that probe.  Readers
load tp->funcs[0].data before the static call, so tp_rcu_cond_sync()
first makes sure that an RCU and a tracepoint_srcu grace period have
elapsed since the old data was replaced.

Since commit a363d27cdbc2 ("tracing: Allow system call tracepoints to
handle page faults"), system call tracepoints protect their probes with
RCU Tasks Trace only, and neither grace period waits for those readers.
A task preempted between the data load and the static call then resumes
into the new probe with the old data:

  CPU 0                                 CPU 1
  __do_trace_sys_enter()
    guard(rcu_tasks_trace)();
    __data = funcs[0].data;  // NULL
    <preempted>
                                        perf_trace_event_unreg()
                                          tracepoint_remove_func()
                                            tp_rcu_cond_sync();
                                            tracepoint_update_call();
    static_call(tp_func_sys_enter)(__data, ...);
      ftrace_syscall_enter(NULL, ...);

Commit 2e8a12b82c40 ("tracing: Fix syscall tracepoint use-after-free")
made release_probes() defer freeing old probe arrays until after an RCU
Tasks Trace grace period, but left the waits before a static call switch
unchanged.

Switch the static call of a faultable tracepoint to its single probe
only once an RCU Tasks Trace grace period has elapsed since tp->funcs
was last updated, and keep it on __traceiter_*() until then.
__traceiter_*() ignores the data it is passed and loads each probe
together with its data from the same tp->funcs entry.

A call_rcu_tasks_trace() callback queues a work item that makes the
switch under tracepoints_mutex.  The work item dereferences the
tracepoint, which stays valid: sys_enter and sys_exit, the only
faultable tracepoints, are built in.  If allocating the work item
fails, the static call stays on the iterator.

A tracepoint has at most one pending switch, so that switches cannot
pile up while a reader sleeps in a fault: an update of tp->funcs marks
it stale, and a stale switch waits for another grace period instead.

Marking the switch avoids comparing tp->funcs, because an old probe
array can be freed and a new one allocated at the same address.

Without CONFIG_HAVE_STATIC_CALL, readers always use the iterator, and
nothing is queued.

Waiting for an RCU Tasks Trace grace period in tp_rcu_cond_sync() would
also close the race, but under tracepoints_mutex.  System call probes
can sleep in their read-side sections while faulting in user memory,
and every tracepoint registration would then wait for the fault.  With
the work item, such a fault only delays the switch.

The splat above is from x86-64 with CONFIG_PREEMPT=y and a test-only
mdelay(), with preemption enabled, between the data load and the static
call.  A 1 -> 0 -> 1 sequence (perf, then a BPF raw tracepoint) crashes
the same way in bpf_trace_run2().  With this patch, neither crashes.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: a363d27cdbc2 ("tracing: Allow system call tracepoints to handle page faults")
Suggested-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
Tested as in v1, whose notes have the test-only hook, the reproducer
and the setup [1], on v7.4-rc5 in x86-64 KVM guests (CONFIG_PREEMPT=y):

- Each race sequence oopsed in 3 of 3 runs without this patch, and in
  0 of 3 runs with this patch alone or with both patches.  In the
  1 -> 0 -> 1 case, the BPF attach returns while the delayed task still
  holds the old data, and that task resumes without crashing.

- With a sys_enter_write probe parked in a userfaultfd fault, attaching
  a BPF raw tracepoint to sched_switch returns as quickly as without
  this patch.

- With perf_syscall_enter() as the only sys_enter probe, returning
  early, getppid() takes 153.8 ns with this patch and 153.5 ns without
  it (median of 5 runs, each the best of 5 batches of 2M calls, in a
  nested KVM guest).  With both patches, another pair of runs measured
  154.0 and 153.5 ns.

- ftracetest, with tools/testing/selftests/ftrace/config plus
  CONFIG_PREEMPT=y: 164 passed, 1 unresolved (checkbashisms is not
  installed), 12 unsupported and 2 xfailed, with and without this
  patch, and with both patches.

Three new checks cover the switch itself (scripts available on request):

- A kprobe on __traceiter_sys_enter() shows where the static call
  points.  With a single probe, it sees no calls once the grace period
  has elapsed, as without this patch.  With a write() probe parked in a
  userfaultfd fault, it sees every system call until the fault is
  resolved, and none after.

- Registering and unregistering ftrace, perf and BPF probes on
  sys_enter for 30 s while all CPUs issue system calls gave no
  warnings, also with lockdep, KASAN, kmemleak and debugobjects, and a
  single probe was then called directly again.

- With both patches and a write() probe parked in a userfaultfd fault,
  enabling and disabling a sys_exit event 40000 times took the same
  time for each batch of 5000, and the probe left enabled was called
  directly once the fault was resolved.

[1] https://lore.kernel.org/r/20261204153452.17096-2-parri.andrea@gmail.com

 kernel/tracepoint.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 74 insertions(+), 3 deletions(-)

diff --git a/kernel/tracepoint.c b/kernel/tracepoint.c
index dffef52a807bc..866b38f0d255c 100644
--- a/kernel/tracepoint.c
+++ b/kernel/tracepoint.c
@@ -275,11 +275,78 @@ static void tracepoint_update_call(struct tracepoint *tp, struct tracepoint_func
 	/* Synthetic events do not have static call sites */
 	if (!tp->static_call_key)
 		return;
-	if (nr_func_state(tp_funcs) == TP_FUNC_1)
+	if (nr_func_state(tp_funcs) == TP_FUNC_1 && !tracepoint_is_faultable(tp))
 		func = tp_funcs[0].func;
 	__static_call_update(tp->static_call_key, tp->static_call_tramp, func);
 }
 
+/* Switch faultable tracepoints to a single probe after a Tasks Trace grace period */
+struct tp_switch {
+	struct rcu_head rcu;
+	struct work_struct work;
+	struct list_head list;
+	struct tracepoint *tp;
+	bool stale;			/* tp->funcs changed since queued */
+};
+
+/* At most one per tracepoint.  Protected by tracepoints_mutex */
+static LIST_HEAD(tp_switch_list);
+
+static void tp_switch_rcu(struct rcu_head *rcu)
+{
+	struct tp_switch *sw = container_of(rcu, struct tp_switch, rcu);
+
+	queue_work(system_dfl_wq, &sw->work);
+}
+
+static void tp_switch_work(struct work_struct *work)
+{
+	struct tp_switch *sw = container_of(work, struct tp_switch, work);
+	struct tracepoint *tp = sw->tp;
+	struct tracepoint_func *tp_funcs;
+
+	mutex_lock(&tracepoints_mutex);
+	tp_funcs = rcu_dereference_protected(tp->funcs, lockdep_is_held(&tracepoints_mutex));
+	if (nr_func_state(tp_funcs) != TP_FUNC_1) {
+		list_del(&sw->list);
+	} else if (sw->stale) {
+		sw->stale = false;
+		call_rcu_tasks_trace(&sw->rcu, tp_switch_rcu);
+		sw = NULL;
+	} else {
+		__static_call_update(tp->static_call_key, tp->static_call_tramp, tp_funcs[0].func);
+		list_del(&sw->list);
+	}
+	mutex_unlock(&tracepoints_mutex);
+	kfree(sw);
+}
+
+/* Called after each update of tp->funcs of a faultable tracepoint */
+static void tp_switch_queue(struct tracepoint *tp, struct tracepoint_func *tp_funcs)
+{
+	struct tp_switch *sw;
+
+	if (!IS_ENABLED(CONFIG_HAVE_STATIC_CALL) || !tp->static_call_key)
+		return;
+	list_for_each_entry(sw, &tp_switch_list, list) {
+		if (sw->tp == tp) {
+			sw->stale = true;
+			return;
+		}
+	}
+	if (nr_func_state(tp_funcs) != TP_FUNC_1)
+		return;
+	/* Without memory, the static call stays on the iterator. */
+	sw = kmalloc_obj(*sw);
+	if (!sw)
+		return;
+	sw->tp = tp;
+	sw->stale = false;
+	INIT_WORK(&sw->work, tp_switch_work);
+	list_add(&sw->list, &tp_switch_list);
+	call_rcu_tasks_trace(&sw->rcu, tp_switch_rcu);
+}
+
 /*
  * Add the probe function to a tracepoint.
  */
@@ -319,7 +386,7 @@ static int tracepoint_add_func(struct tracepoint *tp,
 		 * 1->0->1 transition sequence.
 		 */
 		tp_rcu_cond_sync(TP_TRANSITION_SYNC_1_0_1);
-		/* Set static call to first function */
+		/* Set static call to first function, unless faultable */
 		tracepoint_update_call(tp, tp_funcs);
 		/* Both iterator and static call handle NULL tp->funcs */
 		rcu_assign_pointer(tp->funcs, tp_funcs);
@@ -348,6 +415,8 @@ static int tracepoint_add_func(struct tracepoint *tp,
 		break;
 	}
 
+	if (tracepoint_is_faultable(tp))
+		tp_switch_queue(tp, tp_funcs);
 	release_probes(tp, old);
 	return 0;
 }
@@ -401,7 +470,7 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		if (tp_funcs[0].data != old[0].data)
 			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
 		tp_rcu_cond_sync(TP_TRANSITION_SYNC_N_2_1);
-		/* Set static call to first function */
+		/* Set static call to first function, unless faultable */
 		tracepoint_update_call(tp, tp_funcs);
 		break;
 	case TP_FUNC_2:		/* N->N-1 (N>2) */
@@ -419,6 +488,8 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		WARN_ON_ONCE(1);
 		break;
 	}
+	if (tracepoint_is_faultable(tp))
+		tp_switch_queue(tp, tp_funcs);
 	release_probes(tp, old);
 	return 0;
 }
-- 
2.53.0

