Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523106;
	b=VKkuZfK4xC6cdYjR1b83+aYxEvY2jcK1tn3PpbwKgnMKjmcxgo6260Hv0NOidZrK0Hmi
	 I9HBA5aRlBMT2rcnBtiK8/qTou7jHcp2DrEjnE4fIp4fneKtonhff5aXjyQoJ2W3TecnP
	 Zvz5q2yws/sWfQGZuSZ0263HfMuwX+WM81bpTZQ6455jhvX4/DQ6LGvg94fKclM0m2CB/
	 njzzLtdDaznIFnzpd/R57DIKKMpXZh65ya3BffBRfdI1rpZg8hS+50NeQtGgjgew5FXpv
	 0oDit022CoOGLVXHSLtQ/xdNYQ7j+1UW2lbkmBj4p/eWB62QluJz6ImWbRwZquEGE3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OAcLHtwJeufk67EJU77WSNlUNZEc9sJzGv5C7cawtJk=;
	b=NlSoeTmEEhEn40+V/qRyR++dvjXWsnOKSXcQeu3PT/5DMf6gcKES3OYNl33OBZ/J2nsG
	 RECLEwpvjbe/iIDkwsCca0RQTvsuJizBIXo13IQI9eAJwqCxyN6jZ5e8obhphdBNZ3m4t
	 L9zdrrOdsDj6QY5jbmhRbR7V3FHzZKJT/Mx53uoDU9oorRlhNt+tjhX7Y5GMex8XS+SAW
	 o8V0Edj1iHX++oHmN4cEwq3hAlrmUtOGOYGpjJU8notylbbnIAaBGE2zh6eF7lhMwQem/
	 MPR0njSW98U8ETWckp4RSHBCVDk235N4bGAZqHyFqjmnijXKdpE2JNgPWj/hAyhmtSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oOSQYzOA;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD40606A32D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD40606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oOSQYzOA
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b77be1cc6dso971065c88.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 07:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523105; x=1798127905; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAcLHtwJeufk67EJU77WSNlUNZEc9sJzGv5C7cawtJk=;
        b=oOSQYzOA3Hux/nmIOY5Y93F0KVSmc+CLxcwmndeEwQ8taXvmbDF8GAauQqH8srlhfo
         Ld/9AZddTKJ0os6LtMF7EeCO9AZI7qFQ4DzWYejnEM4vX/+So8LQf3yLqak/OmqAAhR5
         Xoi3UAkpCCDj/4HSVgOo6ZyaL6CY3oLsZquF7KHm6iYkHqha4ly+CPJYR15R5AhE//EN
         nQgOOQ7YYxaqXIJsCRQR5uSnLN6gKR7FG7VMf3lJmfMHF8+TlY0Gs9rP31n7BOEigejA
         gZtFcE2hzRmQ/d9KoYZDz12rfPOevKO4t/IoeNOalHX409bbanCq5bVg4G0zLMQyCn0N
         aZ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523105; x=1798127905;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAcLHtwJeufk67EJU77WSNlUNZEc9sJzGv5C7cawtJk=;
        b=Nl+PPrnN30QFXl5laULfQ4j91jj1nGCu+TU/gEXqujHBpLf5hTWXMfFNHaxkhCX5Jh
         SG0QGuSIcnulgj9LrwqmaJyzw5ZmSWLt8rDmMdKsUrq9uJPk97ddJAGjZIBdwtODgugn
         LIm2ialXIdBjt/9ApoZqGtdcI38fnzow/4mw1rj8gQf0CMaEbBaiuBbNiXZ/6meoDe17
         7TB4Sap8baLLh6AUxBx0TSj3QiwOSCHgE6XpMW3ZzG+UCb94XBF8czYx+WhoEmt9HXJ3
         MaQNVdqZ74pEVSy3bUVt6Q2NK4rHzhngG8SIq9iBz33j9U1xgOr5XoIKBW9hsh22NuEJ
         G1Qw==
X-Forwarded-Encrypted: i=1; AL+hErGGYZMxlI+stInYHOSZgfcfZSSVqtGSSruASPpWwQ8UFTJWD29FVWFTGQmtPVpjUn0DtAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1F2+PN6mzJvTFNZtJUULVPxg0eyBFGt84xtEsX9/0zyBvgsMp
	1p+CoqhJE1LqxKtsFzIa+lvTsoYOJuZ3AsCnK8q332kmkSu15BhANmOv+nCaxO86vX5GP9ziqLr
	lbUPUEw==
X-Received: from dlbrx10.prod.google.com ([2002:a05:7022:170a:b0:1b6:23cb:ef51])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:8145:20b0:1b5:1c22:6fea
 with SMTP id a92af1059eb24-1bbffe32485mr2156177c88.0.1797523104264; Thu, 17
 Dec 2026 07:58:24 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:55 -0800
In-Reply-To: <20261217155756.3506853-1-surenb@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-5-surenb@google.com>
Subject: [PATCH v2 4/5] mm/vma: add trylock_next_vma() for iterating without mmap_lock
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
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"

The BPF task_vma iterator cannot use lock_next_vma() because it can
be called from contexts which must not sleep and which might have
interrupted a holder of the mmap lock, so it cannot fall back to that
lock.

bpf_iter_task_vma_find_next() therefore reimplements the lookup without
the fallback, by walking the VMA tree under RCU, remembering the bounds of
the VMA it found and then looking it up again by address with
lock_vma_under_rcu(). It reads vm_start and vm_end of a VMA it does not
hold a lock on, has to step by PAGE_SIZE when those turn out to be stale,
and has none of the checks lock_next_vma() performs to avoid missing
VMAs when the address space is modified concurrently.

Provide trylock_next_vma(), which is lock_next_vma() without
the fallback. It never drops the RCU read lock. To avoid ERR_PTR()
returns, have both trylock_next_vma() and lock_next_vma() return an int
error code (0 on success) and pass the read-locked VMA back via an output
parameter (updating lock_next_vma() callers in fs/proc/task_mmu.c).
Where lock_next_vma() would take the mmap lock, trylock_next_vma()
returns an error instead:
- -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
  iterator left at that VMA so that the caller can skip it using the
  new vma_rcu_iter_last_end();
- -EAGAIN if the VMA tree changed during the lookup and it should be
  repeated;
- -EOPNOTSUPP if VMA locks are not available (!CONFIG_MMU).

lock_next_vma() is now a wrapper around it which adds the mmap lock
fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
is now called before the RCU read lock is dropped when falling back,
rather than after. This is safe, vma_start_read() does the same
(calls vma_refcount_put()) on its own error paths.

Convert the BPF task_vma iterator. It keeps its policy of skipping VMAs
it cannot lock, but now takes the end of the skipped VMA from the VMA
tree instead of from the unlocked VMA, and retries the lookup instead of
returning a VMA when one might have been missed.

Chuanhua Han timed the lookup and locking in bpf_iter_task_vma_find_next()
before and after this patch with a debugfs benchmark over a task with
one-page VMAs (the worst case), running both versions back to back in one
kernel. On an Intel Core i7-14700 (turbo on, pinned to a P-core), median
of 24 runs over 8 boots [min-max]:

  VMAs   before               after                change
  50023  3736 us [3719-3788]  2176 us [2157-2210]  -42%
   5023   344 us [342-346]     199 us [197-200]    -42%
    523    31 us [30-31]        17 us [17-18]      -45%

With turbo off, the change is -41% to -44%. BPF task_vma selftests pass.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>
Tested-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 fs/proc/task_mmu.c        |  22 +++++----
 include/linux/mmap_lock.h |  29 ++++++++---
 kernel/bpf/task_iter.c    |  57 ++++++++++------------
 mm/mmap_lock.c            | 100 ++++++++++++++++++++++++++++----------
 4 files changed, 137 insertions(+), 71 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index c7394f80157e..023868625acd 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -160,14 +160,17 @@ static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
 {
 	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
 	struct vm_area_struct *vma;
+	int err;
 
 	if (lock_ctx->mmap_locked)
 		return vma_next(&priv->iter);
 
 	unlock_ctx_vma(lock_ctx);
-	vma = lock_next_vma(&priv->rvmi, last_pos);
-	if (!IS_ERR_OR_NULL(vma))
-		lock_ctx->locked_vma = vma;
+	err = lock_next_vma(&priv->rvmi, last_pos, &vma);
+	if (err)
+		return ERR_PTR(err);
+
+	lock_ctx->locked_vma = vma;
 
 	return vma;
 }
@@ -522,6 +525,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 	struct vm_area_struct *vma;
 	struct vma_iterator vmi;
 	struct vma_rcu_iter rvmi;
+	int err;
 
 	if (lock_ctx->mmap_locked)
 		return find_vma(mm, addr);
@@ -530,25 +534,23 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 	unlock_ctx_vma(lock_ctx);
 	rcu_read_lock();
 	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
-	vma = lock_next_vma(&rvmi, addr);
+	err = lock_next_vma(&rvmi, addr, &vma);
 	rcu_read_unlock();
 
-	if (!vma)
-		return NULL;
-
-	if (!IS_ERR(vma)) {
+	if (!err) {
 		lock_ctx->locked_vma = vma;
 		return vma;
 	}
 
-	if (PTR_ERR(vma) == -EOVERFLOW) {
+	if (err == -EOVERFLOW) {
 		/* Fallback to mmap_lock on vma->vm_refcnt overflow */
 		mmap_read_lock(mm);
 		vma = find_vma(mm, addr);
 		lock_ctx->mmap_locked = true;
+		return vma;
 	}
 
-	return vma;
+	return ERR_PTR(err);
 }
 
 static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *lock_ctx,
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index 8013e3d6dfa4..bd08f0924735 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -548,13 +548,30 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  * Locks next vma pointed by the iterator. Confirms the locked vma has not
  * been modified and will retry under mmap_lock protection if modification
  * was detected. Should be called from read RCU section.
- * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUPP on
- * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if the VMA
- * has too many readers, in which case the caller may fall back to using the
- * mmap lock.
+ * On success returns 0 and sets *locked_vma to the read-locked VMA, or NULL if
+ * there are no more VMAs. On failure sets *locked_vma to NULL and returns
+ * -EOPNOTSUPP on !CONFIG_MMU, -EINTR if the process was interrupted, or
+ * -EOVERFLOW if the VMA has too many readers, in which case the caller may
+ * fall back to using the mmap lock.
  */
-struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
-				     unsigned long from_addr);
+int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		  struct vm_area_struct **locked_vma);
+int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		     struct vm_area_struct **locked_vma);
+
+/**
+ * vma_rcu_iter_last_end() - End address of the VMA the iterator looked at last.
+ * @rvmi: The RCU VMA iterator.
+ *
+ * Meant for skipping a VMA which trylock_next_vma() could not lock.
+ *
+ * Return: The end of the range occupied by the last visited VMA.
+ */
+static inline unsigned long
+vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
+{
+	return rvmi->vmi->mas.last + 1;
+}
 
 static inline void vma_assert_can_modify(struct vm_area_struct *vma)
 {
diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10b..736d9b630fb5 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -944,47 +944,44 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
 /*
  * Find and lock the next VMA at or after data->next_addr.
  *
- * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
- * containing a given address but cannot iterate. An RCU-protected
- * maple tree walk with vma_next() (mas_find) is needed first to locate
- * the next VMA's vm_start across any gap.
+ * This can be called from contexts which cannot sleep and which might have
+ * interrupted a holder of the mmap lock, so use trylock_next_vma() and deal
+ * with its failures here:
  *
- * Between the RCU walk and the lock, the VMA may be removed, shrunk,
- * or write-locked. On failure, advance past it using vm_end from the
- * RCU walk. SLAB_TYPESAFE_BY_RCU can make vm_end stale, so fall back
- * to PAGE_SIZE advancement to guarantee forward progress.
+ * - If the address space changed under the lookup (-EAGAIN), look again. This
+ *   only repeats for as long as VMAs in the range keep changing.
+ *
+ * - If the VMA cannot be locked because it is write-locked or has too many
+ *   readers, we cannot wait for it, so skip it. The end of the VMA is taken
+ *   from the VMA tree rather than from the VMA itself, which is not stable
+ *   without the lock, and is always above next_addr, so this is guaranteed to
+ *   make forward progress.
+ *
+ * - If VMA locks are not supported (!CONFIG_MMU), stop iterating and return
+ *   NULL.
  */
 static struct vm_area_struct *
 bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
 {
 	struct vm_area_struct *vma;
+	struct vma_rcu_iter rvmi;
 	struct vma_iterator vmi;
-	unsigned long start, end;
+	int err;
 
 retry:
 	rcu_read_lock();
-	vma_iter_init(&vmi, data->mm, data->next_addr);
-	vma = vma_next(&vmi);
-	if (!vma) {
-		rcu_read_unlock();
-		return NULL;
-	}
-	start = vma->vm_start;
-	end = vma->vm_end;
+	vma_rcu_iter_init(&rvmi, data->mm, &vmi, data->next_addr);
+	err = trylock_next_vma(&rvmi, data->next_addr, &vma);
 	rcu_read_unlock();
 
-	vma = lock_vma_under_rcu(data->mm, start);
-	if (!vma) {
-		if (end <= data->next_addr)
-			data->next_addr += PAGE_SIZE;
-		else
-			data->next_addr = end;
-		goto retry;
-	}
+	if (err) {
+		if (err == -EOPNOTSUPP)
+			return NULL;
+
+		/* Skip the VMA if it can't be locked. */
+		if (err != -EAGAIN)
+			data->next_addr = vma_rcu_iter_last_end(&rvmi);
 
-	if (unlikely(vma->vm_end <= data->next_addr)) {
-		data->next_addr += PAGE_SIZE;
-		vma_end_read(vma);
 		goto retry;
 	}
 
@@ -1020,8 +1017,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_vma_next(struct bpf_iter_task_v
 	/*
 	 * The verifier only trusts vm_mm and vm_file (see
 	 * BTF_TYPE_SAFE_TRUSTED_OR_NULL in verifier.c). Take a reference
-	 * on vm_file; vm_mm is already correct because lock_vma_under_rcu()
-	 * verifies vma->vm_mm == mm. All other pointers are untrusted by
+	 * on vm_file; vm_mm is already correct because taking the VMA read
+	 * lock verifies vma->vm_mm == mm. All other pointers are untrusted by
 	 * the verifier and left as-is.
 	 */
 	if (snap->vm_file)
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index af0f46fa7af3..84e2fcbfae9b 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -412,16 +412,18 @@ struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
 	return vma;
 }
 
-static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm,
-							    struct vma_iterator *vmi,
-							    unsigned long from_addr)
+static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
+					 struct vma_iterator *vmi,
+					 unsigned long from_addr,
+					 struct vm_area_struct **locked_vma)
 {
 	struct vm_area_struct *vma;
 	int ret;
 
+	*locked_vma = NULL;
 	ret = mmap_read_lock_killable(mm);
 	if (ret)
-		return ERR_PTR(ret);
+		return ret;
 
 	/* Lookup the vma at the last position again under mmap_read_lock */
 	vma_iter_set(vmi, from_addr);
@@ -429,12 +431,14 @@ static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm
 	if (vma) {
 		/* Very unlikely vma->vm_refcnt overflow case */
 		if (unlikely(!vma_start_read_locked(vma)))
-			vma = ERR_PTR(-EOVERFLOW);
+			ret = -EOVERFLOW;
+		else
+			*locked_vma = vma;
 	}
 
 	mmap_read_unlock(mm);
 
-	return vma;
+	return ret;
 }
 
 /* Is there no VMA in [start, last]? */
@@ -461,8 +465,39 @@ static bool vma_rcu_iter_may_have_skipped(const struct vma_rcu_iter *rvmi,
 	       !vma_range_is_empty(rvmi->mm, from, to);
 }
 
-struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
-				     unsigned long from_addr)
+/**
+ * trylock_next_vma() - Read-lock the next VMA without falling back to
+ * the mmap lock.
+ * @rvmi: the RCU VMA iterator, see vma_rcu_iter_init()
+ * @from_addr: the address to continue from, normally the end of the previously
+ *             returned VMA
+ * @locked_vma: output pointer for the read-locked VMA, or NULL if there are no
+ *              more VMAs or on error
+ *
+ * Finds the first VMA which ends above @from_addr and read-locks it, confirming
+ * that no VMA between @from_addr and the returned one could have been missed
+ * due to concurrent modification of the address space.
+ *
+ * Never sleeps and never takes the mmap lock, so it is usable where
+ * lock_next_vma() is not. In exchange the caller has to deal with the
+ * cases which that function resolves by taking the mmap lock.
+ *
+ * Context: The RCU read lock must be held.
+ *
+ * Return:
+ * * %0 - On success; the read-locked VMA (or %NULL if there are no more VMAs)
+ *   is stored via @locked_vma.
+ * * %-EBUSY / %-EOVERFLOW - The next VMA is write-locked or has too many
+ *   readers; %NULL is stored via @locked_vma and the iterator is left at that
+ *   VMA, so the caller may skip it by continuing from vma_rcu_iter_last_end().
+ * * %-EAGAIN - The address space changed during the lookup in a way which
+ *   could have made it miss a VMA; %NULL is stored via @locked_vma and the
+ *   caller should repeat the call.
+ * * %-EOPNOTSUPP - VMA locks are not available (!CONFIG_MMU); %NULL is stored
+ *   via @locked_vma.
+ */
+int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		     struct vm_area_struct **locked_vma)
 {
 	struct mm_struct *mm = rvmi->mm;
 	struct vma_iterator *vmi = rvmi->vmi;
@@ -470,8 +505,9 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	int err;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
+	*locked_vma = NULL;
 	if (!IS_ENABLED(CONFIG_MMU))
-		return ERR_PTR(-EOPNOTSUPP);
+		return -EOPNOTSUPP;
 retry:
 	/* Only trust the iterator's position if the tree cannot have changed. */
 	if (vma_rcu_iter_maybe_changed(rvmi)) {
@@ -480,11 +516,11 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	}
 	vma = vma_next(vmi);
 	if (!vma) {
-		/* No reason to fallback if nothing left in range. */
+		/* We are done if there is nothing left in the range. */
 		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
-			return NULL;
+			return 0;
 
-		goto fallback;
+		return -EAGAIN;
 	}
 
 	err = vma_start_read(mm, vma);
@@ -500,13 +536,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 			goto retry;
 		}
 
-		vma = NULL;
-		goto fallback;
+		return err;
 	}
 
 	/* Verify the vma is not behind the last search position. */
-	if (unlikely(from_addr >= vma->vm_end))
-		goto fallback;
+	if (unlikely(from_addr >= vma->vm_end)) {
+		vma_end_read(vma);
+		return -EAGAIN;
+	}
 
 	/*
 	 * vma can be ahead of the last search position but we need to verify
@@ -515,21 +552,34 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	 * not be there.
 	 */
 	if (from_addr < vma->vm_start &&
-	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
-		goto fallback;
+	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1)) {
+		vma_end_read(vma);
+		return -EAGAIN;
+	}
 
-	return vma;
+	*locked_vma = vma;
+	return 0;
+}
 
-fallback:
+int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		  struct vm_area_struct **locked_vma)
+{
+	struct vma_iterator *vmi = rvmi->vmi;
+	int err;
+
+	err = trylock_next_vma(rvmi, from_addr, locked_vma);
+	if (!err || err == -EOPNOTSUPP)
+		return err;
+
+	/* Wait for the writers to finish by taking the mmap lock. */
 	rcu_read_unlock();
-	if (vma)
-		vma_end_read(vma);
-	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
+	err = lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr,
+					    locked_vma);
 	rcu_read_lock();
 	/* Reinitialize the iterator after re-entering rcu read section */
-	vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end);
+	vma_iter_set(vmi, *locked_vma ? (*locked_vma)->vm_end : from_addr);
 
-	return vma;
+	return err;
 }
 
 /*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

