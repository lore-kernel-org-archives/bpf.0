Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973526;
	b=LdXkOuljHdOrLbnr+jIBq2GljzBU9jZY6t4kQh9AHMjhXdampzBWRo/c873TQvMzkYVk
	 WFC+uPOl+zoK/m0kOyGC7CZ/tcRoJgvEk9K/Y/FARyhYjeRSmFSY0AlrlOoEcPbgVtKpa
	 hPS1Gi1qLKW+uVFnL0U+wnMrJh+Z35P5fRJzAsMU4VI/0avr7XZJZyJcoUNbTIaGXz1Yc
	 hNaxFjFQ+QCpwUBFJ+JIW0vmWDT1Xa0GWOAKrNefnz0gGxiEiiqHuEFH/4B3v1LB4SId7
	 urYnnpG0gcDcSi23KCWJv4dt55ABMW7EyP+f/Nc+YBqzo5kGYK6f00le34TGeYLMlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=X6YUQcyWyT3khhooDL2AwG2bUG9VZtqHxp/cQfaBQFw=;
	b=JD492VArHmDKuc3zXTOU4krF1wQz5vi2X3vLVJmy+2oW+lYoRGzKcsaiDovKdTyu+7YH
	 EX2hadmfPS/XEMxtvveuUeSE+iCZBfjxkqwMCKCtYKSyboVVFIcbOI3Q+yOKvOywbFLeF
	 GlBNluRp3bZoW1AHQIf3NwTzT7MIvcLX+dmzEXEDNiHGXVe8kcf54nNIxqdXFEDklyC15
	 sHQoFuEuauYEWjfY4FXQn2qFNW1o30rusQkwUmSB4b7GU3en0iCoFeTnl9I20dpfkpTWw
	 WDuRxw0SiqrSs4+yTMFVTJtMchjjrucRwAx07/Hw4Em5c/Fa5e2rs3V1RdwbBvMhkzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvrXJJzY;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA26C606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 07:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA26C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvrXJJzY
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385c497bf94so503221eec.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973525; x=1797578325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6YUQcyWyT3khhooDL2AwG2bUG9VZtqHxp/cQfaBQFw=;
        b=EvrXJJzYbYGVovyk1PivHSm9cjIIWsrJjJh6RDkxaSh+yFXobMnrlSjKOP34EYuHoO
         FoqJlf2ENAeBzqGyD4kN5T9Rk9L/Npw1ZjW3QHMPIp1HIO+rFT/YfKafpbbxoqh94bcd
         2ZXrZOUm9BSIS56bAXKSfb91oCc1WqT1zNwD1svYU4Q8mu1IhzW81jvH9Jphx6exwnRG
         jovqH3lA9PQZjK1Wkbb7cQtkkUFB/Nm8ui7kEj43kAFxmKWNR4fn7FhKQ+lKdhSvRbMg
         jWOengzNXv372WcNKH1E5+otsLu628Uzu/Fkwj9Y3Ku0qsmn5L5h2mIRxPMqRODy/VxG
         epug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973525; x=1797578325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X6YUQcyWyT3khhooDL2AwG2bUG9VZtqHxp/cQfaBQFw=;
        b=qQliwFrQMVq4k3KhAPOocL6UN94niTheDS2a/EP6/HvigHY7wLZX0s/AiqPbPy47do
         2SGD++Q2jXb+tClojWqRoReIJcvTLRI/gsu+DrcuJMiVGcDVt1mXm1Vq+oJrO3LYyIRL
         8yTVVI8l66Nm2e5qf+muLhn6zxqWmto8mcryUe1uQ6KbcQ5m7kDiXtCHgTbW2dj3AVg/
         lhovWYYzmvTNzT8BDn8UMc9KvWK33pstOTiHjrfBJ6Guo8dgGItA1GukNcmjQaGtzCZ7
         Dsa2Wm1+i5B69Hz47yZQkTkFnT1lXfwbjXOehVRMT0cXKTx8NDE8fOthRb1aozW5YB8A
         RUZw==
X-Gm-Message-State: AB4q+uHcmrt8s0tjO+pXdSr9rkXkI+qvLDubGGc5PpArBfwB4ZM8X8fG
	QDwoeny9ln4sEyB8efroPuH7FiT+F3pOQ4FIe2urdhBRXH9RhrAzPanuwzzm3xCzyuw=
X-Gm-Gg: AZFdTZfPkzfbEasZFTy/nl+8qmVlvmwuSroI5YhI9nRCATHConsk0uk8hrBEVX4Zx/Y
	2J/6MoHE6RIgWjyagG3oYKaxi24FqQIIt3eyOa3Lb4pP4rnueC4TUmF7iti0jBhf6Mm01Yb8jkK
	YOVFoz7zyXMme8b6c0oWedtynxnopYer4ulnh4y1uP8hGh13M5B2TdgDYdPyzc1TcfRvrQjhDPr
	gFkSnOTv6xY5Z2yClVpyZR3qPfiFa9SBxLI+LBse9PRq3ii27K+EljZqKhQmV/2hVrOZtrJpcUO
	Z+qAYsS2KZh79agS/CjWEleWQsivN3+I2V7K7ovMQ5Hl9JYdPMd4mVVE0iROiq9LqcoMDwJCv3W
	B1LFu8DwO4vrI4yV26IH1+2e9SC4Pq5jPV5cCnInxGa6uYoXnd7JOUexU9EfYSenT8AwMWJn/kj
	ZH8/YGT+rksthI4HcXnfECLD6HI5XwCUOseMI9v9YHbsHVK8L/dJ5xtcavpcH6sb2q45j1f8LbU
	RptVTxKqQTbrzCB5qkvDGdN6FOQv5Ah+Io9dKUi8r+qH52IhwpnBeNnsogoXzo6gBsKVvbxXvzg
	NF0eMteerxdzcVE938PgHxPosd41cpF91dERQfMBQHYYEmDd7O0txMy44AUsRIviOnAjtIrRovU
	=
X-Received: by 2002:a05:7301:7c12:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-389e367df9amr1821237eec.30.1796973524784;
        Thu, 10 Dec 2026 23:18:44 -0800 (PST)
Received: from shun159.localdomain (softbank126147000098.bbtec.net. [126.147.0.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf8dsm2912048eec.4.2026.12.10.23.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:18:44 -0800 (PST)
From: "Eishun KONDOH (shun159)" <dreamdiagnosis@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	paulmck@kernel.org,
	riel@surriel.com
Subject: [PATCH bpf-next v2] bpf: Report RCU-tasks quiescent states in array and hash map alloc/free loops
Date: Fri, 11 Dec 2026 16:18:34 +0900
Message-ID: <20261211071834.3327922-1-dreamdiagnosis@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Several loops in arraymap.c and hashtab.c walk every element of a map,
and for per-CPU maps every possible CPU of each element, while the map
is allocated or freed. They only call cond_resched() between
iterations. That does not report a Tasks RCU quiescent state: it is a
no-op under PREEMPT and PREEMPT_LAZY, and where it does reschedule, the
switch counts as a preemption. The task running the loop (the
BPF_MAP_CREATE caller, the kworker in bpf_map_free_deferred(), or the
task dropping the last user reference) stays an RCU Tasks holdout until
the loop ends. Every synchronize_rcu_tasks() caller waits for it,
including ftrace_shutdown() under ftrace_lock, and BPF trampoline
images freed with call_rcu_tasks() pile up in the meantime.

For a 4M-entry per-CPU array or hash map on a 2-CPU VM, BPF_MAP_CREATE
spends about 2 s in the allocation loop and the deferred free about
1 s in the free loop. If the value has special fields such as kptrs,
array_map_free() and htab_free_prealloced_fields() first walk
max_entries * num_possible_cpus() values, and only then free the
per-CPU memory in a second loop.

Use cond_resched_tasks_rcu_qs() in these loops, as commit 7f1e33230b7c
("bpf: Report RCU-tasks quiescent states in do_check()") and commit
85136bf22404 ("bpf: Avoid soft lockup in __htab_map_lookup_and_delete_batch()")
did:

 - arraymap.c: bpf_array_alloc_percpu(), bpf_array_free_percpu(),
   both special field loops in array_map_free() (the one for non-per-CPU
   arrays had no resched point at all) and bpf_fd_array_map_clear(). Rik
   van Riel posted the bpf_fd_array_map_clear() change first [1], and it
   is folded in here.

 - hashtab.c: htab_init_buckets(), prealloc_init(), htab_free_elems(),
   htab_free_prealloced_fields(), htab_free_prealloced_internal_structs(),
   delete_all_elements(), fd_htab_map_free() (which had no resched point
   at all) and htab_free_malloced_internal_structs(). In the last one,
   cond_resched_rcu() is a no-op under PREEMPT_RCU, so it becomes
   rcu_read_unlock(), cond_resched_tasks_rcu_qs() and rcu_read_lock().
   No element is referenced across buckets.

Measured on bpf-next b44c1fbc3808, x86_64, preempt=full, QEMU/KVM
with 2 vCPUs. A 4M-entry per-CPU map (value_size 8) is created and
closed in a loop while fexit or fentry on bpf_fentry_test1() is attached
and detached in another loop. With fexit, live bpf_trampoline_* ksyms
are counted every 100 ms. With fentry, the function tracer of a tracefs
instance is toggled and "echo nop > current_tracer"
(ftrace_shutdown() -> synchronize_rcu_tasks()) is timed. 20 s per run:

                                     before            after
  percpu_array
    live trampoline images avg/max   402 / 715         70 / 115
    tracer disable avg/max           1.63 / 2.88 s     0.20 / 0.33 s
    fentry attach/detach in 20 s     50                354
  percpu_hash
    live trampoline images avg/max   357 / 649         72 / 115
    tracer disable avg/max           1.50 / 2.76 s     0.20 / 0.26 s
    fentry attach/detach in 20 s     54                324

To isolate the deferred free, the attacher was paused during each
BPF_MAP_CREATE and only the 6 s after close() were measured. Before
the patch, the maximum number of live images rose to 201-227, and the
tracer disable took up to 0.85 s. After it, the maximum stayed at
126-134, and the tracer disable at 0.21-0.22 s.

The time to create a map does not change (1.9-2.3 s for 4M entries).

Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Rik van Riel <riel@surriel.com>
Link: https://lore.kernel.org/bpf/20260715215314.44423f47@fangorn/ [1]
Signed-off-by: Eishun KONDOH (shun159) <dreamdiagnosis@gmail.com>
---
v1 -> v2:
 - Squash into one patch and retarget bpf-next (Alexei).
 - Drop the Fixes tags (Alexei).
 - Convert all alloc/free loops in arraymap.c and hashtab.c, including
   array_map_free(), htab_free_prealloced_fields() and
   bpf_fd_array_map_clear(), whose earlier patch from Rik was not
   applied (Alexei).
 - array_map_free() and fd_htab_map_free(): add a resched point to
   the non-per-CPU special field loop and to the bucket loop, which had
   none.
 - htab_free_malloced_internal_structs(): replace cond_resched_rcu(),
   a no-op under PREEMPT_RCU, with an explicit unlock/qs/lock.
 - Report tracer-disable latency and image backlog instead of stall
   reports.

Not changed: rhtab_map_free_internal_structs() only reschedules when
need_resched() is set, and rhtab_map_free() frees through
rhashtable_free_and_destroy() in lib/.

v1: https://lore.kernel.org/bpf/20261210054909.2538182-1-dreamdiagnosis@gmail.com/

 kernel/bpf/arraymap.c | 12 +++++++-----
 kernel/bpf/hashtab.c  | 21 ++++++++++++---------
 2 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/kernel/bpf/arraymap.c b/kernel/bpf/arraymap.c
index ff13a7449dd1..b17a6b30f4a6 100644
--- a/kernel/bpf/arraymap.c
+++ b/kernel/bpf/arraymap.c
@@ -27,7 +27,7 @@ static void bpf_array_free_percpu(struct bpf_array *array)
 
 	for (i = 0; i < array->map.max_entries; i++) {
 		free_percpu(array->pptrs[i]);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 }
 
@@ -44,7 +44,7 @@ static int bpf_array_alloc_percpu(struct bpf_array *array)
 			return -ENOMEM;
 		}
 		array->pptrs[i] = ptr;
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 
 	return 0;
@@ -517,12 +517,14 @@ static void array_map_free(struct bpf_map *map)
 
 				for_each_possible_cpu(cpu) {
 					bpf_obj_free_fields(map->record, per_cpu_ptr(pptr, cpu));
-					cond_resched();
+					cond_resched_tasks_rcu_qs();
 				}
 			}
 		} else {
-			for (i = 0; i < array->map.max_entries; i++)
+			for (i = 0; i < array->map.max_entries; i++) {
 				bpf_obj_free_fields(map->record, array_map_elem_ptr(array, i));
+				cond_resched_tasks_rcu_qs();
+			}
 		}
 	}
 
@@ -1098,7 +1100,7 @@ static void bpf_fd_array_map_clear(struct bpf_map *map, bool need_defer)
 
 	for (i = 0; i < array->map.max_entries; i++) {
 		__fd_array_map_delete_elem(map, &i, need_defer);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 }
 
diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 3117339da751..8b386cf3e4a0 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -174,7 +174,7 @@ static void htab_init_buckets(struct bpf_htab *htab)
 	for (i = 0; i < htab->n_buckets; i++) {
 		INIT_HLIST_NULLS_HEAD(&htab->buckets[i].head, i);
 		raw_res_spin_lock_init(&htab->buckets[i].raw_lock);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 }
 
@@ -339,7 +339,7 @@ static void htab_free_prealloced_internal_structs(struct bpf_htab *htab)
 		elem = get_htab_elem(htab, i);
 		bpf_map_free_internal_structs(&htab->map,
 					      htab_elem_value(elem, htab->map.key_size));
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 }
 
@@ -366,14 +366,14 @@ static void htab_free_prealloced_fields(struct bpf_htab *htab)
 
 			for_each_possible_cpu(cpu) {
 				bpf_obj_free_fields(htab->map.record, per_cpu_ptr(pptr, cpu));
-				cond_resched();
+				cond_resched_tasks_rcu_qs();
 			}
 		} else {
 			bpf_obj_free_fields(htab->map.record,
 					    htab_elem_value(elem, htab->map.key_size));
-			cond_resched();
+			cond_resched_tasks_rcu_qs();
 		}
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 }
 
@@ -390,7 +390,7 @@ static void htab_free_elems(struct bpf_htab *htab)
 		pptr = htab_elem_get_ptr(get_htab_elem(htab, i),
 					 htab->map.key_size);
 		free_percpu(pptr);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 free_elems:
 	bpf_map_area_free(htab->elems);
@@ -449,7 +449,7 @@ static int prealloc_init(struct bpf_htab *htab)
 			goto free_elems;
 		htab_elem_set_ptr(get_htab_elem(htab, i), htab->map.key_size,
 				  pptr);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 
 skip_percpu_elems:
@@ -1824,7 +1824,7 @@ static void delete_all_elements(struct bpf_htab *htab)
 			hlist_nulls_del_rcu(&l->hash_node);
 			htab_elem_free(htab, l);
 		}
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 }
 
@@ -1843,7 +1843,9 @@ static void htab_free_malloced_internal_structs(struct bpf_htab *htab)
 			bpf_map_free_internal_structs(&htab->map,
 						      htab_elem_value(l, htab->map.key_size));
 		}
-		cond_resched_rcu();
+		rcu_read_unlock();
+		cond_resched_tasks_rcu_qs();
+		rcu_read_lock();
 	}
 	rcu_read_unlock();
 }
@@ -2882,6 +2884,7 @@ static void fd_htab_map_free(struct bpf_map *map)
 
 			map->ops->map_fd_put_ptr(map, ptr, false);
 		}
+		cond_resched_tasks_rcu_qs();
 	}
 
 	htab_map_free(map);
-- 
2.56.1

