Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523090;
	b=Dw2Ho6MObabelGnxLKlYALFsSBqWSQ+H/UjTbOkD284/yCTQ5tDNLF3yWNL/pl05XoZg
	 Wl9PLRarReURFlZLOd2yw73iq7dD+Nb0lwaNsg1CLiTgj0ZkxxHcbauy6v7+x98+VaRJ7
	 T6wWe9YTGbkXfP90ZasxqcbK+TgJCJdDQTAr/eGMosB2zMLCce3zIiRC1k9RYThT+j7pi
	 0savVEIVpj0bEZTxFPxCXmBo0t7Nsj8rrcm3Nu1MvzGranYCUCD1YfM5SVPwO+ebL7vKU
	 un4ZgN3s78XeGJnvttaXBC93+eAnCLKoMBrKaW/eprSbShSw5y3jItn6G+hk3cHUlfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7F8SDuZzuJR67kOaZDfLf/TFsYKxaaghCpfX7QLYnoA=;
	b=pndBeB/Gb5VT8FX5DT/vgWheUCZuW30dIh3U5J15U3/XyQNYxpsHBqcpeBHwtDw7TurO
	 bGVpc/snsm9aP/EUypUIOcAXYbe7hNJxI7Z3KY0IaYYkJiKJiKkPP8o7FeodKdvwN8BPl
	 t1QcaF36m3Byv1DzbEkvOmRbJZf5YdkYN49dRBAol4C9HzXmQDDEdPf9DpuOmVC7CxNqX
	 gglzeuH0ucerQLL6/rT84j/+diSNiSi/mU7pyOydTfT66NRG+lvK0S/AUyq8fNx3UR5xk
	 JHTg9g6k4wwGO03F0zZSwXekrm6l9Ve+fjpC/4MM+/JAgK+cws5sOei7A7eRVVzBDAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ig/QQHe8";
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249AC606A334
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249AC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ig/QQHe8
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4a41f46d629so987221b6e.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 07:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523088; x=1798127888; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7F8SDuZzuJR67kOaZDfLf/TFsYKxaaghCpfX7QLYnoA=;
        b=ig/QQHe8HR1aKkSLuNHF0kY941tLzLhwOMy2QF9Zk7+XBqldCbYaItcHHZ/VOimQbH
         4ntHKPr6oqBwL/Uf7lRLkWMVAhhIpC8oZ+jEtqqXG9qNewl7zVk31rhjv1LHEOAjZQ2j
         0TtlQebLiJQ7aWCEETNTscbw8nMT3/l0WT4Z31cgmY1k/EXuLs4AexxnO6+kT3E5yxRQ
         rEluazwgwvoAeTkoffL/N1eb0yM1SS0e9iTr9ddNHR0Gv7ncnSvpS+BwbL1cOlKGyVxb
         0cPdwbmUY7BdTJOL0zIPHsGiokwZBDdzU9+iP9xOtgM0nDIamPxe0y/FzP69IDd9/Twl
         T3Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523088; x=1798127888;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7F8SDuZzuJR67kOaZDfLf/TFsYKxaaghCpfX7QLYnoA=;
        b=wvPqRR0VPVjWhxGIH8QL+iPLTj11T6k34BxaI8id2CVEmzDuwG4f2q32qWqhiyE2Cl
         eBtZoty8qFHafpIkUs1g/hzdV3O8QRPKtvcoYVflZ+EXjGbNf86EpzTsBMAxNUBC6DsP
         8JXGWqfx/FubVDH5hHL4eFDAA7+txVrMI/QfXDRCl7vrYWO7qV8CIPM0aw0Gtp8kObNK
         EmsHwihHU4NpZjf/VmvTHi9LAPsA+wmL/jeEZbpE1f7rgHo+xHRMKzPPq6sEaK5GhVug
         u27ncO8ItX6z11TFPEZHGnFGHnAaq/xOYpttD6TfErwCrmh2dmV2GVdQeFY0lMcgt6s6
         KaLQ==
X-Forwarded-Encrypted: i=1; AL+hErGNivZBWzXTy3HAOa3Qlzp3y/MN3I9p60gPM2pRAcX7MOv/a9yr6wQoCs+w6tuzfecDhMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH7OO8yN53T4QOpEsBHa3OLtfEXo6IrfUuFGjNbG2KFRFO6pVb
	snez3kf0TnsCnc7NUOVqeeV2So+fC/bIbsFHgBeEosWi41PBBghIt91BFHVKh7+KAl8EC8S8JJI
	LkUPFWQ==
X-Received: from ilhh16.prod.google.com ([2002:a92:d090:0:b0:555:286b:8b92])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:14c4:b0:4f0:1b0b:4dae
 with SMTP id 5614622812f47-58272c9e3a0mr1644450b6e.20.1797523087730; Thu, 17
 Dec 2026 07:58:07 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:52 -0800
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
Message-ID: <20261217155756.3506853-2-surenb@google.com>
Subject: [PATCH v2 1/5] mm/vma: do not drop the RCU read lock in vma_start_read()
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
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

