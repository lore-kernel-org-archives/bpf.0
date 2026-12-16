Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434228;
	b=x01MhtjGE2WgOFuwgp10kXm56IiR5UrCN9SP7TTZnL0/ue61yMsP0CCLWHT3nERUeqz4
	 KgMVDOjRlfvgmKWRYIAOmcyvXL0VEgwRk8kwdk4yZlgxrLcRZiSgVCc34HE/lA2owYcM4
	 7pLviAuyntPO21gkPWL1uF0Ela5O001mr1jkw3EDrCI+x93N14lhLpGU7AE8h4z7pVFFc
	 rWNPjIl8g3H7WYwV1nCXMq76UdG62eMO3KYIdotoA8IaM/aruK6xdpFfLhDlZj1mPK7pu
	 U5o/ZM5Qx0T7oP8dPVq/2xPfXwAS2VVQ/tSwF11hRBYbFP6yb3ZkXDsqwq5BwJxKDKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434228;
	h=DMARC-Filter:DKIM-Signature:Subject:Message-Id:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:X-Original-From:X-Mailer:
	 In-Reply-To:To:Date:References:X-Lms-Return-Path:Cc;
	bh=RWX0L1gmCSec/WVuYoyblc6ZncQzUU5tiZmAvcl4Ru8=;
	b=tuTYaNkXxbOVno/MkPWpltuTaH4mO9n+7ocl4GKcHQdvIsjqMwHuRvQz3NgKTxg6GoKy
	 1XP3Dl6bphtQY9B/ddZg7JDS1ZacJYDcaaOfvFUwMqBWb4Z7s9TRdk9nPOh/go3cSYbav
	 rzcNcwCOdp1dgOTBTsEdvxLR6P4X/P+ltsM/lQec1BSQ7og8JpFMtZHyrtWZoXkqh6njY
	 J1UzIqud1nZTFJ/4qWpmcSibdQPOwGP/CxM+LWqXoNpwqCgM+VlWzm3f7pvFVCdpSEFIF
	 jLrnRxuCIbvfdCScDoGAKebNEPH4TFD0/OxjQKQcD1VZOxkw52rycGcuLpotJoAgsbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=X5IpvjsF;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF86606A324
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF86606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=X5IpvjsF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797434223; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=RWX0L1gmCSec/WVuYoyblc6ZncQzUU5tiZmAvcl4Ru8=;
 b=X5IpvjsFKQRQAzTcd/SSZkvZrtnSUKjb2Sn7pW3PZnfI8lWdCuckqYBxbw0hhMY0g3uhDZ
 vLc35MadPi4IEDK6MLoiLZ4TleEWc/jlnkTm7svDT2s8g1By5DYRkwCsNXpBo1oml5RE8G
 sSAjhjZixG7gezB52JsZgKeZEor9zC9QitpU2Y3tXlrknPUejnau73UX196Ifh3TLOfP1c
 uF5cUDbY4hbNG7UN7FXDNhiw4aOkjVPNlWY0GSsdxUt360WfAzi/J20DMq1MIUJxtuRUj2
 mNhbLNGf1tSfevjDsjiNNv7QQf+eyMzeMFtH5RMiidZPJNdEl7JfcZSGfbFttw==
Subject: [RFC PATCH 6/6] cgroup/rstat: Skip the BPF flush hook when it has no trampoline
Message-Id: <8b89960f7cc56e97596ba0be2ce029ab26bbdd2a.1797406441.git.zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Mailer: git-send-email 2.20.1
In-Reply-To: <cover.1797406441.git.zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Date: Wed, 16 Dec 2026 23:15:15 +0800
References: <cover.1797406441.git.zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b22ab6d+d93742+vger.kernel.org+zhouchuyi@bytedance.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>, 
	<eddyz87@gmail.com>, <memxor@gmail.com>, <cgroups@vger.kernel.org>, 
	<bpf@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>

Base rstat flushes take rstat_bpf_lock for each updated cgroup on
each CPU. Readers flushing disjoint subtrees can contend on this
lock even when bpf_rstat_flush() is empty. The cost grows with the
number of active descendants.

Check the trampoline static key after updating the base statistics.
Skip both the lock and bpf_rstat_flush() when the key is disabled.
Leave the per-CPU flush and the reader's sum unchanged.

A reader that sees a disabled key skips the call even if a program
attaches immediately afterwards. A reader that sees an enabled key
always calls bpf_rstat_flush() under rstat_bpf_lock.

A kprobe or function tracer alone no longer observes calls to this
hook. Loading a single-target tracing program can enable the hook
even before it is attached.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/cgroup/rstat.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index c9b2c7092b6b..620062d51d2c 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -373,6 +373,8 @@ __weak noinline void bpf_rstat_flush(struct cgroup *cgrp,
 
 __bpf_hook_end();
 
+DEFINE_BPF_TRAMPOLINE_KEY(bpf_rstat_flush);
+
 /*
  * Helper functions for locking.
  *
@@ -443,6 +445,8 @@ static void css_rstat_flush_stats(struct cgroup_subsys_state *css,
 		for (; pos; pos = *css_rstat_flush_link(pos, cpu)) {
 			if (is_self) {
 				cgroup_base_stat_flush(pos->cgroup, cpu);
+				if (!bpf_trampoline_enabled(bpf_rstat_flush))
+					continue;
 
 				/*
 				 * Concurrent BPF callbacks could lose
-- 
2.20.1
