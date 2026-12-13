Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797202917;
	b=ohUOCRhrUGeB7EnyZT0hXR6II7lJ85b80xkmKaoQJgZ7rg+WSWO65MmEhBHgIUaFrKW/
	 2PVQh/47IO9KKqD+7g32naXaT02L6n+nmBZNA6K/ktspLvyG2q48DlmqkrMtNIbpiXJxR
	 87fSzZLA4tHsD7noNdugus6W+bsosxXOUAKrSrr8qMAn6+27DsP5viAy29YdHZJOHWhO8
	 zPodBheUZh8GkgOyN/WeOCCTRWSIRgkZaucAZ4H2Jjk4q9NiSPHhfOllOgBDNGq6T7kdn
	 Nw6YYlIE3eFeMU4e6N/vqnIIqe85nUrgY4NxPLnTLgyfIsJHPsMhCovJ3XOdsxKR+UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202917;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DPRB7eAXmiKE7pWtKmWYceYROPGSRhQmtiCdJ3KZrU8=;
	b=MpMry0lEUPu2JxDlb7cKMEnTkB0lx9bWp8/zBr8C5B+grytQlHZI05IDy4xWz/ftkViW
	 yeweNw/gTsfJXW/0Z1/FRvhIfZ/i+JTix4Hg7jBwwqVX5dyFSfx8kxck5cj9Orfy9OTKk
	 jx/PyPRUrKu60Gf7nvqHr38k6xXVbX1exmxt2DRCC8hpvydnBkgX81ejlvcfTmtRHNRsM
	 kbk5KEZ1vcH5a92ijCA5wiLl1UL25IJLyK67Qpm9344XcSFslfuVouTu7lQSfWnlDyqnZ
	 Aw1jjXIxvauJfJ/QfDoqGb4sTxpVN4f/z2qMhOMZmLhgl6uSBBGFaxbq3Yt/48zlZuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TggBzDMG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB07606A336;
	Sun, 13 Dec 2026 23:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TggBzDMG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797202917;
	b=lKOqaLLLafMO5uLvigWrFz6O2uRUWg2x+jXNvUIYmvuWbgbkYcVZSB+5vLbAzpPdM4kX
	 PRCVhwdV6QWTm83ruRziFYYwJU21ZeYT4PgBIKypjRj0V8LCPSxcEcl/xzkfWgkJhQD3C
	 3g8EXtgKZwbEHylRGJoNmTQlXGe3b5BmFW8cfEyGwx2c6n3zfJVIXmYNsWVSUWQjU9mha
	 +8yiGXjgXJPsxL8L8eS2fDCoepyZQD5GnDxWDoRkBvubvSXKJXpL9l0E6q/vb08+ERr38
	 NM1aN+tzlLdsgM7raIZ5Ey8UyrKBumeGm/cOQS0zXOqcT7wXbmW3XHebXCY5crjPBRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797202917;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DPRB7eAXmiKE7pWtKmWYceYROPGSRhQmtiCdJ3KZrU8=;
	b=QznOY8jy/dpUbA83JFpO0631Yb/aruiA2fRtdpBdl2xJwr/448dRTHfKphNSmk7mMJxO
	 R3hyVJeBE5TyHNslGnEzPhFon/yj2LFMQH6IwJ8opQR6l6IdxuY1pH53QxzYjdCtQAiyj
	 pUnMB8cVGugTT2qyGWVznkgnYedEMcEqPSUfUBvzY7rV/p5+mu3gPAKd+TOAomjAxYexL
	 d0xATRD2A6FGyZLGelqqAenx3MVXEWJMAOPxsX9QIKAmNdcM4kbgWXW5MEEXRbHr/MESJ
	 +JHFeNa2ml5onwFluwkOs9tsbFj6koCUUBQI8XCcx6F5Jz4YQ471R1O9ROHpy+YbCEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 505B51F01563;
	Sun, 13 Dec 2026 23:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202917;
	bh=DPRB7eAXmiKE7pWtKmWYceYROPGSRhQmtiCdJ3KZrU8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TggBzDMG/3EtrvPqDsc3hZY6eQlqGFKkiuHWpePOQhMARucVfwce+nYh/iLPMixak
	 ezUMLu1TAy5p5rpgg2q4kKenknLwTLovR7SpIKuWgeEN1lQ+IfU28dCphk5pioiPZK
	 EvJSrml3mybTDsJIqjQmvGufuxcapRlmpFSFR2loeTIkCYfHoJGSCmWb0eyDXyzvkZ
	 21V/33QDbaVcN+9OnLBnsI+VD1O6E18eyzIDmPlGQKgBpgVEaF0ms7Iy1RQhRhqCkX
	 IlWWxyhUQMft30rrwQAZMpSk2FJof5KJ5iiOuAwa3Iwvb+P2VjH2nosIrndqLqyEmu
	 EhNBhNJwUG9KA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF95B53768;
	Sun, 13 Dec 2026 23:01:55 +0000 (UTC)
From: Enzo Venturi via B4 Relay <devnull+rx.enzoventuri.com@kernel.org>
Date: Sun, 13 Dec 2026 17:59:49 -0500
Subject: [PATCH 2/4] mm/vmalloc: use shared shadow for sparse areas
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
Message-Id: <20261213-kasan-sparse-shadow-v1-2-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
 Alexander Potapenko <glider@google.com>, 
 Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
 Randy Dunlap <rdunlap@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Enzo Venturi <rx@enzoventuri.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8262; i=rx@enzoventuri.com;
 h=from:subject:message-id;
 bh=vfXY42GFHN44+67mzQ0uuj+4t4eljjs41T6B/RawwBo=;
 b=owGbwMvMwCUWa2A3rdeuehnjabUkhmx55SlyF45fUBMybbJZ7HI0YrdP9H4d/SulYdNr2s4f0
 Uzgqn/UMZGFQYyLwVJMkeXz90Vus//kT+pteaQEM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RgxcnAIw1TFVDP9DG3kyN+7be/DZ0mXxCg3sEbsf/H2qOEPFcPIqdpXSfDERhn/WKsJ3f53
 e+2G7xP/9OwJME4MuH6jy+PvmYJUk70ab6B3MAA==
X-Developer-Key: i=rx@enzoventuri.com; a=openpgp;
 fpr=6610CDB0C745DECA18C5BECAD65DC95183336518
X-Endpoint-Received: by B4 Relay for rx@enzoventuri.com/default with
 auth_id=1866
X-Original-From: Enzo Venturi <rx@enzoventuri.com>
Reply-To: rx@enzoventuri.com
Content-Transfer-Encoding: 7bit

From: Enzo Venturi <rx@enzoventuri.com>

Use reservation-private shared KASAN shadow pages for externally backed
VM_SPARSE reservations without adding a public vmalloc flag or modifying
existing sparse callers (BPF arenas and s390 ultravisor variable
storage).

Restrict eligibility to VM_SPARSE reservations that exclude VM_ALLOC,
VM_MAP, VM_IOREMAP, VM_DMA_COHERENT, VM_KASAN, VM_FLUSH_RESET_PERMS, and
VM_MAP_PUT_PAGES. Reservations that require per-subrange shadow updates
(such as VM_SPARSE | VM_ALLOC) retain ordinary writable shadow.

Track installed shared backing with an internal VMAP_KASAN_SHARED bit
(0x4) in vmap_area->flags, outside VMAP_FLAGS_MASK and below the encoded
vmap_node ID, published under vn->busy.lock so fallback to ordinary
shadow remains unambiguous across activation, removal, and purge. Reuse
struct vmap_area's state-dependent union without growing the object
(72 B object_size, 104 B slab_size, 39 objs_per_slab): subtree_max_size
in the free tree, vm in the busy tree, and kasan_shared_shadow on the
lazy and purge lists.

In remove_vm_area(), after unlinking va from the busy tree, store the
page returned by kasan_poison_vmalloc_shared() in
va->kasan_shared_shadow. In purge_vmap_node(), release that owner
reference inside the existing purge_list loop after
kasan_release_vmalloc_node() clears the alias PTEs and flushes shadow
TLBs.

On x86-64 Generic KASAN (page_owner=on), private leaf shadow per 4 GiB
BPF arena drops from 131,106 pages (512.1 MiB) to 2 pages (8 KiB).

Signed-off-by: Enzo Venturi <rx@enzoventuri.com>
---
 Documentation/dev-tools/kasan.rst | 19 ++++++++++++
 include/linux/vmalloc.h           | 15 +++++++---
 mm/vmalloc.c                      | 61 +++++++++++++++++++++++++++++++++++----
 3 files changed, 86 insertions(+), 9 deletions(-)

diff --git a/Documentation/dev-tools/kasan.rst b/Documentation/dev-tools/kasan.rst
index 4968b2aa6..d0d6dbbb6 100644
--- a/Documentation/dev-tools/kasan.rst
+++ b/Documentation/dev-tools/kasan.rst
@@ -461,6 +461,25 @@ This will require changes in arch-specific code.
 This allows ``VMAP_STACK`` support on x86 and can simplify support of
 architectures that do not have a fixed module region.
 
+Under Generic KASAN with ``CONFIG_KASAN_VMALLOC`` on architectures without
+aliasing data caches (``!cpu_dcache_is_aliasing()``), externally backed
+``VM_SPARSE`` reservations (excluding ``VM_ALLOC``, ``VM_MAP``, ``VM_IOREMAP``,
+``VM_DMA_COHERENT``, ``VM_KASAN``, ``VM_FLUSH_RESET_PERMS``, and
+``VM_MAP_PUT_PAGES``) may back the shadow-page-aligned interior of their
+requested range with a single reservation-private, reference-counted shadow
+page mapped read-only across all interior shadow PTEs. Unaligned boundaries,
+partial-granule tail redzones, and guard pages keep ordinary writable shadow
+and neighbor sharing.
+
+Because interior shadow PTEs alias one backing page, eligible ``VM_SPARSE``
+reservations must not perform independent per-subrange interior KASAN shadow
+updates; callers requiring mutable interior shadow (such as
+``VM_SPARSE | VM_ALLOC``) retain ordinary writable shadow. Activation and
+removal update the reservation-private page in place through its direct
+mapping without replacing shadow PTEs, and lazy vmap purge releases the
+reservation-owned reference after clearing the alias PTEs and flushing shadow
+TLBs.
+
 For developers
 --------------
 
diff --git a/include/linux/vmalloc.h b/include/linux/vmalloc.h
index 034a69377..5cd963c10 100644
--- a/include/linux/vmalloc.h
+++ b/include/linux/vmalloc.h
@@ -38,7 +38,12 @@ struct iov_iter;		/* in uio.h */
 #else
 #define VM_DEFER_KMEMLEAK	0
 #endif
-#define VM_SPARSE		0x00001000	/* sparse vm_area. not all pages are present. */
+/*
+ * sparse vm_area. not all pages are present. Externally backed VM_SPARSE
+ * reservations without VM_ALLOC may share one interior KASAN shadow page and
+ * must not perform per-subrange interior KASAN shadow updates.
+ */
+#define VM_SPARSE		0x00001000
 #define VM_REQUIRE_HUGE_VMAP	0x00002000	/* huge page mapping or nothing */
 
 /* bits [20..32] reserved for arch specific ioremap internals */
@@ -78,14 +83,16 @@ struct vmap_area {
 	struct list_head list;          /* address sorted list */
 
 	/*
-	 * The following two variables can be packed, because
-	 * a vmap_area object can be either:
+	 * The following variables can be packed, because a vmap_area object
+	 * can be in only one state at a time:
 	 *    1) in "free" tree (root is free_vmap_area_root)
-	 *    2) or "busy" tree (root is vmap_area_root)
+	 *    2) in "busy" tree (root is vn->busy.root)
+	 *    3) in "lazy" / "purge" list (vn->lazy / vn->purge_list)
 	 */
 	union {
 		unsigned long subtree_max_size; /* in "free" tree */
 		struct vm_struct *vm;           /* in "busy" tree */
+		struct page *kasan_shared_shadow; /* in "lazy" / "purge" list */
 	};
 	unsigned long flags; /* mark type of vm_map_ram area */
 };
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index a4c22c569..aef9cc992 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -1080,6 +1080,25 @@ va_size(struct vmap_area *va)
 	return (va->va_end - va->va_start);
 }
 
+#if defined(CONFIG_KASAN_GENERIC) && defined(CONFIG_KASAN_VMALLOC) && \
+	!defined(CONFIG_UML)
+/*
+ * Stored in the low byte of vmap_area->flags outside VMAP_FLAGS_MASK (0x3)
+ * and below the node ID encoded at bit BITS_PER_BYTE.
+ */
+#define VMAP_KASAN_SHARED	0x4
+#else
+#define VMAP_KASAN_SHARED	0
+#endif
+
+static inline bool vm_eligible_kasan_shared(const struct vm_struct *vm)
+{
+	return VMAP_KASAN_SHARED && vm && (vm->flags & VM_SPARSE) &&
+	       !(vm->flags & (VM_ALLOC | VM_MAP | VM_IOREMAP |
+			      VM_DMA_COHERENT | VM_KASAN |
+			      VM_FLUSH_RESET_PERMS | VM_MAP_PUT_PAGES));
+}
+
 static __always_inline unsigned long
 get_subtree_max_size(struct rb_node *node)
 {
@@ -2148,7 +2167,20 @@ static struct vmap_area *alloc_vmap_area(unsigned long size,
 	BUG_ON(va->va_start < vstart);
 	BUG_ON(va->va_end > vend);
 
-	ret = kasan_populate_vmalloc(addr, size, gfp_mask);
+	if (vm_eligible_kasan_shared(vm)) {
+		bool shared = false;
+
+		ret = kasan_populate_vmalloc_shared(addr, size,
+						    vm->requested_size,
+						    gfp_mask, &shared);
+		if (!ret && shared) {
+			spin_lock(&vn->busy.lock);
+			va->flags |= VMAP_KASAN_SHARED;
+			spin_unlock(&vn->busy.lock);
+		}
+	} else {
+		ret = kasan_populate_vmalloc(addr, size, gfp_mask);
+	}
 	if (ret) {
 		free_vmap_area(va);
 		return ERR_PTR(ret);
@@ -2339,6 +2371,13 @@ static void purge_vmap_node(struct work_struct *work)
 		unsigned long nr = va_size(va) >> PAGE_SHIFT;
 		unsigned int vn_id = decode_vn_id(va->flags);
 
+		if (va->flags & VMAP_KASAN_SHARED) {
+			if (va->kasan_shared_shadow)
+				__free_page(va->kasan_shared_shadow);
+			va->kasan_shared_shadow = NULL;
+			va->flags &= ~VMAP_KASAN_SHARED;
+		}
+
 		list_del_init(&va->list);
 
 		nr_purged_pages += nr;
@@ -3292,9 +3331,15 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	 * With hardware tag-based KASAN, marking is skipped for
 	 * non-VM_ALLOC mappings, see __kasan_unpoison_vmalloc().
 	 */
-	if (!(flags & VM_ALLOC))
-		area->addr = kasan_unpoison_vmalloc(area->addr, requested_size,
-						    KASAN_VMALLOC_PROT_NORMAL);
+	if (!(flags & VM_ALLOC)) {
+		if (va->flags & VMAP_KASAN_SHARED)
+			kasan_unpoison_vmalloc_shared(area->addr,
+						      requested_size);
+		else
+			area->addr = kasan_unpoison_vmalloc(area->addr,
+							    requested_size,
+							    KASAN_VMALLOC_PROT_NORMAL);
+	}
 
 	return area;
 }
@@ -3384,7 +3429,13 @@ struct vm_struct *remove_vm_area(const void *addr)
 	debug_check_no_locks_freed(vm->addr, get_vm_area_size(vm));
 	debug_check_no_obj_freed(vm->addr, get_vm_area_size(vm));
 	kasan_free_module_shadow(vm);
-	kasan_poison_vmalloc(vm->addr, get_vm_area_size(vm));
+	if (va->flags & VMAP_KASAN_SHARED)
+		va->kasan_shared_shadow =
+			kasan_poison_vmalloc_shared(vm->addr,
+						    get_vm_area_size(vm),
+						    vm->requested_size);
+	else
+		kasan_poison_vmalloc(vm->addr, get_vm_area_size(vm));
 
 	free_unmap_vmap_area(va);
 	return vm;

-- 
2.56.1


