Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214897;
	b=LZumxdIC2+JGHSOAZmsEkANl8yZ6tgXuSK7G+EHV/qR3KGVV6si+9xT4hMltjo0Mao3V
	 znBP9eU2WY/eszOxUTGdQrtWTrxuTrPmscVzheSLYz9AICel6Y1rcL1bn7yeU+BVr5WTx
	 u/T7ss23iQN6ttpVg4+xn0NQPNtI1mSdV0uJ0rzCH+MQZE3dG7FSsc4IXyMwn3E7tRjwE
	 1SxWQegEDHsdrxKduoVnGMeZs88aWBSuGb63ORuo3IRamexO4DaapJaWfIooMPpdgTH7P
	 tGGyWtJnD1x1qZwt52sgw2Rcmv11ceTqyqUbiRQrCAqdj0kfeK6iDzouucDizJ56SXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+Tv5QnPglRyJHMIxPLn593lXP1E/Ux8gJjEpgo7rJ+A=;
	b=FW0YZuNarYz3zV3BYNDvh24gv49tFukNdlIMB87HWRC40JnMFE0LMHnXaN3hI6ENOjHb
	 x3EQQkRek2kUNJDQKISnw0xjZQBYAwflVSug9YozZMZventQ+itsOQgnsmm/u6RA0oPf7
	 hfl0+UvYmQoTBpB1qcnCDPeJmU9DL+U2yHimHoarKS7JO2LCd/glVEfhNbIu8kbekqIIZ
	 ZhzQyKyQGScNaDr4vEzBvMSFayh209eIk2M8BZ3xHneAN5OSA4wQTle6r3Pj8zc+QGLME
	 CJBNAjIEZl1O1SFrtSZv+p7JNYu7GZJ4EvMDawK2DrukKCI0XSntsfsWRRIgYQUU0/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hj2JDea6;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1DC606A689
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 02:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F1DC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hj2JDea6
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f5190fso1065864c88.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 18:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797214895; x=1797819695; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Tv5QnPglRyJHMIxPLn593lXP1E/Ux8gJjEpgo7rJ+A=;
        b=hj2JDea6/R2jHZQee/xyyE6wn13/xMkIpyULpTYLt5KnMg7gOUkJXDmS32keZClw03
         jVBzShG3z2S6pvAZ8l6SR87T4FJhYyeLoEQIqV/mWfW6uHAUNRIqQUESZVJiRLyp7i0m
         EqKk/254Pze9HL2Utd4NKCQxZO+VlkTqA0LjqseVFt0o42mR6rcIRtAhrj87R7XNBukN
         iA56RNdyTswGDV5gxFwYPDvDmR1SZtWLh0Ywa6okdrSjSzXd3yNxTeDCguXOwrKb21Ng
         5xTXdF5xXr3qprUUJPDfz0puhq+ThqX0w41r3wCGdKUl/y6mmYkDnr2qhEy3XTRN5XRg
         UTUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214895; x=1797819695;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Tv5QnPglRyJHMIxPLn593lXP1E/Ux8gJjEpgo7rJ+A=;
        b=owQ1T32gZsGmDOtiI/MLMYb4W/L5OllKX3yzs59N0629Ygqy0XKK2/hFEhh23s4SW+
         ZRXX4MCOp6nh04QD6gr1wGXOHsWW3z61lhfcoyxxyvpFMxMAbUYD5R+ruyXALHXssNSd
         LhL9JmLohp6ilB0rsFE5davpBBZb1ylV7EBTrUm0KCtbNR+f9A1xrLzDObaYsI1fgXUh
         9j6a0IlelWDNny3HTGCC78kC/MNbbeTzw0Fm7812gjG/ST7R+xx0CCcu71pKxUIRXBPK
         Bd3MzUmiRz3B99+g0cnFihxszRZoSfR0JkRcYfsR6wQCbcbPp4QXpNxecgHWINuBjnpW
         NsCQ==
X-Forwarded-Encrypted: i=1; AL+hErHh48P4moHyIuSn6fHaew4yp9GxTmOTwSMPGNyFPiZhfxNs1swMqiSvrcxHWO1Qe1iuX3U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9ze9wZr9hLsp4PHAWMifGXU4ygJ9mUOXciJFUria5+DZNrU2M
	WXmSbfb/Qpo08OGNdGX0nCqzs0YjsptR0Zod74GjT3nx6IWGyM/LfBV/6k5DBOv8fLMa3fSoWYp
	9TycwFA==
X-Received: from dleb20-n1.prod.google.com ([2002:a05:701b:4254:10b0:1b6:1fc3:df7d])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6995:20b0:1b7:72bd:c9b8
 with SMTP id a92af1059eb24-1b772bdcb30mr1013649c88.4.1797214894945; Sun, 13
 Dec 2026 18:21:34 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:24 -0800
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
Message-ID: <20261214022125.150073-4-surenb@google.com>
Subject: [PATCH 3/4] mm/vma: add trylock_next_vma() for iterating without mmap_lock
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
the fallback. It never drops the RCU read lock. Where lock_next_vma()
would take the mmap lock it returns an error instead:
- -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
  iterator left at that VMA so that the caller can skip it using the
  new vma_rcu_iter_last_end();
- -EAGAIN if the VMA tree changed during the lookup and it should be
  repeated.

lock_next_vma() is now a wrapper around it which adds the mmap lock
fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
is now called before the RCU read lock is dropped when falling back,
rather than after. This is safe, vma_start_read() does the same
(calls vma_refcount_put()) on its own error paths.

Convert the BPF task_vma iterator. It keeps its policy of skipping VMAs
it cannot lock, but now takes the end of the skipped VMA from the VMA
tree instead of from the unlocked VMA, and retries the lookup instead of
returning a VMA when one might have been missed.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 include/linux/mmap_lock.h | 12 ++++++++
 kernel/bpf/task_iter.c    | 55 ++++++++++++++-------------------
 mm/mmap_lock.c            | 65 +++++++++++++++++++++++++++++++--------
 3 files changed, 87 insertions(+), 45 deletions(-)

diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index e42f391a8ab7..cd5cf930c457 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -549,6 +549,18 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  */
 struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 				     unsigned long from_addr);
+struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
+					unsigned long from_addr);
+
+/*
+ * The end of the range occupied by the VMA the iterator looked at last. Meant
+ * for skipping a VMA which trylock_next_vma() could not lock.
+ */
+static inline unsigned long
+vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
+{
+	return rvmi->vmi->mas.last + 1;
+}
 
 static inline void vma_assert_can_modify(struct vm_area_struct *vma)
 {
diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10b..202c715b7a2a 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -944,48 +944,39 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
 /*
  * Find and lock the next VMA at or after data->next_addr.
  *
- * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
- * containing a given address but cannot iterate. An RCU-protected
- * maple tree walk with vma_next() (mas_find) is needed first to locate
- * the next VMA's vm_start across any gap.
+ * This can be called from contexts which cannot sleep and which might have
+ * interrupted a holder of the mmap lock, so lock_next_vma() with its
+ * mmap lock fallback is not an option. Use trylock_next_vma() and deal
+ * with its failures here instead:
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
  */
 static struct vm_area_struct *
 bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
 {
 	struct vm_area_struct *vma;
+	struct vma_rcu_iter rvmi;
 	struct vma_iterator vmi;
-	unsigned long start, end;
 
-retry:
+repeat:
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
+	vma = trylock_next_vma(&rvmi, data->next_addr);
 	rcu_read_unlock();
 
-	vma = lock_vma_under_rcu(data->mm, start);
-	if (!vma) {
-		if (end <= data->next_addr)
-			data->next_addr += PAGE_SIZE;
-		else
-			data->next_addr = end;
-		goto retry;
-	}
+	if (IS_ERR(vma)) {
+		/* Skip the VMA if it can't be locked. */
+		if (PTR_ERR(vma) != -EAGAIN)
+			data->next_addr = vma_rcu_iter_last_end(&rvmi);
 
-	if (unlikely(vma->vm_end <= data->next_addr)) {
-		data->next_addr += PAGE_SIZE;
-		vma_end_read(vma);
-		goto retry;
+		goto repeat;
 	}
 
 	return vma;
@@ -1020,8 +1011,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_vma_next(struct bpf_iter_task_v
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
index 83dda71b59c4..259fa11d96b0 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -456,8 +456,34 @@ static bool vma_rcu_iter_may_have_skipped(const struct vma_rcu_iter *rvmi,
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
+ * Return: The read-locked VMA, NULL if there are no more VMAs, or
+ *
+ * ERR_PTR(-EBUSY) if the next VMA is write-locked, or ERR_PTR(-EOVERFLOW) if it
+ * has too many readers. The iterator is left at that VMA, so the caller may
+ * skip it by continuing from vma_rcu_iter_last_end().
+ *
+ * ERR_PTR(-EAGAIN) if the address space changed during the lookup in a way
+ * which could have made it miss a VMA. The caller should repeat the call.
+ */
+struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
+					unsigned long from_addr)
 {
 	struct mm_struct *mm = rvmi->mm;
 	struct vma_iterator *vmi = rvmi->vmi;
@@ -472,11 +498,11 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	}
 	vma = vma_next(vmi);
 	if (!vma) {
-		/* No reason to fallback if nothing left in range. */
+		/* We are done if there is nothing left in the range. */
 		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
 			return NULL;
 
-		goto fallback;
+		return ERR_PTR(-EAGAIN);
 	}
 
 	vma = vma_start_read(mm, vma);
@@ -492,12 +518,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 			goto retry;
 		}
 
-		goto fallback;
+		return vma;
 	}
 
 	/* Verify the vma is not behind the last search position. */
-	if (unlikely(from_addr >= vma->vm_end))
-		goto fallback;
+	if (unlikely(from_addr >= vma->vm_end)) {
+		vma_end_read(vma);
+		return ERR_PTR(-EAGAIN);
+	}
 
 	/*
 	 * vma can be ahead of the last search position but we need to verify
@@ -506,16 +534,27 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	 * not be there.
 	 */
 	if (from_addr < vma->vm_start &&
-	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
-		goto fallback;
+	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1)) {
+		vma_end_read(vma);
+		return ERR_PTR(-EAGAIN);
+	}
 
 	return vma;
+}
+
+struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
+				     unsigned long from_addr)
+{
+	struct vma_iterator *vmi = rvmi->vmi;
+	struct vm_area_struct *vma;
 
-fallback:
+	vma = trylock_next_vma(rvmi, from_addr);
+	if (!IS_ERR(vma))
+		return vma;
+
+	/* Wait for the writers to finish by taking the mmap lock. */
 	rcu_read_unlock();
-	if (!IS_ERR_OR_NULL(vma))
-		vma_end_read(vma);
-	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
+	vma = lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr);
 	rcu_read_lock();
 	/* Reinitialize the iterator after re-entering rcu read section */
 	vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end);
-- 
2.56.1.987.g2ec0ab4260-goog

