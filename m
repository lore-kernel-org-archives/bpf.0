Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846413;
	b=1AUROjeoj8oPCygrRgEY0MHazqMD3uftnU2dJ8yBjKmaCPdH7V8jx9F0pLb7b8Qu1zDp
	 Ixh3SKgMlyzI5vu+eXQ1bUSQ99dO5jCc2SQLCuPLWOI1WTN+r68Nub5ZGGrUkiSX0l1Yk
	 pB25BGcDQkDTnVjYzgGZEzr6Kle2Z6d83YDQwsEuy+PUoRrHsZYAgla1l0EZwnu01ux14
	 Mspd0uzjClnc039fC7gLig8dV9rbtmK/jWd20Jlk6nfFqEzYjxlc9OQGUFXYMtiDBcIWR
	 4/LLsUErPjfwVXA+taTNs5Gk5XNVjj+nN79Akn3ZN8aDIhG4ekNaox/3IYj6/rcAduQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846413;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:Cc:From:Date:
	 Message-Id:Content-Transfer-Encoding:Content-Type:To:X-Original-From:
	 X-Mailer:Subject:Mime-Version;
	bh=6GnHmeTmsDh3m78w1lAIvZp10edR2DHP6GG78F/ROH4=;
	b=POMQT9w/Jly8Uihccm4xK20TnOsQmofv7ad42O595/lLnaZvR/jlc9AuePV0oLmP8Aqm
	 3JL2ruC2t6ylsMxdSMvik/1FKcMCnWHmEPpWm7Ma5LIO5eaxR+ObSMr3k9WnXPIOa4mIP
	 Es/Y1ZCpvfeLF//PxHHTrEpK8oXgRNnj7v6N2d8HYgehR/G7oAgG/1aAi8J1mLpOvee+x
	 D+7Io274KuCrLY1RmLBMLqASv4g+9r0omK8qfoOp++ZHmPN6fZ3WqfML044q39wHrrXmf
	 ypsmfmsDomOEkDAHaR8QfocDneezGQtjyaqF/Mj6WtJgpH9cURqabA8/RELTYi0uTkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="RwEQB/8p";
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C82606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 09:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=RwEQB/8p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797846407; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=6GnHmeTmsDh3m78w1lAIvZp10edR2DHP6GG78F/ROH4=;
 b=RwEQB/8pveQGSRcmeKyUYgr9HR/AwQ4oimkIxdoZzGycMJoxnh/E4l921XwymbTWPwXca8
 0l9Yw5ZO/e7vc5TcgHxDeHALgPi2A4B18C7AUr6v+BjEWXnbyrdVA8ib24dMzhBHiGA313
 N2+Lh+Tiy5Y9GWv1XRteMStLeDOqrCmBV34RGgsC1QSf7dhK7DYzfgktf/82MpcvG0+DAy
 JNQeo1IlSu1a3mmRZXw/uMhP5S9EoWP9Jh/oYEfK9Aaz6s2OVVBjBXl1+BS+wFVQDSR3sM
 HDv34jpTOyZsiTqrL+yzzgsTXMer7BMPTVXIpHm+rhqAELq49BhStYvPKy8VJg==
X-Lms-Return-Path: <lba+26b28f585+f7c1ff+vger.kernel.org+zhouchuyi@bytedance.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Date: Mon, 21 Dec 2026 17:46:03 +0800
Message-Id: <cover.1797845576.git.zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
Subject: [RFC PATCH v2 0/4] cgroup/rstat: Reduce lock contention in css_rstat_flush()
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

Changes in v2:
 - Move the per-CPU locking from v1 [1] into the common rstat path
   for base statistics, blkcg and memcg. Limit parallelism to draining
   backlogs, building update trees and collecting flush lists. Keep
   the subsystem lock for counter updates and callbacks. This
   preserves cgrp->bstat, which the BPF collector in the "below"
   monitoring tool reads directly. Calling bpf_rstat_flush() under
   rstat_base_lock removes the need for a separate BPF lock and
   static key.
 - Skip CPUs with no pending work before taking a lock in
   [RFC PATCH v2 1/4] (suggested by Alexei Starovoitov [2]).
   This also avoids the single-reader regressions in both cpu.stat
   tests from v1.

[1]: https://lore.kernel.org/bpf/cover.1797406441.git.zhouchuyi@bytedance.com/
[2]: https://lore.kernel.org/bpf/DNMOMYGOUFS9.3I0HV4F3EFTHJ@gmail.com/

Introduction
============

For each possible CPU, css_rstat_flush() takes the subsystem's
rstat lock before checking for pending updates. Consider a leaf
cgroup whose tasks are confined to four CPUs by a cpuset. On a
system with 240 possible CPUs, reading its cpu.stat still takes
rstat_base_lock 240 times in the flush loop, even if the other
236 CPUs have no updates to flush.

The same lock limits scalability when workers can run on any CPU.
Readers of different cgroups contend on rstat_base_lock even when
flushing different CPUs. As more readers spin on the lock, they
can spend more CPU time in the kernel and complete fewer reads
per second.

The cost of a full scan grows with the number of cgroups on the
host. On the 240-CPU system, a monitoring agent scanning 1024
cpu.stat files takes the lock 245,760 times in the flush loop
alone. With 16 readers splitting the files and the workers free
to run on any CPU, the median wall time per scan was 81.57 ms.
The readers ran in parallel and spent an average of 81.39 ms each
in kernel mode per scan, for a total of 1.30 CPU seconds.

Per-CPU rstat backlog locks
===========================

Each CPU already has its own backlog and tree of updated cgroups.
The first patch lets readers skip CPUs with no pending work. The
next two let readers build flush lists for different CPUs in
parallel. The last patch staggers the scans.

  1. An empty backlog can mean that another reader has already
     moved the updates to the tree. Skip a CPU only if its backlog
     is empty and the target css is off the tree. Use a sequence
     counter to detect a concurrent flush across both checks.
     Producers remain lockless.

     All cgroups in a subsystem share a backlog per CPU. An update
     to one cgroup can still force readers of unrelated cgroups to
     take the subsystem lock. With patch 1 alone, 16 readers splitting
     1024 cpu.stat files reached only 38% of the single-reader rate
     in the continuous read test.

  2. Each css has a single flush list link shared by all CPUs.
     Building flush lists for different CPUs in parallel would let
     one flusher overwrite another's links. Move the link to
     struct css_rstat_cpu so that each CPU has its own copy.

     With 64-bit pointers, 240 possible CPUs and blkcg and memcg
     enabled, the extra links cost 5.625 MiB for 1024 cgroups, or
     0.54% of all per-CPU memory requested at cgroup creation.
     Each css loses one pointer.

  3. Use a separate lock for each CPU's backlog. Hold it while
     draining the backlog, building the update tree and collecting
     the target subtree into a flush list. Take the subsystem lock
     only if the list is non-empty. Hold both locks while updating
     shared counters and invoking the flush callbacks.

  4. Readers starting together can still queue on the same sequence
     of backlog locks. Start each scan at the reader's current CPU
     and wrap around to visit every possible CPU once.

Effect
======

On a two-socket machine with 240 logical CPUs, each of 1024 leaf
cgroups had a two-CPU quota and two worker threads. Readers ran on
fixed CPUs and split the files evenly. Workers could run on any CPU.
No BPF program was attached to bpf_rstat_flush().

Each worker used about 500 us of CPU time every 20 ms. In the
cpu.stat test, workers ran a compute loop. In the io.stat test,
each worker issued a 4 KiB direct read per interval. In the
memory.stat test, it discarded and faulted in 96 anonymous pages
per interval.

Sixteen readers each scanned 64 files once a second for ten rounds.
Each run reports the median wall time over the ten rounds.

Total reader sys is the combined CPU time all 16 readers spent in
kernel mode per scan. For each run, we summed the changes in ru_stime
from getrusage(RUSAGE_THREAD) across all readers and averaged the
total over the ten rounds. Since readers can run on different CPUs
at the same time, this sum can exceed the elapsed wall time.

Both tables show the median of three runs.

Time per scan (ms)       Wall time          Total reader sys
                      Before     After       Before     After
                     -------   -------      -------   -------
cpu.stat               81.57      4.02      1302.23     62.73
io.stat                92.17      4.16      1469.16     64.64
memory.stat           103.28      5.30      1150.42     75.85

Wall time and total reader sys fell by 93% to 96% across the three
files. To measure throughput, each reader then cycled through its
files for three seconds.

Total reads/s
Readers                      1         2         4         8        16
                     --------- --------- --------- --------- ---------
cpu.stat     Before     31,345    14,882    11,075    12,161    12,496
             After      63,458    93,400   164,934   277,023   408,004
io.stat      Before     46,311    15,419     9,592    10,595    11,136
             After     226,413   416,135   813,187 1,547,956 3,216,360
memory.stat  Before    137,696   260,936   537,603 1,107,242 2,178,313
             After     159,127   333,757   698,155 1,422,670 2,920,246

With 16 readers, cpu.stat throughput went from 0.40 to 6.43 times
the single-reader rate. The single-reader regression seen in v1 [1]
did not recur. Skipping CPUs with no pending work, as Alexei
suggested [2], increased single-reader throughput by 90% with
patch 1 alone.

Chuyi Zhou (4):
  cgroup/rstat: Skip CPUs with no pending updates in css_rstat_flush()
  cgroup/rstat: Make the flush list per-CPU
  cgroup/rstat: Use per-CPU locks to build flush lists
  cgroup/rstat: Stagger concurrent scans of per-CPU backlogs

 include/linux/cgroup-defs.h |  22 +++---
 kernel/cgroup/rstat.c       | 139 ++++++++++++++++++++++++++----------
 2 files changed, 111 insertions(+), 50 deletions(-)

base-commit: c7b0cdea4a9603ab15e096a16bb15e75fab692b1
-- 
2.20.1
