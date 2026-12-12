Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797042070;
	b=kW2YRxN1GA67pfg5hCGBglwbIgsYsEUoQidMbIKjR43QARkRHrvfdeWi6oWLFcEYPnHr
	 rgmMgKWAHqKO/JDr9lauuIRdmJLr4oodgAR7j2QdnDpJdeBkDVKBYFTgNvHdXBBfSx6vE
	 wB7nKPxIuG4ALUkwRkyv2WT200hzUa5gfQVN1nqpElJnotq82ZaOLdu79+YOYK/muFXe8
	 FoRaYcw786DlXWq+CpulYBdpV0++fGzYBdpdUv4/wtBHFJs0rjgxXYOdaU7o2MI8bkYg/
	 LgDSkY7rrAs5cYOqzUElQAuc4C16tA6ib18y7yckMw4qbO3+Moyr5JYRwcNokUoOigg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042070;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=VFVOBZHHh8CS6kezw4djG4WPYw/oWRFtm7OMnLgBD7s=;
	b=TEaMXQ7GLEBDFuTNVaNV17y6nxlMX+T3FwAAwv/cubCRv8w+R9plDNIKgzvz8N8YqCKH
	 KAcjrYYe1Dq0x7IECwLs5GL7VwN/HrQcsRMQQC3T8D+ZXic5nCMP5xaTveVFxqPNFhs48
	 McQVeN0vMZUGg9W/6ZvRqLtFCI17tk07ADT1nCm9+JujnDJDk9p3Lpx8AXIQQFmJCfPWQ
	 TY75OgkZx7UZ4z+D8NuZE/A+CJ+mTU5dyd4dtwofPJFwKAqwH1agQwv30ZQIYOToj/D8r
	 xOMSk3p8bU1Rk7gHeA49OKg0kqsfmxtE6xlVEmUje+6TpPmTkKsZU/TsiYtmoTmMdsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxa2ZxbX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F22B606A32F;
	Sat, 12 Dec 2026 02:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxa2ZxbX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797042070;
	b=zUcHRaRktIsYfDElpQ324xqneEOa+iuCb/cSpqOrNd/wWq9IPQskJ215SmuYxBTnoEWa
	 PGDDV6hAQmMIlVSowyV7Q3WMOTZ4L0fji9iFp9ppth88UYGkkyGZ2LI9jP/g3jy1J4Bt8
	 wZ1ceHN+/qj3EHwW/zjkI3FDYhKx26Bhc4VpE2xdSts8L1zqTpmt8XKQewul/1v/heD2Y
	 18XGaqNPSwyekvpW9FYsMi9BkhZRCSG72enkzFDJnyHkfe34KcEnG5ED0OweUpkLf1oQr
	 Njn2Uszoo1jL0ljQckCxfAV3GG9h182smSHHGYFtr+XI/GUdn1ad1HqTSi0k5bgeN6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797042070;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=VFVOBZHHh8CS6kezw4djG4WPYw/oWRFtm7OMnLgBD7s=;
	b=A4mZeFsbUKMOBmGGymwiFNNXToWV3ghM4PFxFX0kRs6nBp4/nU2UlGjt1uYeVmIuBZW/
	 ZsK1U3j2bxJjQ3JnRnSto8pGnVj2sdF5aWhBQCIdJCOKl5a2FEj+zHNGo3ci6ZXceGDUe
	 TlZW36Y1n8aMM0WWJSXdLSJb0milpShNwiMHZBHwDtIf7hVK/8Xi5ICy9edzE1ehI8Pjz
	 SXnI/q2YAOC3S9UARbDb9imCqK+bY2o7M149JDcs7bNpKcc/TFRSOPf3RY7/OWntHBlLd
	 P+qS/jlcH4hFvWZeMDfb3c6QkHdwS4Vf0iO4loTQRybaggsd4dt+lCgmcx1RIbqFyrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8353F1F01565;
	Sat, 12 Dec 2026 02:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797042070;
	bh=VFVOBZHHh8CS6kezw4djG4WPYw/oWRFtm7OMnLgBD7s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fxa2ZxbX6J7+pPgRCpoMf3ajVdldNdMX3pN+f34J2Yb9m/AkT2qYrDDSRtiXRXbjQ
	 A+BJCAwvTRwDzvo3CifHe+XtHK5iXJOXSctOqrJkIMCglT/IAbQFOGGayF4lln/O/+
	 H7JyJnCzvxkkVApTcGam79x+8bldd8mPY6ZhS3lA4bcrt/bKqYEoVNGBWRGJ1jjT4h
	 Y01PsTOA+9Bb11sUm8JVB6vLe77IlbWVEQRr6gZ91TQe3K3G55DHacddJ1T9zREKKb
	 PjWJ8PKvIW+R60nm2ibrzMwm1PHjJ+SLAOvR8YK6FfKUxy64fkUpJJgojKj0j3M0Nu
	 ALxr5RuCsikwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E9A752BFC;
	Sat, 12 Dec 2026 02:21:09 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 02:19:48 +0000
Subject: [PATCH 6.18.y 2/2] bpf: Hold map BTF for the memory allocator
 destructor record
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-bpfjit-618-v1-2-7e65b6197763@certik.com>
References: <20261212-bpfjit-618-v1-0-7e65b6197763@certik.com>
In-Reply-To: <20261212-bpfjit-618-v1-0-7e65b6197763@certik.com>
To: stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 bpf@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797041986; l=5269;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=tT0svRUJL70AMcoNT/C8OeLyCcEa/VZ7PZSu3JqBLn0=;
 b=vfL/y47+3ZLzn2Q9E7stBBulTgEbkh4KUDx2u8Wl9OgHZi8JGFFHf2tWsp1QNimx7EiA3bK2p
 X6fz0+gC45+CDVtNd9LOXakDfQe2Pv5INTWL1XrJNl8D7qa9JLm6HA+
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Kumar Kartikeya Dwivedi <memxor@gmail.com>

commit ab39974240a0cff765f3bb9cce81d8001ffdb144 upstream.

bpf_ma_set_dtor() duplicates map->record so that the bpf_mem_alloc
destructor can release the special fields of hash and rhash map elements
once the allocator frees them for good. btf_record_dup() only acquires
references on kernel and module BTF. Fields whose types live in the map
BTF keep pointing into it: a kptr to a local type refers to map->btf,
and a list_head or rb_root field carries a value_rec owned by the struct
meta table of map->btf.

That borrowed state can outlive the map. When RCU callbacks are still in
flight, bpf_mem_alloc_destroy() copies the allocator and defers the final
drain, together with the destructor context, to a workqueue.
bpf_map_free() then frees map->record and drops the map's BTF reference
as soon as map_free() returns. Once the program that loaded the BTF is
gone as well, the BTF is freed while the worker still uses the
duplicate. The worker dereferences it through btf_is_kernel() and
btf_find_struct_meta() in bpf_obj_free_fields() when destroying elements
that were freed under RCU, and through btf_is_kernel() in
btf_record_free() when releasing the context itself:

  BUG: KASAN: slab-use-after-free in btf_is_kernel+0x19/0x30
  Read of size 1 at addr ffff88811505dce8 by task kworker/u16:2/50
  Workqueue: events_unbound free_mem_alloc_deferred
  Call Trace:
   btf_is_kernel+0x19/0x30
   btf_record_free+0xc7/0xf0
   htab_dtor_ctx_free+0x1a/0x30
   free_mem_alloc_no_barrier+0x39/0x230
   free_mem_alloc_deferred+0x2a/0x40
   process_scheduled_works+0x5ce/0x9d0
   worker_thread+0x42a/0x5e0
   kthread+0x1f5/0x230
   ret_from_fork+0x1dd/0x390
   ret_from_fork_asm+0x1a/0x30

  Allocated by task 358:
   __kmalloc_cache_noprof+0x287/0x510
   btf_new_fd+0xf7/0x3d0
   __sys_bpf+0x487/0x840

  Freed by task 0:
   kfree+0x186/0x560
   rcu_core+0x6f6/0xd40

Freeing a map that still holds more elements than the allocator's high
watermark is enough to get there, because the bulk free during teardown
queues the RCU callback that makes bpf_mem_alloc_destroy() defer.
Non-preallocated hash maps and resizable hash maps both register the
destructor and are affected alike.

Keep one reference on the map BTF in the destructor context. Every
non-kernel pointer in the duplicated record is either map->btf or memory
owned by it, so a single reference covers kptrs, list heads, and rb
roots, and mirrors what bpf_map_meta_alloc() does for the duplicated
record of an inner map. Release it only after the duplicated record has
been freed: the worker is preemptible and not in an RCU read-side
critical section, so dropping the last reference first would let the
BTF be freed while btf_record_free() still reads its fields.

Fixes: 1df97a7453ee ("bpf: Register dtor for freeing special fields")
Reported-by: Yuan Chen <chenyuan@kylinos.cn>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/20260901062845.1379760-3-chenyuan_fl@163.com
Link: https://patch.msgid.link/20260925064652.2261885-1-memxor@gmail.com
[ adapted to 6.18.y: use htab_set_dtor() and htab->map.btf ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.18.y names the helper htab_set_dtor() and reaches the BTF through
htab->map; the change is otherwise upstream's.

Tested on v6.18.67 under QEMU/KVM with KASAN; see the cover letter.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 kernel/bpf/hashtab.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 95e9a760a7be3..a1fa95fa3e90d 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -130,6 +130,7 @@ struct htab_elem {
 
 struct htab_btf_record {
 	struct btf_record *record;
+	struct btf *btf;
 	u32 key_size;
 };
 
@@ -507,8 +508,13 @@ static void htab_dtor_ctx_free(void *ctx)
 {
 	struct htab_btf_record *hrec = ctx;
 
+	/*
+	 * The duplicated record still points into the map BTF, so free it
+	 * before dropping the reference that keeps that BTF alive.
+	 */
 	btf_record_free(hrec->record);
-	kfree(ctx);
+	btf_put(hrec->btf);
+	kfree(hrec);
 }
 
 static int htab_set_dtor(const struct bpf_htab *htab, void (*dtor)(void *, void *))
@@ -532,6 +538,15 @@ static int htab_set_dtor(const struct bpf_htab *htab, void (*dtor)(void *, void
 		kfree(hrec);
 		return err;
 	}
+	/*
+	 * btf_record_dup() only acquires kernel and module BTF. Fields whose
+	 * types live in the map BTF keep pointing into it: kptrs to local
+	 * types refer to map->btf, and graph roots carry a value record owned
+	 * by its struct meta table. The context can outlive the map when the
+	 * allocator defers its teardown, so hold a reference of our own.
+	 */
+	hrec->btf = htab->map.btf;
+	btf_get(hrec->btf);
 	ma = htab_is_percpu(htab) ? &htab->pcpu_ma : &htab->ma;
 	/* Kinda sad, but cast away const-ness since we change ma->dtor. */
 	bpf_mem_alloc_set_dtor((struct bpf_mem_alloc *)ma, dtor, htab_dtor_ctx_free, hrec);

-- 
2.43.0


