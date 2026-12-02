Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178921;
	b=3Tk4fjeNlRQ1lAKxxCBv80nhavzRwgpLeppij0i9O/BJDGCpX1E6n87HZDdplIzxGBJm
	 xdde7htT+fbWzjSPFqYUze1zidsG+O/J8pXz+igO5sZWBiKTQNyjCJqNPLsd/qOHXfbNV
	 0u3j2E3kRdc1UdYy/8S08TzC5B4kIcuvqJSIAbxLApIgqirE0NED1Imt3LuPiGEce1p16
	 i1Ut/glzQOSrX+0qdxmm0JtVfieLGfsB0smQFb+IKqtoPQg2DOXcP8GdrfBB6dOBsvksu
	 KDmFVcQIjx6v16JpTwXk0xpgLPpcdy7o7SgbYRU/Ghd41dGSmsc6n6rp/CCKL+aZBnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fGFj/1CKw77FDNsA6i4gP/GtNHeQOiJNKuy2lM4LenU=;
	b=UuIhiQrlbaitOUVj06cPrM3JynIHvGTXTpE44GQ6MLFM9MqmL6X/zwS3dF2O8NLxcPaN
	 b/IADD2tYXexq75YBVEMXjg/UM0GAsW+mG+DWs/pAoi+Q3AXNZ0eCBoCwACFZ6uzsZS1+
	 /uCeoCeejXVrI+Y4Ou+mWbILBvSj+LH2UiReE1HyXcccvreVdZM67AFSiqOWEslBIJ6lR
	 y7MwnZA4ScJYf75SrsM9qxapHKopehGotDpJsitUIYpq7R0qTCfMbmsoHe997ygWgFzwk
	 8dcHEbOk3TtEB7Qncnp28qo5ZwAEJSopTs4fHOyF3W1c90zMYPizX8fidQf6wIs9p4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agUSa6Oi;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAD0606A325
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 02:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAD0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agUSa6Oi
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so128407485e9.3
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 18:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796178919; x=1796783719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGFj/1CKw77FDNsA6i4gP/GtNHeQOiJNKuy2lM4LenU=;
        b=agUSa6OidkUNQparRTWGAXAIKgt0c9InE//mVz02f6iyWglDW7M7uYeEzxia1To4Pl
         M2+zBwaxgiLFT+Ua7l6c0ipmVFzMRqfHyark5YAUruOq3ibeRumGrUwiupSm/4avSs87
         GxgcxHfeseHqTN43oQ36QT9h7GBR3wzTHN2siairLALxoRe27qxeUEyhYfh2gbZElFmN
         eJ8AMYBjul97hqXg76YSMqxaGG2S/Je2j1+yRQr2Q2BVk6Qt57+83uInZbQKuA7G/Hub
         /HhBuOZekz4wChPJPWCOevuDkeEoEczOz/uMmViJnhFMfKal86lIwrEkRwEckUoOFqoh
         7uig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178919; x=1796783719;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGFj/1CKw77FDNsA6i4gP/GtNHeQOiJNKuy2lM4LenU=;
        b=Z3wck5pYLw3cv7fBBoq3c1aoY16IIfX7kNR6DFGcubr6LFtThyjepjJ5Iihfxa+DcT
         keupnJHV0jurKzoQ33cj83ExmZvRaU0dzwWczFw66MqouxUDSoRf4m2iPzrzq721R68O
         xfvfcdPCIj+DOracPxKPmvUwhAQk3eC9lUbXb4CMFI09QE5WDDxKivkfhdAdw4WOr2yQ
         L4AEU5xRQyt6Ol289LFqobPeCobJ0vgMGyzNdSS38Ag000b2RLZ4zbFzqyZhPwokYkcJ
         h0ZxWKSVzc06ErMFt/E7cp7vC+pYpmo/5ntIrwuvnr045FkLuL8am1BbD7cCOPlJYDpn
         JctQ==
X-Forwarded-Encrypted: i=1; AL+hErFX/lsIeAwCp1XcVs9rO6/d2/UfI/wKnnbYDXCYyBUyhtbIGd3AJuHFYFoEeLTIA/Vx5Ts=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZPSOqSa+ZI1+Xr9AN0NR5k4566ttlBmVpXfro/1CTP+QfklG6
	LSz6M6zlv2gkYaoNxeNkZN2P7Fd9/U0z85dfKaOebPlWBNGBRQQMgCjz
X-Gm-Gg: AZFdTZf8hK+EO5T9lox1xLcIh8uU8/CWkxcocV1jUKOmDmx6jfz/BnZBQNohDQswovj
	VVp+RFaYC6ky0pBP2xP69bR5UGy03438ULi+QwR4xCkHaKXwd06IteCt7pl6P5XKUMTF7Rwp0dw
	jmxhU73LmiDIemTPAzju0gWX7gEkKMg6pva4vrLhHElgN8EQRArbz2S7c3n/6aQS57oIe+nB5Tm
	F+aZk1Pe4u/rKhxZtIzZY/pbstN2nDvypXupniP71jnyvdq0znwVXREIamphGUaf1oAYHlNRhiO
	Go2dKmPzv0MVtQGk3+sp56omL3xoWzZ+3ncZZX0BlLxj3K6ukRNmIuDZTgnRP1TJHym15pZueSi
	U1RJ5SXotdwdZzHp2CaCIwA0aXjGjm61tbOB+RjxnsTmKV3Iat4B8Co7YOAVUvhFq3N+8pZcn5r
	VMhtEVov6YDbBIFLEb2PVCEj7wzXxuCNSbjfnZpobAznTe22SPpKuiHo3t1lU1zLoxSFhHXTFcW
	rlTUC5ZlgM/a2WykUPFm9cGteoGAWKvqzjpOuO9h5CwNzGCPx/c7Ib8xa36OHFD0VVUajOX7Y26
	BwPHGXfyHeJYuG6hX1K7Psoatp+I6mgodsgbTZIxlZS69zD0A1cJ0WtGN3bJ5C+3y0OhyfL4t0G
	ugys26rMYwC/BqMbAGWZwm0i4rs7l886S4MN47cRC7xUsLMcw3QckJhY9FdQptyMTwhXI23NsEW
	20/LxACiMhGY18DJmjl0SKyll3vS6IUtuB
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id 5b1f17b1804b1-4bb8880988cmr796949525e9.6.1796178919367;
        Tue, 01 Dec 2026 18:35:19 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a5c9-8d01-34fb-c870-a93e-3922.310.pool.telefonica.de. [2a02:3100:a5c9:8d01:34fb:c870:a93e:3922])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1056804345e9.2.2026.12.01.18.35.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:35:18 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Alexei Starovoitov <ast@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Amery Hung <ameryhung@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Swaraj Gaikwad <swarajgaikwad1925@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 0/2] bpf, mm: Avoid allocator deadlocks on PREEMPT_RT
Date: Wed,  2 Dec 2026 03:35:04 +0100
Message-Id: <20261202023506.35176-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

On PREEMPT_RT, a BPF program on sched_waking that creates task storage
can hang the machine. 

kmalloc_nolock() runs in try_to_wake_up(p) with p->pi_lock held and IRQs
off, and trylocks rtmutex-based slab locks. Unlocking one can wake p
and re-enter try_to_wake_up(p), deadlocking on p->pi_lock (confirmed in
GDB). Patch 2 has the details.

v1 restored v6.19's !preemptible() check in kmalloc_nolock(). Alexei
pointed out that this broke BPF arena on RT, which allocated range-tree
nodes (and a fallback page on fault) under arena->spinlock. v2 tried to
make rtmutex trylocks usable from there instead. Following Sebastian's
feedback, that approach is dropped.

This version moves the arena allocations and range-node frees outside
arena->spinlock first (patch 1), then restricts can_spin_trylock() to
preemptible context on PREEMPT_RT (patch 2). A held raw spinlock implies
!preemptible(), so the check does not need to identify specific caller
locks. This is deliberately a conservative RT-only guard rather than an
attempt to classify tracepoint contexts; non-RT is unchanged.

On PREEMPT_RT, the nolock allocation helpers now return NULL when called
with preemption or IRQs disabled. This restores the earlier RT
restriction for kmalloc_nolock() and extends it to alloc_pages_nolock()
(whose zone and PCP locks are also rtmutex-backed on RT);
free_pages_nolock() falls back to its deferred list. Sleepable arena
use, arena faults and preemptible BPF programs keep working. New
task-storage allocations from sched_waking and kprobes fail on RT, as do
arena allocations (and reservations, returning -ENOMEM) under an outer
bpf_spin_lock.

Patch 2 depends on patch 1 so arena does not break on RT. Both should
be applied in order, ideally through the same tree with subsystem acks.

Open questions:

 - Is !preemptible() in can_spin_trylock() on RT an acceptable tradeoff?

 - Non-sleepable bpf_arena_free_pages() under a bpf_spin_lock on RT now
   always fails to allocate the deferred-free span, retaining the pages
   until map destruction. Hardirq and NMI callers already behave this
   way, but because bpf_arena_free_pages() returns void, callers cannot
   detect or retry it. What would be the preferred way to preserve
   deferred freeing from these contexts?

 - kfree_nolock() on RT still trylocks the sheaves and memcg stock locks
   in non-preemptible context. This is outside the scope of the
   allocation-side fix here; would Harry's recent kmalloc_nolock()
   series be a suitable basis for addressing it separately?

Tested on x86-64 QEMU/KVM (4 vCPUs, v7.4-rc5):

 - RT + lockdep, sched_waking: circular lockdep splats in 2/2 unpatched
   v7.4-rc5 boots; none in 4 patched boots (2 targeted, 2 with the v1
   reproducer). No task-storage allocations succeeded on RT, as
   expected.
 - RT without lockdep, sched_waking + kmalloc-cg-192 churn (40 s): 0/16
   hangs on patched v7.4-rc5 (unpatched v7.4-rc3 hung 3/21 KVM and 1/12
   TCG).
 - Arena test (alloc, free, reserve, faults; single-thread and 4-thread
   adjacent ranges): passes on RT (4 prod, 2 lockdep) and !RT + lockdep
   (2 runs).
 - !RT + lockdep, sched_waking: 2/2 clean, every allocation succeeds.
 - Both commits build cleanly on their own with W=1 (RT lockdep, RT prod
   and !RT lockdep).

Assisted by an LLM.

v1: https://lore.kernel.org/r/20260919171443.90512-1-kmehltretter@gmail.com/
v2: https://lore.kernel.org/r/20261005070625.8871-1-kmehltretter@gmail.com/
pi_lock thread: https://lore.kernel.org/r/awbvek-HS3OJYJGF@thinkstation/
Harry's kmalloc_nolock series: https://lore.kernel.org/r/20261115-kmalloc-nolock-fixes-v3-0-9034dd4ecaab@kernel.org/

Karl Mehltretter (2):
  bpf: Move arena allocations and frees outside arena->spinlock
  mm: restrict can_spin_trylock() to preemptible context on PREEMPT_RT

 kernel/bpf/arena.c      | 129 +++++++++++++++++++++++++---------------
 kernel/bpf/range_tree.c |  80 ++++++++++++++++++-------
 kernel/bpf/range_tree.h |  15 ++++-
 mm/internal.h           |  10 +++-
 4 files changed, 159 insertions(+), 75 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.5 (Apple Git-154)

