Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214893;
	b=KW6ROwd9w3uBSBmaGl3NotWqg67fpWHIaXh1+b/zSOcICu5a2yFVaXA1+1Bp9btat6Wd
	 yLpqz+xlRptTbzT5QsIF79OHaYuCThkOAWdoGqczmkEwIPdfxnOObASflce42Xz++1OqI
	 HSpANtTv+X50I2qtziSC2pW3F5OCQbIu1O7woIyxd748c/ICkxOaaMfdobnXxipWn1WXS
	 asd+A1SxFw8s6sg/RyMsJX67GROjT7L2NYddTdaPyzermvJt1e3eLc2PofJwlr3oBfoma
	 CLtk7lVau7r+cgAHlwOwbyQ46Og2xCQRT4h6fYDcJlQwLx5Y1Yn0H3ujjxKUHgrasWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Y38e2WCAd63xTG+8xtMFrGJ+C2i786KD38pKk1leC3k=;
	b=aAyDI4iwNUHdVWpBfCsS8GpOyj0ziQmk4+4mGFL92xnrkzS3Bfx+jqigAIvqB48CBVWi
	 sA7a1vIFNmzymT/kVYDkIuCL55qyUipLri78hwSCBkLy0gcaVzm44HlZr5TuLuMci0BVE
	 ePapJJwns52l5Eoz6w7DMclN6nj95DRYPYSfnhP1hJiEnh8ZZDMGxx5CvRsHpNNzkrBnI
	 Ut+DkK6sxbJpN9tvHfw8MHE967FmF6jDWphvcLFt02ghmmCZDJ95alfkHeKv7i+9owcBh
	 9obexg8h7kezANGlDS9S/2pv3DF2QgXbE71ndcvBfX48GSM8EKsqYZq1YgI7G89EJcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bnSWIYoT;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A22E606A334
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 02:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A22E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bnSWIYoT
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so3612107eec.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 18:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797214891; x=1797819691; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y38e2WCAd63xTG+8xtMFrGJ+C2i786KD38pKk1leC3k=;
        b=bnSWIYoTacKJTc5HZVygzlCl6HOLQ9ez/Jiz+kPj8+93jKyvSbHHs/mpwxIazHjPqH
         PabB1UAB+c4B41OLKMz/6MHki8WNSflG89Ah8NCIaIpaM4Rx7iHRds75zLoNgC3ezHPa
         rjXyNPyuLjXEQSxQDHcWdTckF42fcfJaj097On3MwW2ASbWktWiUIAYT9YNPVs6q8fL2
         /VifB6zmXkYnuKwHBlg40yQOVbImaW1TrM2ncWY6+gOP8bMMiXsQaQ8qD0K7t1jj9Bw/
         W8REpXHDXcOHSdrWrJ7G/veSevbY9KV3o01wVJ2YMB3bIyELBS18RzxUrBcES5lGHaD5
         mBiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214891; x=1797819691;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y38e2WCAd63xTG+8xtMFrGJ+C2i786KD38pKk1leC3k=;
        b=Tb8lAlTUQVKrLd1Zm1iu2zmfkMV5CpHx1ICquRVvEOYJ30lA9byPda4gAptzYZ9fX3
         1cSn8N2YKISSH4c/MdT3o/fdkvrVU6aHhZpj/zfnVQRsUM1N0N5ZMEo1mkTqcF/wGzIn
         5RDSvdkQOwj3gn1IPLCTQCKuGHBPL/egbQV+Z87pyWJ+fRS2fLej0eNK7H7rG3GiCjBD
         msKDj+gbc5FmTEgypg6eSi1zY59J807FlEb9ckjrggisz36VPAH/PoUvasszzQURewC7
         zB0YKZ95GLDSB0d743rx9fd41+0cP5gtJQ3R6v9+YYpce95Qds98UW6YoRJkt98zS92/
         ZiFA==
X-Forwarded-Encrypted: i=1; AL+hErFzz/cEIjSkYZqBVn0kfscuezX+8pc4jm5znrjGg4mgw1qgBOdEabB19fvO9wmcVOPdDUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUTiVdvNeHHoY02+STE6+YdL6kjAAx6nv8YzQWeCYJzWTQ5HY6
	r92vVMkiMgLkiBmC2iP/i0qmnTbnU3yhdaHgUNilQSp3PcSil2X4oqG6e1uvJh4Zi/aHfbdkwut
	QuZejog==
X-Received: from dyu28.prod.google.com ([2002:a05:693c:811c:b0:387:55a8:cf49])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2150:b0:389:9758:295f
 with SMTP id 5a478bee46e88-389f6414da9mr7306038eec.29.1797214890983; Sun, 13
 Dec 2026 18:21:30 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:22 -0800
In-Reply-To: <20261214022125.150073-1-surenb@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214022125.150073-2-surenb@google.com>
Subject: [PATCH 1/4] mm/vma: do not drop the RCU read lock in vma_start_read()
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

vma_start_read() must be called with the RCU read lock held, but it
releases that lock if it fails to lock the VMA. Callers therefore
have to track whether they are still inside an RCU read-side critical
section depending on the return value, and the two callers compensate
in different ways: lock_vma_under_rcu() drops the RCU lock only on
success, while lock_next_vma() has to re-acquire it before retrying a
detached VMA.

The RCU lock was dropped on failure by commit 0b16f8bed19c ("mm: change
vma_start_read() to drop RCU lock on failure") because mmdrop() had to be
called outside of the RCU read-side critical section. In the current
code, the mm is dropped via mmdrop_async(), so this is no longer needed.

Make vma_start_read() always keep the RCU read lock locked. This makes
the locking simpler. Simplify its users.

No functional change intended.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 mm/mmap_lock.c | 49 ++++++++++++++++++-------------------------------
 1 file changed, 18 insertions(+), 31 deletions(-)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index cadd85b304ea..e2651ebfd689 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -220,8 +220,7 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
  * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
  * detached.
  *
- * IMPORTANT: RCU lock must be held upon entering the function, but upon error
- *            IT IS RELEASED. The caller must handle this correctly.
+ * The RCU read lock must be held by the caller.
  */
 static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 					     struct vm_area_struct *vma)
@@ -241,10 +240,8 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	 */
 	vma_seq = READ_ONCE(vma->vm_lock_seq);
 	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
-	if (vma_seqcount_is_write_locked(vma_seq, mm_seq)) {
-		vma = NULL;
-		goto err;
-	}
+	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
+		return NULL;
 
 	/*
 	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
@@ -257,8 +254,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
 							      VM_REFCNT_LIMIT))) {
 		/* return EAGAIN if vma got detached from under us */
-		vma = oldcnt ? NULL : ERR_PTR(-EAGAIN);
-		goto err;
+		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
 	}
 
 	__vma_lockdep_acquire_read(vma);
@@ -288,14 +284,9 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
 	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
 		vma_refcount_put(vma);
-		vma = NULL;
-		goto err;
+		return NULL;
 	}
 
-	return vma;
-err:
-	rcu_read_unlock();
-
 	return vma;
 err_unstable:
 	/*
@@ -309,7 +300,6 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	mmgrab(other_mm);
 	vma_refcount_put(vma);
 	mmdrop_async(other_mm);
-	rcu_read_unlock();
 
 	return NULL;
 }
@@ -328,14 +318,13 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 	if (!IS_ENABLED(CONFIG_MMU))
 		return NULL;
 retry:
+	/* RCU is only required for the lookup and the lock attempt. */
 	rcu_read_lock();
 	vma = mas_walk(&mas);
-	if (!vma) {
-		rcu_read_unlock();
-		goto inval;
-	}
+	if (vma)
+		vma = vma_start_read(mm, vma);
+	rcu_read_unlock();
 
-	vma = vma_start_read(mm, vma);
 	if (IS_ERR_OR_NULL(vma)) {
 		/* Check if the VMA got isolated after we found it */
 		if (PTR_ERR(vma) == -EAGAIN) {
@@ -345,18 +334,18 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 			goto retry;
 		}
 
-		/* Failed to lock the VMA */
+		/* No VMA at this address, or we failed to lock it */
 		goto inval;
 	}
+
 	/*
 	 * At this point, we have a stable reference to a VMA: The VMA is
 	 * locked and we know it hasn't already been isolated.
 	 * From here on, we can access the VMA without worrying about which
 	 * fields are accessible for RCU readers.
+	 *
+	 * Check if the vma we locked is the right one.
 	 */
-	rcu_read_unlock();
-
-	/* Check if the vma we locked is the right one. */
 	if (unlikely(address < vma->vm_start || address >= vma->vm_end)) {
 		vma_end_read(vma);
 		goto inval;
@@ -473,7 +462,6 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
 			return NULL;
 
-		rcu_read_unlock();
 		goto fallback;
 	}
 
@@ -486,7 +474,6 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 		 */
 		if (PTR_ERR(vma) == -EAGAIN) {
 			/* reset to search from the last address */
-			rcu_read_lock();
 			vma_iter_set(vmi, from_addr);
 			goto retry;
 		}
@@ -496,7 +483,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 
 	/* Verify the vma is not behind the last search position. */
 	if (unlikely(from_addr >= vma->vm_end))
-		goto fallback_unlock;
+		goto fallback;
 
 	/*
 	 * vma can be ahead of the last search position but we need to verify
@@ -506,14 +493,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	 */
 	if (from_addr < vma->vm_start &&
 	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
-		goto fallback_unlock;
+		goto fallback;
 
 	return vma;
 
-fallback_unlock:
-	rcu_read_unlock();
-	vma_end_read(vma);
 fallback:
+	rcu_read_unlock();
+	if (!IS_ERR_OR_NULL(vma))
+		vma_end_read(vma);
 	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
 	rcu_read_lock();
 	/* Reinitialize the iterator after re-entering rcu read section */
-- 
2.56.1.987.g2ec0ab4260-goog

