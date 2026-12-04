Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421447;
	b=InfYoTV1wsnZwKP4r4QEjTpKcdS2m4ciNOylXt/4t/cmiMt+1d9lTqKa+Os07jQdT4ql
	 RZXH0KA8AeYCdxKTRIMB5tj527bw3/BSrXJwmT4s+MXoT4ddoj80p7wo/9OVmDwGlb+1V
	 rBI4un+qCMSajhlWdV+AzFhAYk4zycZj1Cl88Me+x/ajVe5STxrk6mTShn/kzkS9b1VYh
	 5ShY0Ey9Jf13FebNUW8kM2LccTlLiq9v5P8Cw0jsneSGan+IMripjWvb99bwzOTpdWmcU
	 pXi+stt9Q6yN9r57a6bLrqFIgb6MpUq6bXmLhtjmARrG+OwMUoFuu2BaEye9V/68cIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421447;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HHEmSlaN43qz0bxCivdNWjI8Bfv326motVfgEh6z1YI=;
	b=D7f7A5RFV+7PkTzMcu5RPqUaGNJGwaGGt8/iB+Kf/3+C8TyjNeSfyUSLx28iEY3RdZn4
	 Zzv+se/sQVp4LM2ognh//vNDZ/LKrowo2aPABvEiConhyUaDJEpODWzgZxjSzEZzLmGJZ
	 NNJFoJRmkfke4WjNbLF3Af/JefBlJ9rT8cVxKckHE6Xx+6TG71upYAPoTGPyxU2Pvq/Np
	 wcPSXAhDUdJ5DLWPaCWIQc0csBk9ebdEJ9HquKCGONN5ECo7Ms4KsrRnonyI7b4rqNvyb
	 V+3WAX6y2VQsFklgbaqJrV+X8npexjDYd2eHNbe0mb0otpXt3Uz+ELFORhAOgzIyryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bgygWWuP;
	arc=none smtp.remote-ip=91.218.175.117
Received: from mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01D5606A69D
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 21:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D01D5606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bgygWWuP
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RpabAeC60+IvT000vSmswQYbo6b9UKjFMs0CeeqCFdg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796421444; v=1; x=1797026244;
 b=bgygWWuPKwnn4qJaQhnIGRg3WucOYjdCSgqaduORnIaT5HSeKtev7TUciAQFxFy5C9fDZQlU
 QPF4Z7R+GO6i4OawbyvJJ+jrSktroUWDrOZ55VyCTdT7F1CPNE46YWu1xBao7AYVK7N7ME+cYLi
 CpvfQSF//evyuceLbtbW0znY=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dd04475811b1da30;
	Fri, 04 Dec 2026 21:57:23 +0000
X-Mizu-Trace-ID: dd04475811b1da30
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Meta kernel team <kernel-team@meta.com>,
	bpf@vger.kernel.org
Subject: [PATCH 2/2] memcg: make memcg_uncharge_kmem() NMI safe
Date: Fri,  4 Dec 2026 13:57:09 -0800
Message-ID: <20261204215709.4129739-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204215709.4129739-1-shakeel.butt@linux.dev>
References: <20261204215709.4129739-1-shakeel.butt@linux.dev>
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

On architectures where this_cpu operations are not NMI safe but atomics
are (CONFIG_MEMCG_NMI_SAFETY_REQUIRES_ATOMIC), MEMCG_KMEM updates that
can run in NMI must go through account_kmem_nmi_safe(). The objcg charge
and uncharge paths do, but memcg_uncharge_kmem() still calls
mod_memcg_state() directly.

memcg_uncharge_kmem() runs in NMI when kmalloc_nolock() or
kfree_nolock() has to evict an object stock slot that holds at least a
page of charged bytes:

  __refill_obj_stock()
    drain_obj_stock_slot()
      memcg_uncharge_kmem()
        mod_memcg_state()

If the NMI interrupted mod_memcg_state() on the same CPU, the nested
read-modify-write of the per-CPU MEMCG_KMEM counter, or of the rstat
update counter, loses one of the two updates.

Use account_kmem_nmi_safe() in memcg_uncharge_kmem(). Outside NMI it
still calls mod_memcg_state(), so nothing changes there.

Hitting this needs slub_debug, because on these architectures
kmalloc_nolock() only works on slab debug caches. It also needs a base
page size below 64K, because an object stock slot holds at most
U16_MAX bytes, and a kernel without PREEMPT_RT, where local_trylock()
always fails in NMI.

Kernels without commit afe9ae3fda96 ("mm: memcontrol: factor out memcg
kmem uncharge sequence") have the same mod_memcg_state() call
open-coded in drain_obj_stock_slot(), or in drain_obj_stock() in older
ones. Backports to them need the change there.

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/memcontrol.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 53e688083350..4289eb5a6d06 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -136,10 +136,11 @@ bool mem_cgroup_kmem_disabled(void)
 }
 
 static void memcg_uncharge(struct mem_cgroup *memcg, unsigned int nr_pages);
+static inline void account_kmem_nmi_safe(struct mem_cgroup *memcg, int val);
 
 static void memcg_uncharge_kmem(struct mem_cgroup *memcg, unsigned int nr_pages)
 {
-	mod_memcg_state(memcg, MEMCG_KMEM, -nr_pages);
+	account_kmem_nmi_safe(memcg, -nr_pages);
 	memcg1_account_kmem(memcg, -nr_pages);
 	if (!mem_cgroup_is_root(memcg))
 		memcg_uncharge(memcg, nr_pages);
-- 
2.53.1-Meta

