Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044727;
	b=njSlfGTmS6KSIw/IsklDjYoLYFI52N1Ol8g7BH4tXhHmalEx/JHUU63HfE4k/dcHnJUE
	 rsaio+MpKSF7uv4uIv5MFAsnIs9vfNIls/RTaEYRwH6OG+f1xyqvHhvvBt0CYTtwZPWag
	 D7dNb8QaFHJ4YZR1hHyIBbKALO6rSXrpXx3BcICGlGoFU5fWK3ly0XPFG8C7gQU+rpRU3
	 kvrKDgLEbB0rD/07eGhqOZOjJfZ4bWgk6Zvt1pzIUR+XeC05sxLn7Z1JfDHZOb79XMIGH
	 X04A1P9ClyPIuOCM4r1tnZE4Ze26LDFd2g3FT51mfjdd8WG15akP1rpg1rkkCpjDpsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044727;
	h=DMARC-Filter:DKIM-Signature:Date:Mime-Version:X-Original-From:
	 References:X-Lms-Return-Path:From:Subject:In-Reply-To:
	 Content-Transfer-Encoding:To:Cc:Message-Id:X-Mailer:Content-Type;
	bh=1/0LbASPSrVY7GbWCMiCZv3y3HGNJqTxHwO25fvNhYI=;
	b=JO4Gf+DMH8tLS/JUaGbQdSy8Ernr5qqwxt7ZGdjSyRW/04WJHH4vFq6AuDcp9+kJyODu
	 ZHzSqQewC59iMlFxjCT51ALTo1XUDIx4saDDTbj9NViAlXF2iLZjw/hIq6x0cdokKKfp7
	 0o3ydtBEPVEVgmRqzxjAW+rKz8jCjzOzDxX1VJ13AU7slMWbN+kJLTLUHHn5ao5+6GnXM
	 XPqJHfKpJDA4JRpdHHVXWRvNDTAzvIxDFkI17CkDgD5VAK/+tCZH7ZpdX9KQ17nAyLjRz
	 485Jtfc8F7hYlOgkE1oapAMUdQ5Efq9hMS7DOwBGY4gn/hihF4QUN9n95GU6PYUDSlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=p9FdWSjC;
	arc=none smtp.remote-ip=209.127.231.111
Received: from va-2-111.ptr.blmpb.com (va-2-111.ptr.blmpb.com [209.127.231.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A226A606A333
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 16:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A226A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=p9FdWSjC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798044722; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=1/0LbASPSrVY7GbWCMiCZv3y3HGNJqTxHwO25fvNhYI=;
 b=p9FdWSjCkjDt39wBCSZJs+3WHM4q6h5YuNvbZig/IMi+NIPYT5g6u+3HnZTo9mVjE30+en
 e5wek3lPBCxkaXo3sLRuhUA7xujENvRpQfYRuN5hed/30jtN+m5VSwzCbd1i0kRECy88C2
 UyQf8IR0LjsrjvFKZr56H1R6KAfcJQT1GQK0A3RpeuxKau6wwXHNxlaRdNHtow3ovqDf9t
 8RNND7x5JuBRjZ1G0Smp6qZRCjk8opoK9sf2rLpb5lKdu7iosrwb7SGFxZAOJd4F2X1lIK
 khAERoNETlZw42yAdRvltxnCkv8f4ixesCAZQTInmSAtW/B4B2DBExxcbEnrsA==
Date: Thu, 24 Dec 2026 00:50:31 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
References: <20261223165031.435143-1-zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b2bfc30+4ccf6a+vger.kernel.org+zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: [PATCH v3 5/5] cgroup/rstat: Stagger concurrent scans of per-CPU backlogs
In-Reply-To: <20261223165031.435143-1-zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
Message-Id: <20261223165031.435143-6-zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8

All cgroups in a subsystem share a backlog per CPU. css_rstat_flush()
starts every scan at the lowest-numbered possible CPU.

Concurrent flushers visit CPUs in the same order and can queue
on the same backlog locks. Even readers of unrelated cgroups
can contend on these locks when the sequence check detects
a flush in progress.

Start at the current CPU and wrap around to spread concurrent flushers
across the per-CPU locks.

On a two-socket Xeon 8582C system with 240 logical CPUs, each of 1024
cgroups had two worker threads. Each worker ran for about 500 us every
20 ms and could run on any CPU. Sixteen readers pinned to separate CPUs
each scanned 64 cpu.stat files once a second, with synchronized starts.

Each run measured median wall time and average system CPU time (sys)
per scan, with sys summed over all readers. The table shows the
median of six runs for each traversal order.

    Time per scan (ms)     Before     After
    Wall time               4.468     4.083
    Total reader sys       69.281    63.861

With 16 readers, wall time per scan dropped by about 9% and total
reader system CPU time by about 8%.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/cgroup/rstat.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index 1d94c5bdcc36..b0d41daad0be 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -434,10 +434,13 @@ static void css_rstat_flush_list(struct cgroup_subsys_state *head, int cpu)
 
 static void __css_rstat_flush(struct cgroup_subsys_state *css, bool force_lock)
 {
-	int cpu;
+	int cpu, start;
 
 	might_sleep();
-	for_each_possible_cpu(cpu) {
+
+	/* Stagger scans to reduce contention on per-CPU backlog locks. */
+	start = raw_smp_processor_id();
+	for_each_possible_cpu_wrap(cpu, start) {
 		struct rstat_backlog *backlog = ss_backlog_cpu(css->ss, cpu);
 		struct cgroup_subsys_state *head;
