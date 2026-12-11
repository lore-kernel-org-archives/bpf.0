Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991824;
	b=KkaNrCU0ekqFNVSybDOk8ZuNuljHLglDpQJlw+rA2WN9NFc5JlNZLxtQ0NLJHf5noZIT
	 ylX7l+h8BX3klOK35MkVy5BWhwbf+4zWygpFNOHynIN917QFgMPX4C6shldx/YKX4YFTw
	 FadvNO/vRn6RBgO54NQgSR9tSHHkoosNpJRcpy8j3A4ruUIAnbjCU6guFCvBbRPR9o2oG
	 GiObF47tn10Pzu3ayvCtM9IRZ0AgGkxYwHQNb7X9ChaV7ZModDDeACAJqt00IBTiQ62Qu
	 VYBupQCvb5dIxIRnLl/bM7rfqgHOVUhtGUrYR2aGuTgqCztplOnQ4W+6NbnxZHd1gxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NL/5oDlN1C+FAUZIUKJOkpRY7Pczeft6Al6Xvol550Y=;
	b=LOjGt+WsLy8Z0ljaN6VEdIk9Sk3OUJX83lQWKNwpAUlOvk5Xe1zFAFysdDsYVmlq/WuQ
	 kS6t9iduqYTMR+hTwEzBDmdHSKOBdvZG52R4iLHHp5PcblEr0jbsFaLmOVEmQL5ANW3+k
	 Hw8vdb27127WK1+ZkIZ8kPWTgqXyyQka0RtxGi4nFkCkxlRBFH768rq7psDzhZQJrLWL7
	 3CqOhjKl0S6iUs96XDhodqWgZ2IPYc3sojGtoIixsRTpmJRg/ksoseA8/z/b2XBsyagrX
	 97q54QBrOtgf3/Qye92yuv25/LhQT2q4s92w/72vG3aPe0+jr4RcgmmgNmQU1bG5khw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldO73GCN;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BE6606A331
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BE6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldO73GCN
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso346926a91.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991823; x=1797596623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NL/5oDlN1C+FAUZIUKJOkpRY7Pczeft6Al6Xvol550Y=;
        b=ldO73GCN74HAJIo4SL7Wu8wvj/oRLWyvG4VIHLy+ba3HH7SdV19lOkTM4cm74WdY/Y
         hl7OxRiO6+KkpJ2gvaJ5gK1V02GqGz8sIQ5GxD+3ZpoWjyUDZOL0uoLFiaehgRUFtk3D
         sb8QAI+hxEyJve7d78Lkd3lv/YvA2u5NOktW2w2sK5dbOfkASxNZhaiyXXkNxICVPYhk
         jb1nj62Slfw4rZ8Jl6bHns0qjnn/suKcYUu0KyKQCCfrKzaK96Y7x4x1FIqrsw4KDRk/
         zO4ozdNTL4OH6/We9FSLsd+8Xgf8ErwuoPs9syW3owJ/mkJ0f31IxaRA1ZPdDGE9ACr+
         EZ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991823; x=1797596623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NL/5oDlN1C+FAUZIUKJOkpRY7Pczeft6Al6Xvol550Y=;
        b=PzFknhWsZ+D9VEzr6hPD6vlemA4nEISyT08eYj/ada2gbPPNo7i7gQbrwGV6165RPF
         jG3h/MUAu2ugm2uKNXe1eILxmba1G0dQo9ectkWRLluUCKfS/uIOZO9s2zqo5kCOeT2q
         ZrubgvJdWRdBbtOG/WVqmttr14fvXPJQrYG997n8kPD8u2/iDF+IvoHXe1AVZOeFzDlv
         B79k8OC9hqvAf69QOleAX4WatBQ2n3v8v3OTLJepPM0I71J+eHfj/kxfhYLmX8b2bnGb
         FDtsaYuyl34uZ5LWHSRiGDEuJ4NCLV253fww/D3Cuhphzr/Jy6ECCqkCJ4xpi9FM5hpY
         EJnw==
X-Gm-Message-State: AB4q+uE66xUv7leQ48MEgzCb1efmiPqFgQTBdXgvq9mLJ4ZHOD5rN4Le
	QUbMZu9qiKA6DbpQ8AfVWhnZUKXubCMAUl/zdkUgQJMkSW0RAFYsjjsHMCm4UT35BKU=
X-Gm-Gg: AZFdTZeKs0EB7h+UURJJKNWS2PiavuJ+If4U9G0vJnuC9GrK08tqltdhtycGX5mdzJK
	52dXcRpR2uxsVD93UsZO/K+9rI1nO6x+GF1/4zZHB5JvCWnO22KtO15H4JqTGBQQ2+PYJ+P+//O
	4TPO2QytYkH/vsTQ3Gpzq1MMNRrRq8P/Gkpl0GH3E1HoF69nNo5eqPbaj/th3YDeXD6P9DRjvwi
	H+wlZqqxt5s2ML8w5fo4uBmy5iPfOuAyCZ/VuDBhgTe4lvwidOy7FR6gzQw5FA2rgviBb2O740F
	tRTEP//Hfp0c6JcE7KHRBPfqMIxi7e8dyL+9/VHO1vulc04MXy7CJDayi2MWg2GnC+VZLGSOVsa
	W+Sz52CZWCnFb3soCt69C4fnTQzbMqCl8Bera7QgeFjzN7cL1PMi/W7aCxbQjBDlHANJbxGl1nw
	o+t86EwNSTU8BcjCUu/ICMSENWlYhjj6MmppA5kyzQhbxoP27G9R0xBxQnYfKtkSiWMSiW/X7QX
	mfTeCugimlnh+Asv+ODuHcW0ji1/IJDb9fXW0Q4wv8TvfL1BYd3Fp0PMZf1HwJfygBKEBRgLz19
	oIRL7P7C5/o/2y9Xi3GOD8/WhzMMjVx83EwQKIYH5qWAEc0AFgM9JkzFXa0qWbUq98tHtDj/Zv/
	1QztbxZx1bwck8/Q39+K8lg==
X-Received: by 2002:a17:90b:568e:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b8c2f2757bmr882161a91.12.1796991823214;
        Fri, 11 Dec 2026 04:23:43 -0800 (PST)
Received: from shun159.localdomain (softbank126147000098.bbtec.net. [126.147.0.98])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm2103299a91.3.2026.12.11.04.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:23:42 -0800 (PST)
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
	riel@surriel.com,
	"Eishun KONDOH (shun159)" <dreamdiagnosis@gmail.com>
Subject: [PATCH bpf-next v4] bpf: Report RCU-tasks quiescent states in array and hash map alloc/free loops
Date: Fri, 11 Dec 2026 21:23:26 +0900
Message-ID: <20261211122326.3545814-1-dreamdiagnosis@gmail.com>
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
   both special field loops in array_map_free(),
   array_map_free_internal_structs() and bpf_fd_array_map_clear(). The
   non-per-CPU loop in array_map_free() and the one in
   array_map_free_internal_structs() had no resched point at all. Rik
   van Riel posted the bpf_fd_array_map_clear() change first [1], and it
   is folded in here.

 - hashtab.c: htab_init_buckets(), prealloc_init(), htab_free_elems(),
   htab_free_prealloced_fields(), htab_free_prealloced_internal_structs(),
   delete_all_elements(), fd_htab_map_free() (which had no resched point
   at all), htab_free_malloced_internal_structs() and
   rhtab_map_free_internal_structs().

   In htab_free_malloced_internal_structs(), cond_resched_rcu() is a
   no-op under PREEMPT_RCU, so it becomes rcu_read_unlock(),
   cond_resched_tasks_rcu_qs() and rcu_read_lock(). No element is
   referenced across buckets.

   rhtab_map_free_internal_structs() only left the walk when
   need_resched() was set, which a preemptible walker rarely sees: it
   is preempted as soon as the flag is set. It now also leaves the walk
   every 64 elements, and calls cond_resched_tasks_rcu_qs() there.
   Each rhashtable_walk_stop()/rhashtable_walk_start() pair takes
   ht->lock, so this is not done after every element.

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
v3 -> v4:
 - rhtab_map_free_internal_structs(): leave the walk every 64 elements
   or when need_resched() is set, not after every element, to avoid an
   ht->lock round trip per element (sashiko). need_resched() alone is
   not enough under PREEMPT, where the walker is preempted as soon as
   the flag is set, so the element counter is kept. close() of the last
   fd of an 8M-entry rhash map with a bpf_timer value takes 0.8-1.15 s
   before this patch, 2.7-3.0 s with v3 and 0.9-1.1 s with v4.

v2 -> v3:
 - array_map_free_internal_structs(): add cond_resched_tasks_rcu_qs() to
   the map_release_uref walk, which had no resched point (sashiko).
 - rhtab_map_free_internal_structs(): stop the walk and report a
   quiescent state after every element instead of only on
   need_resched(), which is rarely seen under PREEMPT.
 - List the whole-map loops that are left alone, and why.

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

Not changed:
 - rhtab_map_free() frees through rhashtable_free_and_destroy() in
   lib/rhashtable.c, outside these two files.
 - fd_array_map_free() only checks that every slot is NULL.
 - perf_event_fd_array_release() walks under rcu_read_lock(), and perf
   event arrays are usually sized to the number of CPUs.
 - bpf_for_each_array_elem() and bpf_for_each_hash_elem() are helpers
   called from BPF programs, not alloc/free paths.

v1: https://lore.kernel.org/bpf/20261210054909.2538182-1-dreamdiagnosis@gmail.com/
v2: https://lore.kernel.org/bpf/20261211071834.3327922-1-dreamdiagnosis@gmail.com/
v3: https://lore.kernel.org/bpf/20261211085720.3408761-1-dreamdiagnosis@gmail.com/

 kernel/bpf/arraymap.c | 16 ++++++++++------
 kernel/bpf/hashtab.c  | 32 +++++++++++++++++++++-----------
 2 files changed, 31 insertions(+), 17 deletions(-)

diff --git a/kernel/bpf/arraymap.c b/kernel/bpf/arraymap.c
index ff13a7449dd1..100aef6ce90f 100644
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
@@ -499,8 +499,10 @@ static void array_map_free_internal_structs(struct bpf_map *map)
 	if (!bpf_map_has_internal_structs(map))
 		return;
 
-	for (i = 0; i < array->map.max_entries; i++)
+	for (i = 0; i < array->map.max_entries; i++) {
 		bpf_map_free_internal_structs(map, array_map_elem_ptr(array, i));
+		cond_resched_tasks_rcu_qs();
+	}
 }
 
 /* Called when map->refcnt goes to zero, either from workqueue or from syscall */
@@ -517,12 +519,14 @@ static void array_map_free(struct bpf_map *map)
 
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
 
@@ -1098,7 +1102,7 @@ static void bpf_fd_array_map_clear(struct bpf_map *map, bool need_defer)
 
 	for (i = 0; i < array->map.max_entries; i++) {
 		__fd_array_map_delete_elem(map, &i, need_defer);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 }
 
diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 3117339da751..0a4f33faf807 100644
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
@@ -3351,11 +3354,18 @@ static int rhtab_map_check_btf(struct bpf_map *map, const struct btf *btf,
 			       round_up(map->key_size, 8));
 }
 
+/*
+ * Elements to process between quiescent states in the rhtab internal
+ * structs walk. Each stop/start pair takes ht->lock, so batch it.
+ */
+#define RHTAB_FREE_RESCHED_BATCH 64
+
 static void rhtab_map_free_internal_structs(struct bpf_map *map)
 {
 	struct bpf_rhtab *rhtab = container_of(map, struct bpf_rhtab, map);
 	struct rhashtable_iter iter;
 	struct rhtab_elem *elem;
+	unsigned int cnt = 0;
 
 	if (!bpf_map_has_internal_structs(map))
 		return;
@@ -3380,9 +3390,9 @@ static void rhtab_map_free_internal_structs(struct bpf_map *map)
 
 		bpf_map_free_internal_structs(map, rhtab_elem_value(elem, map->key_size));
 
-		if (need_resched()) { /* Avoid stalls on large maps */
+		if (need_resched() || !(++cnt % RHTAB_FREE_RESCHED_BATCH)) {
 			rhashtable_walk_stop(&iter);
-			cond_resched();
+			cond_resched_tasks_rcu_qs();
 			rhashtable_walk_start(&iter);
 		}
 	}
-- 
2.56.1

