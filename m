Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335943;
	b=hCmolZooiL/KKpzSw+lE2wdFxN7fvofuWcQAOaL+nYJVfEEFlgoKwHefV/yyTPy+bA6q
	 gc8ajeR5Tg6bcjAjQ7Zx/0Z0u2hSrYtIFi5clL2nbOfulSJHhmDpVeQ0bcitkwq8bLNcP
	 MtvmOolzXf5oJh4OvJa/lYSh2IEV4silTIHlRS8Wlvc86/hK87yNK5WNsYx8zXHCUtDUR
	 Qx5NxXkj56tMaevPOTkpll9+IsgB/1pg5elLbGpqB/Mto+MvQNAL1HPWeC5oCx2ByuUvB
	 +kBJ4JG36PPtaO/6CMA7Piaa/mmoXB4Iygw9sB5j8AqC0aNuPt6aDpnA2K6m8FXj+iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P95g2dqqRrt6NUKR0sJveG1UCFN1iyVVLtTIBT8iTWE=;
	b=kvu1D5n/1M96xXuTk5Stct22aFywlIplntkFNQgTiuqXn/8QfD/o74NY/QRpQwSO01rG
	 +4gNF/x+V5eWO2IWl+kZyU6wmOgIDPm7IPeDU4flzBlBsqTeVKGc8OBbsukt0sOXriWZf
	 vkeMEy4y6FhMveFwscglsInF71LFhWvS+lI1Kk6cWfBHE2W8Z1UgHCeYC0bsOsJqvo2lj
	 OIcScAH0b4tmUGg8H2YkfgGna7rWZwU+fWuLfb2FYpFokn3dqfO9bsFXbGVPXFpJ+lsva
	 E8oAXvXlUh5gqqXCH0eH9yntnzjpVPapbmXJLSGrkNxHkeYpaSe2sK1c2Xq063GtMzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k9tZxiUb;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B51606A338
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 01:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B51606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k9tZxiUb
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1d427c42a6cso1312373c88.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 17:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335942; x=1798940742; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P95g2dqqRrt6NUKR0sJveG1UCFN1iyVVLtTIBT8iTWE=;
        b=k9tZxiUbX8Zc3L1E1sLwwKWHCjc2ffUgz8cPtH8xpw9HsbAjvRVn+M1eZ5lG8jM+yO
         4KtOcHWbsnWgDN2Mm5+3DYFcZbKacTFRUSoRpBL6aKz7agOKvEJdYTrsLZtm1B1Aty3B
         LU+t553chaWwwMU7ioYc1KsBCymfNqZYgVuxqgRzxxQs4GVSMePCRhiMPxeT8/8dxG2l
         s16JL3WyDHnriBWyCgnXZaynZA1ywTkcsapLGjsXoyaMe4c9iRVhwY6HumOi1NX6QsVl
         LoXzRXmLO1U59btsCMPwT+lUabFrjuA8PFGKCOFU3G0UoyeiH+mMSlld2/TWlPkQDmfZ
         9CNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335942; x=1798940742;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P95g2dqqRrt6NUKR0sJveG1UCFN1iyVVLtTIBT8iTWE=;
        b=ECvtcTRRE42wEUMHgboYrKrAAz1dm/MnMtDZoLc9VU/CdLrs4n1Onr9IJNCEW3xQAk
         9IscD16J6UvMifx6ZFU9r3g3nj0TB6fmUgfA10vnZsRrrw6wrmpvyXN5EzFtThZ2Xx4/
         0JNbG51i9VeskdqSzea2kaBAHXCFuL5lwNORNjMZUg+OzQp5TuR0lMDBYNrYkntiJ/Pa
         4laNiZf8sqlhZu3RUyEAgR+LpSZFCqJEWCde1EO1lGRgvFMmzWNhl1TOSlAljQyO2hnc
         faFxvDIzclNoN3rJQoU65clmvs229HqPnZukUsZbdLNsAKpjmSvhwmYKIAzpONIMnkNW
         zWBA==
X-Forwarded-Encrypted: i=1; AL+hErEdKFqHMonucHdf/CvgIyTJGGMMV95ByugdLW0/hf9+fXuSfghgOCny3BdcsJd7HJp7l4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgbzqiPEml9PvuidiVZL9jQy0S/EDW6rFkc5dGD9tp8n7WEetX
	7A719Wd9lfEGuJ+R0KOkWN39rr5s9wi8rKzmtsteF/+ob0qMBXTjeudSxphs4szfLUf6ZJ8Pa9N
	JSlmRUw==
X-Received: from dldyr27-n1.prod.google.com ([2002:a05:701b:451b:10b0:1c6:431:4d81])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12
 with SMTP id a92af1059eb24-1c9b78e390emr15204283c88.24.1798335941304; Sat, 26
 Dec 2026 17:45:41 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:29 -0800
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
Message-ID: <20261227014533.2705394-3-surenb@google.com>
Subject: [PATCH v3 2/6] mm/vma: return distinct error codes from vma_start_read()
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

vma_start_read() takes a VMA pointer and returns that same pointer on
success, while reporting failure in two ways: ERR_PTR(-EAGAIN) if the VMA
got detached, in which case the lookup should be repeated, and NULL for
everything else. The latter lumps together a write-locked VMA, which is
worth waiting for by taking the mmap lock, and a vm_refcnt overflow,
which is not going to go away by retrying.

Change vma_start_read() to return an int instead of a VMA pointer: 0 on
success and a distinct negative error code for each failure:

  -EAGAIN     the VMA got detached, repeat the lookup;
  -EBUSY      the VMA is, or appears to be, write-locked;
  -EOVERFLOW  the VMA has too many readers.

Use -EOVERFLOW for the vm_refcnt overflow reported by lock_next_vma() too
and update its users in fs/proc/task_mmu.c accordingly.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 Documentation/mm/process_addrs.rst |  8 +++--
 fs/proc/task_mmu.c                 |  4 +--
 include/linux/mmap_lock.h          | 19 ++++------
 mm/mmap_lock.c                     | 56 ++++++++++++++++++++----------
 4 files changed, 50 insertions(+), 37 deletions(-)

diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
index 761c48bc85db..1210265cd517 100644
--- a/Documentation/mm/process_addrs.rst
+++ b/Documentation/mm/process_addrs.rst
@@ -801,9 +801,11 @@ reference counter and sequence numbers belonging to the containing
 :c:struct:`!struct mm_struct` and the VMA.
 
 Read locks are acquired via :c:func:`!vma_start_read`, which is an optimistic
-operation, i.e. it tries to acquire a read lock but returns false if it is
-unable to do so. At the end of the read operation, :c:func:`!vma_end_read` is
-called to release the VMA read lock.
+operation, i.e. it tries to acquire a read lock, returning 0 on success or a
+negative error code if it is unable to do so: ``-EAGAIN`` if the VMA got
+detached and the lookup should be repeated, ``-EBUSY`` if the VMA is
+write-locked, or ``-EOVERFLOW`` if there are too many readers. At the end of the
+read operation, :c:func:`!vma_end_read` is called to release the VMA read lock.
 
 Invoking :c:func:`!vma_start_read` requires that :c:func:`!rcu_read_lock` has
 been called first, establishing that we are in an RCU critical section upon VMA
diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index cfd677c078b9..87b9d3ee5210 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -219,7 +219,7 @@ static struct vm_area_struct *proc_get_vma(struct seq_file *m, loff_t *ppos)
 	/* Store previous position to be able to restart if needed */
 	priv->last_pos = *ppos;
 	if (IS_ERR(vma)) {
-		if (PTR_ERR(vma) == -EAGAIN && fallback_to_mmap_lock(priv, *ppos))
+		if (PTR_ERR(vma) == -EOVERFLOW && fallback_to_mmap_lock(priv, *ppos))
 			goto retry;
 
 		/* Advance to avoid spurious buggy seq warning in dmesg */
@@ -541,7 +541,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 		return vma;
 	}
 
-	if (PTR_ERR(vma) == -EAGAIN) {
+	if (PTR_ERR(vma) == -EOVERFLOW) {
 		/* Fallback to mmap_lock on vma->vm_refcnt overflow */
 		mmap_read_lock(mm);
 		vma = find_vma(mm, addr);
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index bada7a03ddf4..e42f391a8ab7 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -246,6 +246,8 @@ static inline void vma_refcount_put(struct vm_area_struct *vma)
  * VMA can't be detached while we are holding mmap lock, therefore in practice this
  * function can fail only when there are so many readers that vm_refcnt overflows.
  * The failure case is very unlikely and is already annotated as such internally.
+ *
+ * Returns true if the vma is now read-locked, false on vm_refcnt overflow.
  */
 static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int subclass)
 {
@@ -260,17 +262,7 @@ static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int
 	return true;
 }
 
-/*
- * Use only while holding mmap read lock which guarantees that vma lock is not
- * contended (nobody can concurrently write-lock the vma). vma_start_read() need
- * not be used in such cases, as the mmap lock already excludes VMA writers so
- * its sequence number checks are redundant.
- * This functionality is used to obtain vma read lock and drop the mmap read lock.
- *
- * VMA can't be detached while we are holding mmap lock, therefore in practice this
- * function can fail only when there are so many readers that vm_refcnt overflows.
- * The failure case is very unlikely and is already annotated as such internally.
- */
+/* See vma_start_read_locked_nested(). */
 static inline bool vma_start_read_locked(struct vm_area_struct *vma)
 {
 	return vma_start_read_locked_nested(vma, 0);
@@ -551,8 +543,9 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  * Locks next vma pointed by the iterator. Confirms the locked vma has not
  * been modified and will retry under mmap_lock protection if modification
  * was detected. Should be called from read RCU section.
- * Returns either a valid locked VMA, NULL if no more VMAs or -EINTR if the
- * process was interrupted.
+ * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if the
+ * process was interrupted or -EOVERFLOW if the VMA has too many readers, in
+ * which case the caller may fall back to using the mmap lock.
  */
 struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 				     unsigned long from_addr);
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index e2651ebfd689..785ebd909c18 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -217,13 +217,19 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
  * using mmap_lock. The function should never yield false unlocked result.
  * False locked result is possible if vma gets reused and attached to a
  * different mm before we lock it.
- * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
- * detached.
+ *
+ * Returns 0 on success (the vma is now read-locked), otherwise one of:
+ *
+ * -EAGAIN    - The vma got detached from under us. The caller should repeat
+ *              the lookup, it will find a different vma or none at all.
+ * -EBUSY     - The vma is write-locked. The caller may wait for the writer
+ *              by taking the mmap lock.
+ * -EOVERFLOW - There are too many readers. The caller may use the mmap lock
+ *              instead.
  *
  * The RCU read lock must be held by the caller.
  */
-static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
-					     struct vm_area_struct *vma)
+static int vma_start_read(struct mm_struct *mm, struct vm_area_struct *vma)
 {
 	unsigned int vma_seq;
 	unsigned int mm_seq;
@@ -241,7 +247,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	vma_seq = READ_ONCE(vma->vm_lock_seq);
 	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
 	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
-		return NULL;
+		return -EBUSY;
 
 	/*
 	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
@@ -253,8 +259,14 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	 */
 	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
 							      VM_REFCNT_LIMIT))) {
-		/* return EAGAIN if vma got detached from under us */
-		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
+		/* The vma got detached from under us. */
+		if (!oldcnt)
+			return -EAGAIN;
+		/* A writer is excluding readers. */
+		if (oldcnt & VM_REFCNT_EXCLUDE_READERS_FLAG)
+			return -EBUSY;
+		/* Too many readers. */
+		return -EOVERFLOW;
 	}
 
 	__vma_lockdep_acquire_read(vma);
@@ -284,10 +296,10 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
 	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
 		vma_refcount_put(vma);
-		return NULL;
+		return -EBUSY;
 	}
 
-	return vma;
+	return 0;
 err_unstable:
 	/*
 	 * If vma got attached to another mm from under us, that mm is not
@@ -301,7 +313,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	vma_refcount_put(vma);
 	mmdrop_async(other_mm);
 
-	return NULL;
+	return -EBUSY;
 }
 
 /*
@@ -314,6 +326,7 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 {
 	MA_STATE(mas, &mm->mm_mt, address, address);
 	struct vm_area_struct *vma;
+	int err;
 
 	if (!IS_ENABLED(CONFIG_MMU))
 		return NULL;
@@ -322,19 +335,22 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 	rcu_read_lock();
 	vma = mas_walk(&mas);
 	if (vma)
-		vma = vma_start_read(mm, vma);
+		err = vma_start_read(mm, vma);
 	rcu_read_unlock();
 
-	if (IS_ERR_OR_NULL(vma)) {
+	if (!vma)
+		goto inval;
+
+	if (err) {
 		/* Check if the VMA got isolated after we found it */
-		if (PTR_ERR(vma) == -EAGAIN) {
+		if (err == -EAGAIN) {
 			count_vm_vma_lock_event(VMA_LOCK_MISS);
 			/* The area was replaced with another one */
 			mas_set(&mas, address);
 			goto retry;
 		}
 
-		/* No VMA at this address, or we failed to lock it */
+		/* Failed to lock the VMA */
 		goto inval;
 	}
 
@@ -410,7 +426,7 @@ static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm
 	if (vma) {
 		/* Very unlikely vma->vm_refcnt overflow case */
 		if (unlikely(!vma_start_read_locked(vma)))
-			vma = ERR_PTR(-EAGAIN);
+			vma = ERR_PTR(-EOVERFLOW);
 	}
 
 	mmap_read_unlock(mm);
@@ -448,6 +464,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	struct mm_struct *mm = rvmi->mm;
 	struct vma_iterator *vmi = rvmi->vmi;
 	struct vm_area_struct *vma;
+	int err;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
 retry:
@@ -465,19 +482,20 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 		goto fallback;
 	}
 
-	vma = vma_start_read(mm, vma);
-	if (IS_ERR_OR_NULL(vma)) {
+	err = vma_start_read(mm, vma);
+	if (err) {
 		/*
 		 * Retry immediately if the vma gets detached from under us.
 		 * Infinite loop should not happen because the vma we find will
 		 * have to be constantly knocked out from under us.
 		 */
-		if (PTR_ERR(vma) == -EAGAIN) {
+		if (err == -EAGAIN) {
 			/* reset to search from the last address */
 			vma_iter_set(vmi, from_addr);
 			goto retry;
 		}
 
+		vma = NULL;
 		goto fallback;
 	}
 
@@ -499,7 +517,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 
 fallback:
 	rcu_read_unlock();
-	if (!IS_ERR_OR_NULL(vma))
+	if (vma)
 		vma_end_read(vma);
 	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
 	rcu_read_lock();
-- 
2.98.0.rc2.307.g244b56dba8-goog

