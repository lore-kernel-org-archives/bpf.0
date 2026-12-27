Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335951;
	b=DWcdTXGG1D9N9r69o6hv2o+aZA9yyeWGhlixqa3beg0P2qh9kYGyRyJKxTF+S6yTlx6V
	 U/R9aHEXBHDI+A3vtG0jdZwWQvhIK/S4MRuSLtg9xoUEMoOywgDsjmdtwVKShQ/bu6lDg
	 MF1+m7frw9BrIVTUG0WAgWQq9wjHEM0f6EwB9pfuzgkefnmwpSxAc83V+2jJL5Z/2+bya
	 bhsxQLJfUEL/9UZmBu7CnKOmxif/g5ynwAYiFWImwtOBRiOzbgyx7sLTU4Muc70ErfcY7
	 xlSmHl2lt68/H+V2LO09sG1IVPrf/9xrp89vjjTJYYfdafr4emaYxiDmpP22ej3JmoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JEVggh0A/Zvg5gAlxFzJw7qY4iIW1h23xUcP2R7W4/8=;
	b=5Cw61lN4083iseVlFj+hRt7/apLA8X9TkJ4pnricSgefNolZucoE3UY9jAuq0kKCrBA9
	 LDmj98k66d9JvuSAyenkvwMea761XbYtV8E6nArqZz4MUF3kF6UqvrCJ9Xq9t36snRQmr
	 yu2LgzH1jzydBNIQpAnKpBonxUw/xX2kEMhQlOBAU9fHuTYhqVYEF4Fpu8gWtjKpMQQmF
	 T92iFCLPoBWYdE9oLgS22Sa23CM9Pg6qU86cliyW40cuOJMwoKW9BKRYrZRY9m4vzhw34
	 Q/KJ28ntwmzKLacU8WoZXj05qV1bVuZJ4HOiiem2kfcgXD0GjudzRy68GLHGc0X8Wzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c953B2YQ;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFBD606A324
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 01:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFBD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c953B2YQ
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b608b74904so4361831c88.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 17:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335950; x=1798940750; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JEVggh0A/Zvg5gAlxFzJw7qY4iIW1h23xUcP2R7W4/8=;
        b=c953B2YQNePEFSgE1ziokcYcbVkVGP/FJZRC27JK6xX/OStolj9hqnFyuhmTRQ14IQ
         M8mRUHTIX0UnnUvigPbfS8hgKngOu0yIuB2aCZSxx6VEVFEzhSxTAJbD2bbiB44qYGMH
         Nj+YULhAp6Y1Of/dfFcMIrXfwGlOY9NZ7uE+5Osq3iCnj249msK2txncoWsAofvtlZ4n
         R4zXdUX0sd59jvlYn0PyA41v7UMWJuKmwqX9cFtSrbCO9Iidm32BedUuDHjnRCK3eEzX
         3V5O9AoQsXKDxlKQuU+qcCvFUxRztWwV2CvbxYFsweQeL0aLD/+6N3PrMZGcPUHFf4Zx
         R30w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335950; x=1798940750;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEVggh0A/Zvg5gAlxFzJw7qY4iIW1h23xUcP2R7W4/8=;
        b=UR1Fmmc/aPdEZl5ONlGOVz+00ucti65wXwRYqsobFmD6REIy9HLqDtril36bmVt6uB
         EfJJ+WzMzmyAXdXvdYmTK67vnHFioXxFXO7XAaYcPliTT32jCXwaWCNrwI2u9IkJza90
         h5nLumzvxufP6Nh6Z9NksMwWOsgwL0SaLj9SKbg/y2/3Pf071u4NjlautvpIWqIDLu4D
         CetwQpi52or3xVD2lqTYkoYPmg8qskYWlRkksqd54dkOW++PecMAwZD+ryYHFlBNWgv4
         dpSK463z2YxKqK/Dqu5tA6SetlVkZt6fabScMuxfXMWOEcts6rQeoBwUcxK0taDnFihh
         Cssg==
X-Forwarded-Encrypted: i=1; AL+hErG8GjmqRyatBcqT7uo3u+mx+GV5j/lV6uuw2zMXWGnKvVhR1A1JEZeTX/RP3sOSFqSv7UE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/j1dnbmlO+EvCM0MyboFkopQOA+KFkY7S6X9uC4Rf37Ff8Hbk
	kPO9TES5AECPNdPa/QpbGc3m6bdNpa8GHpHFkmvQH0kYOHe6BeeP4bXEpCExc01acgZw/bqVeyA
	qoIsH6A==
X-Received: from dlad26.prod.google.com ([2002:a05:701b:221a:b0:1b5:1a6c:af45])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc01:10b0:1b6:2426:d846
 with SMTP id a92af1059eb24-1c9b7410682mr17381870c88.17.1798335949761; Sat, 26
 Dec 2026 17:45:49 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:33 -0800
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
Message-ID: <20261227014533.2705394-7-surenb@google.com>
Subject: [PATCH v3 6/6] mm/vma: add struct vma_read_context for VMA lock or
 mmap_lock readers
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

Some readers prefer the VMA read lock but have to be able to operate
under the mmap read lock instead, and so need to remember which of the
two they ended up with in order to release the right one. Each of them
has grown its own structure and helpers for that:

- fs/proc/task_mmu.c has struct proc_maps_locking_ctx, consisting of the
  mm, the read-locked VMA and a flag telling whether the mmap lock is
  held, along with unlock_ctx_vma() and unlock_ctx_mm() and four copies
  of the if/else picking between them.

- The BPF stack map build ID code has struct stack_map_vma_lock with
  stack_map_lock_vma() and stack_map_unlock_vma(), which open-code
  vma_start_read_unlocked() with the mmap lock trylocked rather than
  locked in the slow path, as the BPF program might be running in a
  context which already holds it.

Add struct vma_read_context (with mutually exclusive locked_vma and
mmap_locked state) and new VMA locking APIs:

- vma_read_context_init(), which initialises a context for an mm.

- vma_read_context_is_mmap_locked(), which reports whether the context
  holds the mmap read lock.

- vma_read_context_trylock(), which shares __vma_start_read_unlocked()
  with vma_start_read_unlocked() to find and read-lock the VMA at an
  address, using the mmap read lock to get past a writer only if it can
  be taken without waiting (returning NULL on contention or vm_refcnt
  overflow). On !CONFIG_MMU, where VMA locks are not available, the mmap
  read lock is left held instead.

- vma_read_context_lock_next() and vma_read_context_mmap_lock(), which
  support iterating VMAs under the context and falling back to the mmap
  read lock.

- vma_read_context_unlock(), which releases whichever lock is held.

Use the new API in both places. The stack map code loses its private
locking helpers. procfs drops its private locking context and helpers
and uses the new context API throughout.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 Documentation/mm/process_addrs.rst |  10 +++
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 | 133 ++++++++++-------------------
 include/linux/mmap_lock.h          | 120 ++++++++++++++++++++++++++
 kernel/bpf/stackmap.c              |  80 +++--------------
 mm/mmap_lock.c                     | 113 ++++++++++++++++++++----
 6 files changed, 286 insertions(+), 178 deletions(-)

diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
index 1210265cd517..8147126b6090 100644
--- a/Documentation/mm/process_addrs.rst
+++ b/Documentation/mm/process_addrs.rst
@@ -779,6 +779,16 @@ VMA read locks increment :c:member:`!vma.vm_refcnt` reference counter for their
 duration and the caller of :c:func:`!lock_vma_under_rcu` must drop it via
 :c:func:`!vma_end_read`.
 
+Readers which have to be able to operate under the mmap read lock instead, for
+example because VMA locks are not available on the kernel configuration at
+hand, can use a :c:struct:`!struct vma_read_context`, initialised via
+:c:func:`!vma_read_context_init`. :c:func:`!vma_read_context_trylock`
+stabilises the VMA at an address with a VMA read lock (or with the mmap read
+lock on ``!CONFIG_MMU``), never waiting for the latter;
+:c:func:`!vma_read_context_lock_next` and
+:c:func:`!vma_read_context_mmap_lock` support VMA iteration; and
+:c:func:`!vma_read_context_unlock` releases whichever lock was taken.
+
 VMA **write** locks are acquired via :c:func:`!vma_start_write` in instances where a
 VMA is about to be modified, unlike :c:func:`!vma_start_read` the lock is always
 acquired. An mmap write lock **must** be held for the duration of the VMA write
diff --git a/fs/proc/internal.h b/fs/proc/internal.h
index 6c18496aad93..3750eb2df159 100644
--- a/fs/proc/internal.h
+++ b/fs/proc/internal.h
@@ -502,19 +502,13 @@ extern unsigned self_inum, thread_self_inum;
  */
 struct mem_size_stats;
 
-struct proc_maps_locking_ctx {
-	struct mm_struct *mm;
-	bool mmap_locked;
-	struct vm_area_struct *locked_vma;
-};
-
 struct proc_maps_private {
 	struct inode *inode;
 	struct task_struct *task;
 	struct vma_iterator iter;
 	struct vma_rcu_iter rvmi;
 	loff_t last_pos;
-	struct proc_maps_locking_ctx lock_ctx;
+	struct vma_read_context lock_ctx;
 #ifdef CONFIG_NUMA
 	struct mempolicy *task_mempolicy;
 #endif
diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 43ee11e48e82..ca5652572d6d 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -135,59 +135,36 @@ static void release_task_mempolicy(struct proc_maps_private *priv)
 }
 #endif
 
-static void unlock_ctx_mm(struct proc_maps_locking_ctx *lock_ctx)
-{
-	mmap_read_unlock(lock_ctx->mm);
-	lock_ctx->mmap_locked = false;
-}
-
-static void unlock_ctx_vma(struct proc_maps_locking_ctx *lock_ctx)
-{
-	if (lock_ctx->locked_vma) {
-		vma_end_read(lock_ctx->locked_vma);
-		lock_ctx->locked_vma = NULL;
-	}
-}
-
-static void reset_lock_ctx(struct proc_maps_locking_ctx *lock_ctx)
-{
-	lock_ctx->locked_vma = NULL;
-	lock_ctx->mmap_locked = false;
-}
-
 static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
 					   loff_t last_pos)
 {
-	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
-	struct vm_area_struct *vma;
+	struct vma_read_context *lock_ctx = &priv->lock_ctx;
 	int err;
 
-	if (lock_ctx->mmap_locked)
+	if (vma_read_context_is_mmap_locked(lock_ctx))
 		return vma_next(&priv->iter);
 
-	unlock_ctx_vma(lock_ctx);
-	err = lock_next_vma(&priv->rvmi, last_pos, ULONG_MAX, &vma);
+	vma_read_context_unlock(lock_ctx);
+	err = vma_read_context_lock_next(lock_ctx, &priv->rvmi, last_pos,
+					 ULONG_MAX);
 	if (err)
 		return ERR_PTR(err);
 
-	lock_ctx->locked_vma = vma;
-
-	return vma;
+	return lock_ctx->locked_vma;
 }
 
 static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
 		loff_t pos)
 {
-	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
+	struct vma_read_context *lock_ctx = &priv->lock_ctx;
 
-	if (lock_ctx->mmap_locked)
+	if (vma_read_context_is_mmap_locked(lock_ctx))
 		return false;
 
 	rcu_read_unlock();
-	mmap_read_lock(lock_ctx->mm);
+	vma_read_context_mmap_lock(lock_ctx);
 	/* Reinitialize the iterator after taking mmap_lock */
 	vma_iter_set(&priv->iter, pos);
-	lock_ctx->mmap_locked = true;
 
 	return true;
 }
@@ -195,7 +172,7 @@ static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
 #if defined(CONFIG_PROC_PAGE_MONITOR) || defined(CONFIG_NUMA)
 static void drop_rcu(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return;
 
 	rcu_read_unlock();
@@ -203,7 +180,7 @@ static void drop_rcu(struct proc_maps_private *priv)
 
 static void reacquire_rcu(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return;
 
 	rcu_read_lock();
@@ -245,7 +222,6 @@ static struct vm_area_struct *proc_get_vma(struct seq_file *m, loff_t *ppos)
 static void *m_start(struct seq_file *m, loff_t *ppos)
 {
 	struct proc_maps_private *priv = m->private;
-	struct proc_maps_locking_ctx *lock_ctx;
 	struct vm_area_struct *vma;
 	loff_t last_addr = *ppos;
 	struct mm_struct *mm;
@@ -258,8 +234,7 @@ static void *m_start(struct seq_file *m, loff_t *ppos)
 	if (!priv->task)
 		return ERR_PTR(-ESRCH);
 
-	lock_ctx = &priv->lock_ctx;
-	mm = lock_ctx->mm;
+	mm = priv->lock_ctx.mm;
 	if (!mm || !mmget_not_zero(mm)) {
 		put_task_struct(priv->task);
 		priv->task = NULL;
@@ -267,7 +242,6 @@ static void *m_start(struct seq_file *m, loff_t *ppos)
 	}
 
 	rcu_read_lock();
-	reset_lock_ctx(lock_ctx);
 	/*
 	 * Reset current position if last_addr was set before
 	 * and it's not a sentinel.
@@ -320,12 +294,9 @@ static void m_stop(struct seq_file *m, void *v)
 		return;
 
 	release_task_mempolicy(priv);
-	if (priv->lock_ctx.mmap_locked) {
-		unlock_ctx_mm(&priv->lock_ctx);
-	} else {
-		unlock_ctx_vma(&priv->lock_ctx);
+	if (!vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		rcu_read_unlock();
-	}
+	vma_read_context_unlock(&priv->lock_ctx);
 	mmput(mm);
 	put_task_struct(priv->task);
 	priv->task = NULL;
@@ -335,18 +306,18 @@ static int proc_maps_open(struct inode *inode, struct file *file,
 			const struct seq_operations *ops, int psize)
 {
 	struct proc_maps_private *priv = __seq_open_private(file, ops, psize);
+	struct mm_struct *mm;
 
 	if (!priv)
 		return -ENOMEM;
 
 	priv->inode = inode;
-	priv->lock_ctx.mm = proc_mem_open(inode, PTRACE_MODE_READ);
-	if (IS_ERR(priv->lock_ctx.mm)) {
-		int err = PTR_ERR(priv->lock_ctx.mm);
-
+	mm = proc_mem_open(inode, PTRACE_MODE_READ);
+	if (IS_ERR(mm)) {
 		seq_release_private(inode, file);
-		return err;
+		return PTR_ERR(mm);
 	}
+	vma_read_context_init(&priv->lock_ctx, mm);
 
 	return 0;
 }
@@ -518,42 +489,37 @@ static int pid_maps_open(struct inode *inode, struct file *file)
 		PROCMAP_QUERY_VMA_FLAGS				\
 )
 
-static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ctx *lock_ctx,
+static struct vm_area_struct *query_vma_find_by_addr(struct vma_read_context *lock_ctx,
 						     unsigned long addr)
 {
 	struct mm_struct *mm = lock_ctx->mm;
-	struct vm_area_struct *vma;
 	struct vma_iterator vmi;
 	struct vma_rcu_iter rvmi;
 	int err;
 
-	if (lock_ctx->mmap_locked)
+	if (vma_read_context_is_mmap_locked(lock_ctx))
 		return find_vma(mm, addr);
 
 	/* Unlock previously locked VMA and find the next one under RCU */
-	unlock_ctx_vma(lock_ctx);
+	vma_read_context_unlock(lock_ctx);
 	rcu_read_lock();
 	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
-	err = lock_next_vma(&rvmi, addr, ULONG_MAX, &vma);
+	err = vma_read_context_lock_next(lock_ctx, &rvmi, addr, ULONG_MAX);
 	rcu_read_unlock();
 
-	if (!err) {
-		lock_ctx->locked_vma = vma;
-		return vma;
-	}
+	if (!err)
+		return lock_ctx->locked_vma;
 
 	if (err == -EOVERFLOW) {
 		/* Fallback to mmap_lock on vma->vm_refcnt overflow */
-		mmap_read_lock(mm);
-		vma = find_vma(mm, addr);
-		lock_ctx->mmap_locked = true;
-		return vma;
+		vma_read_context_mmap_lock(lock_ctx);
+		return find_vma(mm, addr);
 	}
 
 	return ERR_PTR(err);
 }
 
-static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *lock_ctx,
+static struct vm_area_struct *query_matching_vma(struct vma_read_context *lock_ctx,
 						 unsigned long addr, u32 flags)
 {
 	struct vm_area_struct *vma;
@@ -605,7 +571,7 @@ static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *l
 
 static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 {
-	struct proc_maps_locking_ctx lock_ctx = { .mm = mm };
+	struct vma_read_context lock_ctx;
 	struct procmap_query karg;
 	struct vm_area_struct *vma;
 	struct file *vm_file = NULL;
@@ -638,7 +604,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 	if (!mm || !mmget_not_zero(mm))
 		return -ESRCH;
 
-	reset_lock_ctx(&lock_ctx);
+	vma_read_context_init(&lock_ctx, mm);
 	vma = query_matching_vma(&lock_ctx, karg.query_addr, karg.query_flags);
 	if (IS_ERR(vma)) {
 		err = PTR_ERR(vma);
@@ -712,10 +678,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 		vm_file = get_file(vma->vm_file);
 
 	/* unlock vma or mmap_lock, and put mm_struct before copying data to user */
-	if (lock_ctx.mmap_locked)
-		unlock_ctx_mm(&lock_ctx);
-	else
-		unlock_ctx_vma(&lock_ctx);
+	vma_read_context_unlock(&lock_ctx);
 	mmput(mm);
 
 	if (karg.build_id_size) {
@@ -756,10 +719,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 	return 0;
 
 out:
-	if (lock_ctx.mmap_locked)
-		unlock_ctx_mm(&lock_ctx);
-	else
-		unlock_ctx_vma(&lock_ctx);
+	vma_read_context_unlock(&lock_ctx);
 	mmput(mm);
 out_file:
 	if (vm_file)
@@ -1259,7 +1219,7 @@ static const struct mm_walk_ops smaps_shmem_walk_vma_lock_ops = {
 static const struct mm_walk_ops *
 get_smaps_walk_ops(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return &smaps_walk_ops;
 	return &smaps_walk_vma_lock_ops;
 }
@@ -1267,7 +1227,7 @@ get_smaps_walk_ops(struct proc_maps_private *priv)
 static const struct mm_walk_ops *
 get_smaps_shmem_walk_ops(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return  &smaps_shmem_walk_ops;
 	return &smaps_shmem_walk_vma_lock_ops;
 }
@@ -1410,7 +1370,7 @@ static int show_smap(struct seq_file *m, void *v)
 static int show_smaps_rollup(struct seq_file *m, void *v)
 {
 	struct proc_maps_private *priv = m->private;
-	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
+	struct vma_read_context *lock_ctx = &priv->lock_ctx;
 	struct mm_struct *mm = lock_ctx->mm;
 	struct mem_size_stats mss = {};
 	unsigned long last_vma_end = 0;
@@ -1430,7 +1390,6 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 
 	hold_task_mempolicy(priv);
 	rcu_read_lock();
-	reset_lock_ctx(lock_ctx);
 
 	vma_rcu_iter_init(&priv->rvmi, mm, &priv->iter, 0);
 	vma = proc_get_vma(m, &pos);
@@ -1468,9 +1427,9 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 		 * To relieve pressure, check if it is indeed contended, then
 		 * temporarily release it.
 		 */
-		if (lock_ctx->mmap_locked &&
+		if (vma_read_context_is_mmap_locked(lock_ctx) &&
 		    mmap_lock_is_contended(lock_ctx->mm)) {
-			unlock_ctx_mm(lock_ctx);
+			vma_read_context_unlock(lock_ctx);
 			/*
 			 * Even though we previously fell back to mmap lock,
 			 * we try taking VMA lock for the next VMA, since it
@@ -1478,7 +1437,6 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 			 * we will fall back to mmap lock again.
 			 */
 			rcu_read_lock();
-			reset_lock_ctx(lock_ctx);
 			/* Resume from the last position. */
 			pos = last_vma_end;
 			vma_rcu_iter_init(&priv->rvmi, mm, &priv->iter, pos);
@@ -1494,12 +1452,9 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 	__show_smap(m, &mss, true);
 
 out_unlock:
-	if (lock_ctx->mmap_locked) {
-		unlock_ctx_mm(lock_ctx);
-	} else {
-		unlock_ctx_vma(lock_ctx);
+	if (!vma_read_context_is_mmap_locked(lock_ctx))
 		rcu_read_unlock();
-	}
+	vma_read_context_unlock(lock_ctx);
 	release_task_mempolicy(priv);
 	mmput(mm);
 out_put_task:
@@ -1526,6 +1481,7 @@ static int smaps_rollup_open(struct inode *inode, struct file *file)
 {
 	int ret;
 	struct proc_maps_private *priv;
+	struct mm_struct *mm;
 
 	priv = kzalloc_obj(*priv, GFP_KERNEL_ACCOUNT);
 	if (!priv)
@@ -1536,13 +1492,14 @@ static int smaps_rollup_open(struct inode *inode, struct file *file)
 		goto out_free;
 
 	priv->inode = inode;
-	priv->lock_ctx.mm = proc_mem_open(inode, PTRACE_MODE_READ);
-	if (IS_ERR_OR_NULL(priv->lock_ctx.mm)) {
-		ret = priv->lock_ctx.mm ? PTR_ERR(priv->lock_ctx.mm) : -ESRCH;
+	mm = proc_mem_open(inode, PTRACE_MODE_READ);
+	if (IS_ERR_OR_NULL(mm)) {
+		ret = mm ? PTR_ERR(mm) : -ESRCH;
 
 		single_release(inode, file);
 		goto out_free;
 	}
+	vma_read_context_init(&priv->lock_ctx, mm);
 
 	return 0;
 
@@ -3493,7 +3450,7 @@ static const struct mm_walk_ops show_numa_vma_lock_ops = {
 static const struct mm_walk_ops *
 get_show_numa_ops(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return &show_numa_ops;
 	return &show_numa_vma_lock_ops;
 }
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index efe8d9498771..fc8288445df9 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -687,6 +687,126 @@ static inline void mmap_read_unlock(struct mm_struct *mm)
 	up_read(&mm->mmap_lock);
 }
 
+/**
+ * struct vma_read_context - A VMA stabilised by whichever lock could be obtained.
+ * @mm: The address space the VMA belongs to. Set via vma_read_context_init().
+ * @locked_vma: The VMA which is read-locked, or NULL if no VMA read lock is
+ *              held. Mutually exclusive with @mmap_locked being true.
+ * @mmap_locked: Whether the mmap read lock is held. Mutually exclusive with
+ *               @locked_vma being non-NULL.
+ *
+ * For readers which want to use the VMA read lock, but have to be able to make
+ * do with the mmap read lock because VMA locks are not available (!CONFIG_MMU)
+ * or because the VMA could not be read-locked.
+ *
+ * A context must be initialised via vma_read_context_init() before use.
+ * vma_read_context_unlock() releases whichever lock is held.
+ */
+struct vma_read_context {
+	struct mm_struct *mm;
+	/*
+	 * @locked_vma and @mmap_locked are mutually exclusive: a context holds
+	 * either a VMA read lock (locked_vma != NULL) or the mmap read lock
+	 * (mmap_locked == true), never both.
+	 */
+	struct vm_area_struct *locked_vma;
+	bool mmap_locked;
+};
+
+/**
+ * vma_read_context_init() - Initialise a VMA read context.
+ * @context: The context to initialise.
+ * @mm: The address space the context operates on.
+ *
+ * Must only be called on an uninitialised or unlocked context.
+ */
+static inline void vma_read_context_init(struct vma_read_context *context,
+		struct mm_struct *mm)
+{
+	context->mm = mm;
+	context->locked_vma = NULL;
+	context->mmap_locked = false;
+}
+
+/**
+ * vma_read_context_is_mmap_locked() - Check if a VMA read context holds the
+ * mmap read lock.
+ * @context: The context to check.
+ *
+ * Return: true if the mmap read lock is held, false otherwise.
+ */
+static inline bool
+vma_read_context_is_mmap_locked(const struct vma_read_context *context)
+{
+	return context->mmap_locked;
+}
+
+/**
+ * vma_read_context_mmap_lock() - Acquire the mmap read lock for a VMA read
+ * context.
+ * @context: An unlocked VMA read context.
+ *
+ * Acquires the mmap read lock on @context->mm and records it in @context,
+ * to be released with vma_read_context_unlock().
+ */
+static inline void vma_read_context_mmap_lock(struct vma_read_context *context)
+{
+	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
+	mmap_read_lock(context->mm);
+	context->mmap_locked = true;
+}
+
+/**
+ * vma_read_context_lock_next() - Read-lock the next VMA into a VMA read
+ * context.
+ * @context: An unlocked VMA read context.
+ * @rvmi: The RCU VMA iterator, see vma_rcu_iter_init().
+ * @from_addr: The address to continue from (inclusive), normally the end of the
+ *             previously returned VMA.
+ * @end_addr: Upper bound of the search range (exclusive); pass %ULONG_MAX for
+ *            no upper bound.
+ *
+ * Wrapper around lock_next_vma() that stores the read-locked VMA in
+ * @context->locked_vma on success (or NULL if there are no more VMAs in
+ * [@from_addr, @end_addr), including when @from_addr >= @end_addr).
+ *
+ * Context: The RCU read lock must be held.
+ * Return: 0 on success, -EOPNOTSUPP on !CONFIG_MMU, -EINTR if interrupted
+ * while waiting for the mmap lock, or -EOVERFLOW if the VMA has too many
+ * readers.
+ */
+static inline int vma_read_context_lock_next(struct vma_read_context *context,
+		struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		unsigned long end_addr)
+{
+	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
+	VM_WARN_ON_ONCE(context->mm != rvmi->mm);
+	return lock_next_vma(rvmi, from_addr, end_addr, &context->locked_vma);
+}
+
+struct vm_area_struct *
+vma_read_context_trylock(struct vma_read_context *context,
+		unsigned long address);
+
+/**
+ * vma_read_context_unlock() - Release the lock held by a VMA read context,
+ * if any.
+ * @context: The context to unlock.
+ *
+ * The VMA must not be used afterwards.
+ */
+static inline void vma_read_context_unlock(struct vma_read_context *context)
+{
+	if (vma_read_context_is_mmap_locked(context)) {
+		VM_WARN_ON_ONCE(context->locked_vma);
+		mmap_read_unlock(context->mm);
+		context->mmap_locked = false;
+	} else if (context->locked_vma) {
+		vma_end_read(context->locked_vma);
+		context->locked_vma = NULL;
+	}
+}
+
 DEFINE_GUARD(mmap_read_lock, struct mm_struct *,
 	     mmap_read_lock(_T), mmap_read_unlock(_T))
 DEFINE_GUARD_COND(mmap_read_lock, _try, mmap_read_trylock(_T))
diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
index f25f5585e578..d504417d8bc4 100644
--- a/kernel/bpf/stackmap.c
+++ b/kernel/bpf/stackmap.c
@@ -264,71 +264,10 @@ static void stack_map_build_id_cache_set_unresolved(struct stack_map_build_id_ca
 	};
 }
 
-struct stack_map_vma_lock {
-	struct vm_area_struct *vma;
-	struct mm_struct *mm;
-};
-
-/*
- * Acquire a stable read-side reference on the VMA covering @ip.
- *
- * On NOMMU configurations, returns with the mmap_lock held.  If the MMU
- * is enabled, the per-VMA lock will be held instead.  The lock
- * should be released with stack_map_unlock_vma() which will release the
- * appropriate lock.  Once the lock is released, the VMA may be freed.
- *
- * Returns NULL on failure, in which case no lock is held.
- */
-static struct vm_area_struct *
-stack_map_lock_vma(struct stack_map_vma_lock *lock, unsigned long ip)
-{
-	struct mm_struct *mm = lock->mm;
-	struct vm_area_struct *vma;
-
-	vma = lock_vma_under_rcu(mm, ip);
-	if (vma) {
-		lock->vma = vma;
-		return vma;
-	}
-
-	/*
-	 * Taking mmap_read_lock() is unsafe here, because the caller BPF
-	 * program might already hold it, causing a deadlock.
-	 */
-	if (!mmap_read_trylock(mm))
-		return NULL;
-
-	vma = vma_lookup(mm, ip);
-	if (!vma) {
-		mmap_read_unlock(mm);
-		return NULL;
-	}
-
-#ifdef CONFIG_MMU
-	if (!vma_start_read_locked(vma)) {
-		mmap_read_unlock(mm);
-		return NULL;
-	}
-	mmap_read_unlock(mm);
-#endif
-	lock->vma = vma;
-	return vma;
-}
-
-static void stack_map_unlock_vma(struct stack_map_vma_lock *lock)
-{
-#ifdef CONFIG_MMU
-	vma_end_read(lock->vma);
-#else
-	mmap_read_unlock(lock->mm);
-#endif
-	lock->vma = NULL;
-}
-
 static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *id_offs,
 						    u32 trace_nr)
 {
-	struct stack_map_vma_lock lock = { .mm = current->mm };
+	struct vma_read_context lock;
 	struct stack_map_build_id_cache cache = {};
 	struct stack_map_cached_vma *res = &cache.resolved;
 	unsigned long vm_pgoff, vm_start, vm_end;
@@ -337,13 +276,22 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 	u64 offset;
 	u64 ip;
 
+	vma_read_context_init(&lock, current->mm);
+
 	for (u32 i = 0; i < trace_nr; i++) {
 		ip = READ_ONCE(id_offs[i].ip);
 
 		if (!stack_map_build_id_set_from_cache(&cache, &id_offs[i], ip))
 			continue;
 
-		vma = stack_map_lock_vma(&lock, ip);
+		/*
+		 * Stabilise the VMA covering ip with the per-VMA lock, or with
+		 * the mmap lock on !CONFIG_MMU. Waiting for the mmap lock is
+		 * unsafe here, because the caller BPF program might already
+		 * hold it, causing a deadlock, so it is only trylocked. Once
+		 * the lock is released, the VMA may be freed.
+		 */
+		vma = vma_read_context_trylock(&lock, ip);
 		if (!vma) {
 			stack_map_build_id_set_ip(&id_offs[i]);
 			continue;
@@ -354,7 +302,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 		vm_end = vma->vm_end;
 
 		if (vma_is_anonymous(vma) || !vma->vm_file) {
-			stack_map_unlock_vma(&lock);
+			vma_read_context_unlock(&lock);
 			stack_map_build_id_set_ip(&id_offs[i]);
 			stack_map_build_id_cache_set_unresolved(&cache, vm_start, vm_end);
 			continue;
@@ -368,7 +316,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 		 * of the same ELF binary): reuse its build_id without re-parsing.
 		 */
 		if (file == res->file) {
-			stack_map_unlock_vma(&lock);
+			vma_read_context_unlock(&lock);
 			stack_map_build_id_set_valid(&id_offs[i], offset, res->build_id);
 			res->vm_start = vm_start;
 			res->vm_end = vm_end;
@@ -377,7 +325,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 		}
 
 		file = get_file(file);
-		stack_map_unlock_vma(&lock);
+		vma_read_context_unlock(&lock);
 
 		/* build_id_parse_file() may block on filesystem reads */
 		if (build_id_parse_file(file, id_offs[i].build_id, NULL)) {
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 8b50c7bdcdad..0d86999f421f 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -374,6 +374,74 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 	return NULL;
 }
 
+#ifdef CONFIG_MMU
+static struct vm_area_struct *__vma_start_read_unlocked(struct mm_struct *mm,
+		unsigned long address, bool try_lock)
+{
+	struct vm_area_struct *vma;
+
+	/* Fast path: return stable VMA covering 'address': */
+	vma = lock_vma_under_rcu(mm, address);
+	if (vma)
+		return vma;
+
+	/* Slow path: preclude VMA writers by temporarily getting mmap read lock. */
+	if (try_lock) {
+		if (!mmap_read_trylock(mm))
+			return NULL;
+	} else {
+		mmap_read_lock(mm);
+	}
+
+	vma = vma_lookup(mm, address);
+	if (vma && !vma_start_read_locked(vma))
+		vma = NULL;
+	mmap_read_unlock(mm);
+
+	return vma;
+}
+
+static struct vm_area_struct *
+__vma_read_context_trylock(struct vma_read_context *context,
+		unsigned long address)
+{
+	struct vm_area_struct *vma;
+
+	vma = __vma_start_read_unlocked(context->mm, address,
+					/*try_lock=*/true);
+	context->locked_vma = vma;
+	return vma;
+}
+
+#else /* CONFIG_MMU */
+static struct vm_area_struct *__vma_start_read_unlocked(struct mm_struct *mm,
+		unsigned long address, bool try_lock)
+{
+	return NULL;
+}
+
+static struct vm_area_struct *
+__vma_read_context_trylock(struct vma_read_context *context,
+		unsigned long address)
+{
+	struct mm_struct *mm = context->mm;
+	struct vm_area_struct *vma;
+
+	if (!mmap_read_trylock(mm))
+		return NULL;
+
+	vma = vma_lookup(mm, address);
+	if (!vma) {
+		mmap_read_unlock(mm);
+		return NULL;
+	}
+
+	context->mmap_locked = true;
+	return vma;
+}
+
+#endif /* CONFIG_MMU */
+
 /**
  * vma_start_read_unlocked() - Find the VMA covering 'address' and read-lock it.
  * @mm: the mm_struct of the address space to search
@@ -390,26 +458,37 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
  * unlikely, a reference count overflow occurred, return NULL.
  */
 struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
-					       unsigned long address)
+		unsigned long address)
 {
-	struct vm_area_struct *vma;
-
-	if (!IS_ENABLED(CONFIG_MMU))
-		return NULL;
-
-	/* Fast path: return stable VMA covering 'address': */
-	vma = lock_vma_under_rcu(mm, address);
-	if (vma)
-		return vma;
+	return __vma_start_read_unlocked(mm, address, /*try_lock=*/false);
+}
 
-	/* Slow path: preclude VMA writers by temporarily getting mmap read lock. */
-	mmap_read_lock(mm);
-	vma = vma_lookup(mm, address);
-	if (vma && !vma_start_read_locked(vma))
-		vma = NULL;
-	mmap_read_unlock(mm);
+/**
+ * vma_read_context_trylock() - Find the VMA covering 'address' and stabilise
+ * it for reading, without waiting for the mmap lock.
+ * @context: An unlocked VMA read context initialised with
+ *           vma_read_context_init().
+ * @address: The address that the VMA should contain.
+ *
+ * Read-locks the VMA like vma_start_read_unlocked() does, except that the slow
+ * path uses mmap_read_trylock() and fails if the mmap read lock is contended.
+ * This is for callers which must not wait for the mmap lock, for example
+ * because they might be running in a context which already holds it.
+ *
+ * On !CONFIG_MMU, where VMA locks are not available, the mmap read lock is
+ * left held instead to keep the VMA stable.
+ *
+ * Return: The VMA spanning @address, to be released with
+ * vma_read_context_unlock(), or NULL if there is none or it could not be
+ * locked (including on vm_refcnt overflow), in which case no lock is held.
+ */
+struct vm_area_struct *
+vma_read_context_trylock(struct vma_read_context *context,
+		unsigned long address)
+{
+	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
 
-	return vma;
+	return __vma_read_context_trylock(context, address);
 }
 
 static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
-- 
2.98.0.rc2.307.g244b56dba8-goog

