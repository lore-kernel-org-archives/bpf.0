Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523100;
	b=5GS46SmSza+1OoJx4bxFbW/A7b5NHSWe26fFmCQmymBgZMStZFe3JPmLgipSBqHaSuoq
	 j1rUrepJOTjfU3bPf6F1CQbh2cnuSLhiA9ytais1Ac5bA8Cj7ZdFRjrtCiIQC5TIV23DU
	 BCb2WMVElDv1SUEHasoKh+cqh9gT3EnYoGdZjZa5/7a6P11sgx1Dd/t1IKk5/W282GOed
	 uFFzz7ZTFnU+E5FGmqlVGOIEF+lJyyQp+bbvDb9uLSTSvUr2Up7bMnuaze1TmtR6wXrav
	 JwnuhLYgHsHL+NixxCo9mADfaruC2nfD/1gxMeWnfjASTpTxesaJmMzqQ+CvjE3kfAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=AWtrXo5z5dCPcg5LmwvtiX5AmEW0I24zIg/f6gbPrFA=;
	b=injA90snz2cYiTRuxU7QbVNhqveA0pR9fyDwF/rTPzmySSFNBLfpYn2RWr+9ps0qI6eO
	 f+NV7VJXTGYZxEXzEj28NGM8iPyimwGOnotUaIJNhWpHy4t9qhjSYCP0q0lDuCCTOtu35
	 2TjtGEb9+cjUiy3FmMXeBVD8PzndKGU5f73GJ/XCh8zXoD5u53Bsg5o+x+6pfSyHKB+na
	 7tU9v4NW1LiavEP9hOoqd4V2PZH1NkoUWTtqXLW0J/X3lnCNY+/RuNYWl6Lq6FexMT8yG
	 hTc8WTaTGwEvMQb5Gru6gpGZhmaxdQs3XPweCKYPZiFM3SHLK8zi2paV+oSORQ6ZXhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HUMNNesE;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D09606A682
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D09606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HUMNNesE
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dc57e2a3f2so1192509b6e.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 07:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523098; x=1798127898; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWtrXo5z5dCPcg5LmwvtiX5AmEW0I24zIg/f6gbPrFA=;
        b=HUMNNesE5iqlV3m3Lew3dq7KRKgOy9c/e31VI1P32e9HMVX1vAemkdh6SBmZxqDlmB
         hDfWKzpxjHXztgQB47a9dhkZt2af48GvprwvnEmVreHf54p9TfLkcPba3wBtpBaS1NKZ
         XGZ37oXG54KbmUZzeGQ/HmrcJULaBoiq5/IykTC6s7dR1NtlkW6EGs+oYpJ3mze6nyk0
         KUm05IyuiX/WWyfFnBSLcwUDCz7LZYj4v5SGuDPpwqRrgzPvP6kSh3Um7JzuHasjLP11
         R0wnw8x0etMhRDpIIvuEyiDLKRMgqNVkmFfe84C4Hq4RFaJmPXTyve2uLvQCE+VohbZ2
         vmrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523098; x=1798127898;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWtrXo5z5dCPcg5LmwvtiX5AmEW0I24zIg/f6gbPrFA=;
        b=KEl1rWW7mVtg6uv8fWD0A4OoZFgqtcob+ToJAB1kY1DVUqWcqQTeBk3tawaxCsD3E3
         jAlCbsPQTXCMgEWIV8Rc4Z/ib/YXiD7CMsxz3va14qJX/G84WM9S2pB3hDya23TTMTXq
         D4zpC2omRB9q9B07SyxTaBS3VtVo3BdQ6z4jtgJWEppMUCE8TT6QGgn0c6xoMz2AVI5Y
         FtBBn47R4ZkUzUovD+td3UyvTaXI/BbnbcYvTZj7c3X+DnFwVMwA7bh82uaejVOkqk3u
         k5q1o7dG0QMXSZ0DuN1wOC8JIhEl+8h6Bg+Z/nq1ig3VG7PL70ZrQ6PYXNfVwbo6jlum
         1JEw==
X-Forwarded-Encrypted: i=1; AL+hErGUQJoaLUKR1vCw+AaqwAON30s2h9CeTrCEYiECjT2y8wdGBPV9tvol2pOYO/aXkAF5YL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqekKkcNjQUw51LbEYLcQurtEREascRlORr+i3ZCVDvEa/bQuW
	qL7+AQMAyq12sGh4LnR3+y+qeZFNleOscggrlZIXVQ7UtaA2vBSiqmC/UBsb63fWZJp8ZiRVuNv
	vB2Z30A==
X-Received: from jaan28-n2.prod.google.com ([2002:a05:6638:aadc:20b0:624:431a:23ce])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c2cc:b0:580:4e95:e93b
 with SMTP id 5614622812f47-582737daacemr1748756b6e.40.1797523098336; Thu, 17
 Dec 2026 07:58:18 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:54 -0800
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
Message-ID: <20261217155756.3506853-4-surenb@google.com>
Subject: [PATCH v2 3/5] mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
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
2.98.0.rc1.278.g4ba0cf19fe-goog

