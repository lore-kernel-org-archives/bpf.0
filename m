Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335949;
	b=LYnmTq5M+kWbn3C9ZIolWYoxDUecm7erEqi64Dr7ENdVHJxKMnBorHiMVJmUcS+FpG9D
	 lGKZjjHbD2txPnZlu730o6Ehvcgqda7zCTjql2Ibei8Tt/HsT0KDEQav34vejeVgFFgcL
	 NQ3AQtTpVdwihKtbuXUA8Un9RarC1fGZ/BcC+gJUGg1V7fMsFu1RMVefquwTycKCOOPj6
	 AFzdhEKbBslDtI8iO9ITr/lLRNpcN1m9V+3SgbAWqdZvLG9VE/09fHl2HJTW/bDELsU62
	 dzV3gbaxvl+Zh/YeYLFzMBpS8i0unRbV2MjAnhB7h7TtbFrpuS20G27OduNJezzQGEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iEJdETiMgaGIMJhuEj9eaZpZilUTMMt0qRHQ5uKYBNo=;
	b=doX/6TbaDVvSrXODNMWS70JJfvAMfVzbdPFmmrvD3KqX3wNzD3J+3uaxan9y34rqQpwW
	 xvRW+M5TzdsiR6SUFpKD21FfgaIlg/Ql8LvImAPk9Qm1L6js0vCBUCx34/se+wVT6vAsR
	 FsXuNqMkQKVGgtk4K+G0EI1cdMCW5B0geJwk2cOT9YrwE0qdrGRcFouYReWtx3TuPR7o1
	 oQ5AXekQmt6Pg41D2/0sHYccM/HHjFTSFuq65qEK9GcBvPaSGDzm2qmlkea+1T4WZ1uei
	 0lMnA9mP3MJAYoEJ405ukX8cl/C4JSmuiC1wCi2pcvgh5PDXSrwVaXFq46HYlTemyGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EFtXj+7w;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0F3606A690
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 01:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0F3606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EFtXj+7w
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so7725679eec.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 17:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335948; x=1798940748; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEJdETiMgaGIMJhuEj9eaZpZilUTMMt0qRHQ5uKYBNo=;
        b=EFtXj+7wialQJs473YkKj+7E979AD5vYxQs7K/9NILhpTlXHymvhZemI+ab7TuB7J4
         qDs+ouEJohdwZTFjuiG64fK3O43khBT9tg/GqgohDqNHmcQyojCNvLkIspM3H3rCAYAd
         K/VYl+pdZVMuDr/jT6hpiQinaA/APclCvcLyvfPUH5Lxc+R3KqozpPZJhcGdBSdw+NK7
         lTa0aiCW5b7f8POltloLwfrrApCBnjQsm/8tUoX0bEUM1FxmHP/n4MJCefhbB4ZTV5wI
         BQDKbIYkMddcZdU3BYyC5igU0EYjp0P3lmf66TBh5axD+P/MTvd5PmY1vz4AoluwtCqK
         Nn8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335948; x=1798940748;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEJdETiMgaGIMJhuEj9eaZpZilUTMMt0qRHQ5uKYBNo=;
        b=frJhAwoD+4laPOL1bCkC1uhZij7UcIoKdVVMdGhk2XVH9JbyJ8ajuWI8rHNFJdsyRm
         MR6ybZMntpqEvWhBzCrtRG0gohJOuU9bDZzk9ruzR5mLSo5Gg56dvUu+QgTOhUkpaZW1
         6tuoh1NJSTFIeHhLPvHyTWo0EUfFrKOayJC4uLQ0fMU1LDBG5UwI7Oc/LO29LVABygiG
         mnsR6hoag1indKDGZIjp2KTDLxdP0TXfPVk1vmux6eZKLacaiHlEoMc6N0+j8ms0mMK/
         iUCacAY3DXebUvVI3EKVM0fgm36rttE00OaxBR6h8oeWove289bd9EKiAFP4rHCVQjn8
         80aA==
X-Forwarded-Encrypted: i=1; AL+hErHsgweyzTjtO7JwZgT7Wk52EY0frpmxLqAN/ikZQevLAHamnA6AJVLMJvnXNfYqqug04ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9CrQIGkXQZri1xvJKc32ENCN0JOsxYc/wxBsv3zm8EgOC1geA
	ASlFMIVmrRChm7E1L2PqB43we3Gp9sgQr0S0DscGjmhsawtHQyRNePIUNze2U1wREjMTtgPpDRU
	AncfV1g==
X-Received: from dybmd47.prod.google.com ([2002:a05:7301:182f:b0:38a:cbf3:4d3b])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4349:b0:386:636f:c25e
 with SMTP id 5a478bee46e88-38b278ce674mr21306403eec.12.1798335947822; Sat, 26
 Dec 2026 17:45:47 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:32 -0800
In-Reply-To: <20261227014533.2705394-1-surenb@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261227014533.2705394-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227014533.2705394-6-surenb@google.com>
Subject: [PATCH v3 5/6] mm/vma: add end_addr parameter to trylock_next_vma()
 and lock_next_vma()
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add an exclusive end_addr parameter to trylock_next_vma() and
lock_next_vma() so callers scanning a bounded range [from_addr, end_addr)
do not acquire and immediately drop a VMA read lock on a VMA starting at
or past end_addr.

Return 0 with *locked_vma = NULL when from_addr >= end_addr, use
vma_find() instead of vma_next(), bound vma_rcu_iter_may_have_skipped()
to end_addr - 1, and return -EAGAIN if a concurrent modification leaves
the located slot or locked VMA starting at or past end_addr.

Update existing callers to pass ULONG_MAX for an unbounded search.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 fs/proc/task_mmu.c        |  4 +-
 include/linux/mmap_lock.h | 17 +++++----
 kernel/bpf/task_iter.c    |  2 +-
 mm/mmap_lock.c            | 80 +++++++++++++++++++++------------------
 4 files changed, 56 insertions(+), 47 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index f30b4835495e..43ee11e48e82 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -166,7 +166,7 @@ static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
 		return vma_next(&priv->iter);
 
 	unlock_ctx_vma(lock_ctx);
-	err = lock_next_vma(&priv->rvmi, last_pos, &vma);
+	err = lock_next_vma(&priv->rvmi, last_pos, ULONG_MAX, &vma);
 	if (err)
 		return ERR_PTR(err);
 
@@ -534,7 +534,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 	unlock_ctx_vma(lock_ctx);
 	rcu_read_lock();
 	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
-	err = lock_next_vma(&rvmi, addr, &vma);
+	err = lock_next_vma(&rvmi, addr, ULONG_MAX, &vma);
 	rcu_read_unlock();
 
 	if (!err) {
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index 7ec50d114505..efe8d9498771 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -545,19 +545,20 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
 }
 
 /*
- * Locks next vma pointed by the iterator. Confirms the locked vma has not
- * been modified and will retry under mmap_lock protection if modification
+ * Locks the first vma overlapping [from_addr, end_addr), where end_addr is
+ * exclusive (pass ULONG_MAX for no upper bound). Confirms the locked vma has
+ * not been modified and will retry under mmap_lock protection if modification
  * was detected. Should be called from read RCU section.
  * On success returns 0 and sets *locked_vma to the read-locked VMA, or NULL if
- * there are no more VMAs. On failure sets *locked_vma to NULL and returns
- * -EOPNOTSUPP on !CONFIG_MMU, -EINTR if the process was interrupted, or
- * -EOVERFLOW if the VMA has too many readers, in which case the caller may
- * fall back to using the mmap lock.
+ * there are no more VMAs in range (including when from_addr >= end_addr). On
+ * failure sets *locked_vma to NULL and returns -EOPNOTSUPP on !CONFIG_MMU,
+ * -EINTR if the process was interrupted, or -EOVERFLOW if the VMA has too many
+ * readers, in which case the caller may fall back to using the mmap lock.
  */
 int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
-		struct vm_area_struct **locked_vma);
+		unsigned long end_addr, struct vm_area_struct **locked_vma);
 int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
-		struct vm_area_struct **locked_vma);
+		unsigned long end_addr, struct vm_area_struct **locked_vma);
 
 /**
  * vma_rcu_iter_last_end() - End address of the VMA the iterator looked at last.
diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 111740bd4cfb..0ce830653b31 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -988,7 +988,7 @@ bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
 retry:
 	rcu_read_lock();
 	vma_rcu_iter_init(&rvmi, data->mm, &vmi, data->next_addr);
-	err = trylock_next_vma(&rvmi, data->next_addr, &vma);
+	err = trylock_next_vma(&rvmi, data->next_addr, ULONG_MAX, &vma);
 	rcu_read_unlock();
 
 	if (err) {
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index ccf6b7c83986..8b50c7bdcdad 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -414,7 +414,7 @@ struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
 
 static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
 		struct vma_iterator *vmi, unsigned long from_addr,
-		struct vm_area_struct **locked_vma)
+		unsigned long end_addr, struct vm_area_struct **locked_vma)
 {
 	struct vm_area_struct *vma;
 	int ret;
@@ -426,7 +426,7 @@ static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
 
 	/* Lookup the vma at the last position again under mmap_read_lock */
 	vma_iter_set(vmi, from_addr);
-	vma = vma_next(vmi);
+	vma = vma_find(vmi, end_addr);
 	if (vma) {
 		/* Very unlikely vma->vm_refcnt overflow case */
 		if (unlikely(!vma_start_read_locked(vma)))
@@ -465,11 +465,11 @@ static bool vma_rcu_iter_may_have_skipped(const struct vma_rcu_iter *rvmi,
 }
 
 static bool vma_outside_or_skipped(const struct vma_rcu_iter *rvmi,
-		unsigned long from_addr, unsigned long vma_start,
-		unsigned long vma_end)
+		unsigned long from_addr, unsigned long end_addr,
+		unsigned long vma_start, unsigned long vma_end)
 {
-	/* Verify the vma is not behind the last search position. */
-	if (unlikely(from_addr >= vma_end))
+	/* Verify the vma overlaps [from_addr, end_addr). */
+	if (unlikely(from_addr >= vma_end || vma_start >= end_addr))
 		return true;
 
 	/*
@@ -489,14 +489,17 @@ static bool vma_outside_or_skipped(const struct vma_rcu_iter *rvmi,
  * trylock_next_vma() - Read-lock the next VMA without falling back to
  * the mmap lock.
  * @rvmi: the RCU VMA iterator, see vma_rcu_iter_init()
- * @from_addr: the address to continue from, normally the end of the previously
- *             returned VMA
+ * @from_addr: the address to continue from (inclusive), normally the end of the
+ *             previously returned VMA
+ * @end_addr: upper bound of the search range (exclusive); pass %ULONG_MAX for
+ *            no upper bound
  * @locked_vma: output pointer for the read-locked VMA, or NULL if there are no
- *              more VMAs or on error
+ *              more VMAs in range or on error
  *
- * Finds the first VMA which ends above @from_addr and read-locks it, confirming
- * that no VMA between @from_addr and the returned one could have been missed
- * due to concurrent modification of the address space.
+ * Finds the first VMA overlapping [@from_addr, @end_addr) (ending above
+ * @from_addr and starting below @end_addr) and read-locks it, confirming that
+ * no VMA between @from_addr and the returned one could have been missed due to
+ * concurrent modification of the address space.
  *
  * Never sleeps and never takes the mmap lock, so it is usable where
  * lock_next_vma() is not. In exchange the caller has to deal with the
@@ -505,20 +508,21 @@ static bool vma_outside_or_skipped(const struct vma_rcu_iter *rvmi,
  * Context: The RCU read lock must be held.
  *
  * Return:
- * * %0 - On success; the read-locked VMA (or %NULL if there are no more VMAs)
- *   is stored via @locked_vma.
- * * %-EBUSY / %-EOVERFLOW - The next VMA is write-locked or has too many
- *   readers; %NULL is stored via @locked_vma and the iterator is left at that
- *   VMA, so the caller may skip it by continuing from vma_rcu_iter_last_end()
- *   (guaranteed to be greater than @from_addr).
- * * %-EAGAIN - The address space changed during the lookup (which could
- *   have missed a VMA or left the lookup at or behind @from_addr); %NULL
- *   is stored via @locked_vma and the caller should repeat the call.
+ * * %0 - On success; the read-locked VMA (or %NULL if there are no more VMAs
+ *   in [@from_addr, @end_addr), including when @from_addr >= @end_addr) is
+ *   stored via @locked_vma.
+ * * %-EBUSY / %-EOVERFLOW - The next VMA in range is write-locked or has too
+ *   many readers; %NULL is stored via @locked_vma and the iterator is left at
+ *   that VMA, so the caller may skip it by continuing from
+ *   vma_rcu_iter_last_end() (guaranteed to be greater than @from_addr).
+ * * %-EAGAIN - The address space changed during the lookup (which could have
+ *   missed a VMA or left the lookup outside [@from_addr, @end_addr)); %NULL is
+ *   stored via @locked_vma and the caller should repeat the call.
  * * %-EOPNOTSUPP - VMA locks are not available (!CONFIG_MMU); %NULL is stored
  *   via @locked_vma.
  */
 int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
-		struct vm_area_struct **locked_vma)
+		unsigned long end_addr, struct vm_area_struct **locked_vma)
 {
 	struct mm_struct *mm = rvmi->mm;
 	struct vma_iterator *vmi = rvmi->vmi;
@@ -529,16 +533,19 @@ int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
 	*locked_vma = NULL;
 	if (!IS_ENABLED(CONFIG_MMU))
 		return -EOPNOTSUPP;
+	if (unlikely(from_addr >= end_addr))
+		return 0;
 retry:
 	/* Only trust the iterator's position if the tree cannot have changed. */
 	if (vma_rcu_iter_maybe_changed(rvmi)) {
 		vma_iter_set(vmi, from_addr);
 		mmap_lock_speculate_try_begin(mm, &rvmi->mm_wr_seq);
 	}
-	vma = vma_next(vmi);
+	vma = vma_find(vmi, end_addr);
 	if (!vma) {
 		/* We are done if there is nothing left in the range. */
-		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
+		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr,
+						   end_addr - 1))
 			return 0;
 
 		return -EAGAIN;
@@ -559,22 +566,23 @@ int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
 
 		/*
 		 * Concurrent in-place maple tree updates can shift leaf pivots
-		 * downward without marking the node dead, so vma_next() may
-		 * land on a slot ending at or behind from_addr, and other
-		 * concurrent modifications can cause it to skip an earlier VMA.
-		 * Callers rely on vma_rcu_iter_last_end() to skip a VMA, so
-		 * returning err here could cause them to stall, rewind, or skip
-		 * an earlier VMA. Return -EAGAIN to have the caller retry from
-		 * from_addr.
+		 * without marking the node dead, so vma_find() may land on a
+		 * slot outside [from_addr, end_addr), and other concurrent
+		 * modifications can cause it to skip an earlier VMA. Callers
+		 * rely on vma_rcu_iter_last_end() to skip a VMA, so returning
+		 * err here could cause them to stall, rewind, skip an earlier
+		 * VMA, or report one past end_addr. Return -EAGAIN to have the
+		 * caller retry from from_addr.
 		 */
-		if (vma_outside_or_skipped(rvmi, from_addr, vma_iter_addr(vmi),
+		if (vma_outside_or_skipped(rvmi, from_addr, end_addr,
+					   vma_iter_addr(vmi),
 					   vma_rcu_iter_last_end(rvmi)))
 			return -EAGAIN;
 
 		return err;
 	}
 
-	if (vma_outside_or_skipped(rvmi, from_addr,
+	if (vma_outside_or_skipped(rvmi, from_addr, end_addr,
 				   vma->vm_start, vma->vm_end)) {
 		vma_end_read(vma);
 		return -EAGAIN;
@@ -585,19 +593,19 @@ int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
 }
 
 int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
-		struct vm_area_struct **locked_vma)
+		unsigned long end_addr, struct vm_area_struct **locked_vma)
 {
 	struct vma_iterator *vmi = rvmi->vmi;
 	int err;
 
-	err = trylock_next_vma(rvmi, from_addr, locked_vma);
+	err = trylock_next_vma(rvmi, from_addr, end_addr, locked_vma);
 	if (!err || err == -EOPNOTSUPP)
 		return err;
 
 	/* Wait for the writers to finish by taking the mmap lock. */
 	rcu_read_unlock();
 	err = lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr,
-					    locked_vma);
+					    end_addr, locked_vma);
 	rcu_read_lock();
 	/* Reinitialize the iterator after re-entering rcu read section */
 	vma_iter_set(vmi, *locked_vma ? (*locked_vma)->vm_end : from_addr);
-- 
2.98.0.rc2.307.g244b56dba8-goog

