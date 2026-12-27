Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335945;
	b=hpNsZzyqzBh/dYfrMNZdFUFSSBlgcCenv3PN2s2/MUaxIgletbztWYdpsZfq8UxGFuKx
	 OfEya7boXVBY+RuJnn6b2vtn9bXJ5E/wM3gqOgT/AdULhX7RUXAl1hSBowNKcP9RaVnaz
	 vemNhPD6Ed3/xfKFfAEiCVBiteXV/ae16AgANs/ZgOpEC+IShphALrEetPz7fOiSnFi16
	 y/L+U1rUnECW6XclSifbo3Gdd7X4FKfT3EeJCea2WfpOIP8+N2TOWxqEWZawyOO9//iuY
	 733qHtZhsfordTexXPkHfopSdfYy0g+ctnBOmRUNQQJRLzhdZ+FiDsXDJQEHSXBy/pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=74fp/9gwu5QyrZf4Um7yAaek13zXRsFJ0BnPwocFKeQ=;
	b=Ii4g3U3NRHbg8mAGEkIsDjKniOSGQU7kHURaIlWlhvkWDtXRUuWBdGSx6SY2Utydhjd/
	 cUpVGb3ltd/SzbTNlDFcMWMZDLBBgXWsPnL0iXmN/3XLIULT/dTsNuopu4dwNy8G8irbS
	 3LIdirCIBhiGKFe7XJ+yEAZyvNOn+OqaSOKpSNYJpoQUpgtHOby+aFEz6+48GNoc/H/Sp
	 vMMScAzxndm02zASasU9k7ZhvNoUKfvS1vEcC3ywSw7kXbINCyULleZoJExYYC09RmKrM
	 PzuBVWaLyySEatI2qJFQ9Qd6FctmAJWwjcP71NNw8qYmb/2GcpnnCYMe5uVP5QR++lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ehzr5G89;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD208606A336
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 01:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD208606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ehzr5G89
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa7b42477so7725541eec.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 17:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335944; x=1798940744; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=74fp/9gwu5QyrZf4Um7yAaek13zXRsFJ0BnPwocFKeQ=;
        b=Ehzr5G89mmSL1M4l5GZEIam/r3S0QthIUiwjedtTlEe0oG+/YXdjAA39ZHGciOI2Ab
         CLbF0dfdN8j0ihrO0vzZ2I9Svvc0YnljbWT7ZliHjn/pJygk0T6NvrQ/MZUNJBqh8cZg
         QPeYohxvwedEoY5T0t44dmyJQMG47CuQ7osX34zy1UrCHVyDE4wiaaNZWGEgcl2s0/hu
         KozZ5rP+YXGpO3UiAo30Vh4pmdjUkDBiGEBgunO1SssI+NQiZz4PbhhUQUwaywZFHQXK
         gO3ziqj3L5H2Kpmzuz1jb7TPoFJIuw03XX9gOfrEpok77AegvFuqrjChK/JdYE6uFqBN
         24Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335944; x=1798940744;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=74fp/9gwu5QyrZf4Um7yAaek13zXRsFJ0BnPwocFKeQ=;
        b=OcuhMy++kxW2cFHE2DpdyJ/kBSoueo1edDe0fMox22SrzG78BkKmHYyXy8VlXXbpw4
         7IkmAgVv6clxGd0MflSN7xsXYXh9DDiialilQN8ifrpLr4slCkalmM5ngjDGBE73oLoF
         xm1FAw+iVqhrxVxgYu7SHY9N+9PmZM5N9St2t/eTaFVm13ZWKrW0p/mjH0CtLL7MlVJp
         OeoaLcWEvbK0Xytbx7pEYijtiuu31whCiHivCC2CpzsPt9Jpee0KdVKEqnJMdAi993ew
         CbZWgvMhUVpjnpbyP4vByfkPwYuNpNKU/MTLdgLq77TvYhv+EtPlPaoClAATRZMjiPFa
         6QrQ==
X-Forwarded-Encrypted: i=1; AL+hErElN7EA0kVLICgllkfSi/AHC2wj0kzSmQjbymPR7yGTNkEaACnEGUsFhchDk5SuCEcFuBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjZ+TgQHMX/1EskpJX1J6Pv+b6yCTN9KMaOtRhQueHHyRIkedk
	4gCPHsiVUots//pFdB3nLpgKIPdt17Ky5V3QcfO7SrZPfcMc9oPpQONAJKnHn8mrMYCfxPzZ4vs
	qCFbCGw==
X-Received: from dycoz11.prod.google.com ([2002:a05:7301:fc8b:b0:38a:a431:3f41])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:80d0:b0:38d:9b2:6eb4
 with SMTP id 5a478bee46e88-38d09b2715fmr18569306eec.1.1798335943474; Sat, 26
 Dec 2026 17:45:43 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:30 -0800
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
Message-ID: <20261227014533.2705394-4-surenb@google.com>
Subject: [PATCH v3 3/6] mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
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

Per-VMA locks are not used on !CONFIG_MMU: vma_mark_attached() and
vma_start_write() are no-ops, so vma->vm_refcnt stays zero and
vma->vm_lock_seq is never set. Several public VMA locking APIs do not
handle !CONFIG_MMU explicitly:

- vma_start_read_locked_nested() (and vma_start_read_locked()) attempts
  to increment vma->vm_refcnt, which always fails on !CONFIG_MMU because
  vm_refcnt is zero, rather than returning false up front.

- vma_start_read_unlocked() falls back to taking mmap_read_lock(),
  looking up the VMA, and calling vma_start_read_locked() only to always
  return NULL on !CONFIG_MMU.

- lock_next_vma() finds a VMA and calls vma_start_read(), which sees
  vm_refcnt == 0 and returns -EAGAIN, causing lock_next_vma() to loop
  indefinitely on !CONFIG_MMU.

- vma_end_write_all() invokes __mm_reset_vma_seqcounts() on mm_lock_seq
  wraparound even though vma->vm_lock_seq is never used on !CONFIG_MMU.

Handle !CONFIG_MMU explicitly across these APIs:

- Return false from vma_start_read_locked_nested() and NULL from
  vma_start_read_unlocked() on !CONFIG_MMU.
- Return ERR_PTR(-EOPNOTSUPP) from lock_next_vma() on !CONFIG_MMU.
- Skip __mm_reset_vma_seqcounts() in vma_end_write_all() on !CONFIG_MMU.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 include/linux/mmap_lock.h | 21 +++++++++++++++------
 mm/mmap_lock.c            |  9 +++++++--
 2 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index e42f391a8ab7..8013e3d6dfa4 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -244,15 +244,20 @@ static inline void vma_refcount_put(struct vm_area_struct *vma)
  * This functionality is used to obtain vma read lock and drop the mmap read lock.
  *
  * VMA can't be detached while we are holding mmap lock, therefore in practice this
- * function can fail only when there are so many readers that vm_refcnt overflows.
- * The failure case is very unlikely and is already annotated as such internally.
+ * function can fail only on !CONFIG_MMU or when there are so many readers that
+ * vm_refcnt overflows. The failure case is very unlikely and is already annotated
+ * as such internally.
  *
- * Returns true if the vma is now read-locked, false on vm_refcnt overflow.
+ * Returns true if the vma is now read-locked, false on !CONFIG_MMU or vm_refcnt
+ * overflow.
  */
 static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int subclass)
 {
 	int oldcnt;
 
+	if (!IS_ENABLED(CONFIG_MMU))
+		return false;
+
 	mmap_assert_locked(vma->vm_mm);
 	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
 							      VM_REFCNT_LIMIT)))
@@ -543,9 +548,10 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  * Locks next vma pointed by the iterator. Confirms the locked vma has not
  * been modified and will retry under mmap_lock protection if modification
  * was detected. Should be called from read RCU section.
- * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if the
- * process was interrupted or -EOVERFLOW if the VMA has too many readers, in
- * which case the caller may fall back to using the mmap lock.
+ * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUPP on
+ * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if the VMA
+ * has too many readers, in which case the caller may fall back to using the
+ * mmap lock.
  */
 struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 				     unsigned long from_addr);
@@ -602,6 +608,9 @@ static inline void vma_end_write_all(struct mm_struct *mm)
 	mmap_assert_write_locked(mm);
 	mm_lock_seqcount_end(mm);
 
+	if (!IS_ENABLED(CONFIG_MMU))
+		return;
+
 	/*
 	 * VMA seqcounts are not updated on unlock, so once the mm seqcount has
 	 * wrapped, any VMA still carrying a sequence number from before the
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 785ebd909c18..af0f46fa7af3 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -386,14 +386,17 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
  * looked up, if a stronger guarantee is required, take an mmap_lock.
  *
  * Return: If a VMA exists which spans @address, return that VMA, read-locked.
- * If no VMA is mapped there or, very unlikely, a reference count overflow
- * occurred, return NULL.
+ * If no VMA is mapped there, VMA locks are unavailable (!CONFIG_MMU), or, very
+ * unlikely, a reference count overflow occurred, return NULL.
  */
 struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
 					       unsigned long address)
 {
 	struct vm_area_struct *vma;
 
+	if (!IS_ENABLED(CONFIG_MMU))
+		return NULL;
+
 	/* Fast path: return stable VMA covering 'address': */
 	vma = lock_vma_under_rcu(mm, address);
 	if (vma)
@@ -467,6 +470,8 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	int err;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
+	if (!IS_ENABLED(CONFIG_MMU))
+		return ERR_PTR(-EOPNOTSUPP);
 retry:
 	/* Only trust the iterator's position if the tree cannot have changed. */
 	if (vma_rcu_iter_maybe_changed(rvmi)) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

