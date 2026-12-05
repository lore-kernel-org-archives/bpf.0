Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442023;
	b=fHnmkXiOkIhNM8vHMRnK0dCxB7oTwCq547jZQnweMWx3ej9DVXcVIKaoxC7IIhVbObcX
	 pk7ztQyIHg4pN0GENiLkIt7ijNRb1yZB5Fzew7xd8GJionGkfzxBTvn4PPIHGHrVXCzoD
	 mA4idPJ6ILySOdPbHfrHJB+75j6heHKOduVrQScZedvPJBrdKNEh2llsfCaVFcEKK4hWw
	 Q9tugKed6xiGysgY34Ktkvg11OeaNGUOcsNhOAgrCizjkJyfLpGQmqXuU1HGjX+JbJ+ak
	 9aFeJIQ1YEhZJNXFbculUCxfKVJ7373Y1h8sX2jIttpKcPIhu2AM4unyk0KP33Ek5rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G3VYR6cFcRsMyes3FEA59VLOVG3zsyjGATLKISLcEIY=;
	b=CIV8FWFFXFCg/aQSyS6QLf1F8UWrtUX2g0yMDSXACmm6LEKtbC5pCE8UaKyQE7cR8IEs
	 wPiMcjRW8CwQZpssqWBdz/iQyfjG0w/Lbo0QksIG1bQOe8PZ9X1qZkQ6oZirLq17AvgkX
	 V1dybWAlBjPiIbcZlj9no5ITuWVUhjtOLionHXCcoBJlmIKgVJPZWDoC+kIEiRRdrN3su
	 zyR6IbqxN2m1XO+4c1lyKfqtQbd7hbHURpEiwOGVQxtaiwgktReIsULALWQCW2KrSIwaN
	 NxGSQEMyRsP/tUDAna3Okh/2dKwEquo/UzA1pv3fiXjGpzNH5f2pFSG+PRqCjf6renA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyORIX5V;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3EA606A32D
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 03:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D3EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyORIX5V
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b626b43b0cso14200a91.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 19:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442022; x=1797046822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G3VYR6cFcRsMyes3FEA59VLOVG3zsyjGATLKISLcEIY=;
        b=QyORIX5V4UUtj2/5SjcL//wMKnQtwJ//ll/SG6dRJUlpT123JLUaCq5Sz+wTgssUEk
         AhhJwzqFyfQnmMA7ZBVEl+h2RYBjnAER5OiQhZKZW6+Z8WnXvc6nWChzJ/LH3ikzaVTQ
         nNoFiHv07Oit8dkKX3B2c3H8tbNv8rPHXE4MfCmjt0IPBiSvt/d/s8SWx5xllNjA9VpE
         QpGyPAxIioWPLUlm+K1sLf/Xl34euIOCohAURFvOcyEmTKo2fyU7GelG7m4o5hQlwys4
         jbjHmnVfdAMQUObZFjbTj91+ULwfzTkuxgZUjAjhfBZzGX/A4fTF2sUPQLXFjUk1dp9S
         rXiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442022; x=1797046822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G3VYR6cFcRsMyes3FEA59VLOVG3zsyjGATLKISLcEIY=;
        b=bxWq/JwlP+7E+4lVVC+h1po/PQ0xSR/5nB1uImZuRNEH1FvAMfpBy1ps6PMbLVgZlT
         rCavNnmL43mXdsnbH11MvdBatvOUMOo2rYIYSjsE1H9Dxo4dnCrA5XohjsJq9L/iHfCW
         q1u3PuNiS6LlNNDxvgsJASOwq+xcjqTN7KPNNEcL0BRoRGvRdDXLz8QBN09IN0BHO2BV
         5jNkjeK++pQjgoqvBTjsQ8WPfgi4WxMF8XD1ui8tJvWQ8v2SRFWXOM59kN97UboKWrpn
         Hnq9mFDAOG27Z+MNs+vutLmyyUiugTqtMiQ/JIOz7hY4cSV5MBrZuUogxyVWTzwh2m7f
         5FrA==
X-Forwarded-Encrypted: i=1; AL+hErFpWfLd5JN73+MJJ7UPsS/yw20AmKShGlA+ZOBU0q5vN6XeceLe96XjvMflMpFOb0BO3EQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtp8RT78ixaPP1XXai1DgApq/iF0lS6aktWm3D5B4jvjs5Yxuf
	JdpE7Ctx+hNC/NqE/beOTynn+98dQu+fxp7n8qqeAl2h9OZL5Gc/4lcs
X-Gm-Gg: AZFdTZdZI2JfoATQ/Dk8fuFZgeli+qkYP0upZdGhDZFJvZFR1fj6c6tgxLfEKRLi53h
	hPpu/TSBVBjCJi1WqLS16SxCVu+wHgot/uBu2ghXogO6PWKSj9wcbXlQraJR0dS+yo5juvzr2Jg
	Ao9fsKDz1bRRPkpcWk02RneY062jj52c9/GKlUse7OYz1oeOvLEc0FWsHkBpqCKXUgH68xWrOMd
	w+3uM85PXQk2+GAWKS6q7bo+JKFMRn1fNMYEPrrWV9CeEy6ebn1TwRr4+5Y6Du+D1BU9/EhOdl2
	ngp+Dymix3dDkcI3LajZas8pLd+JEbpNjKt8XMJG6X+G3f04/CU3ZBaQtnlxEkvFjYt6bvgj4Wk
	sLdkV2ZsJ3F0vGsJY+st+GiWB86UX+a+99bs/XDVqSYntLkdfiOPmaV4ZeyUGCgOksLzitnQ23j
	8gDdM7ZXpVKzTkVJtT0ZD69WkvVintG8LBgXPvqHE28avUISxlVChRKlHWl+HSbmgrncpyV/xGt
	r4C8a7V5jSo0HM6MT6YZbpmn6puc/WvERfpP57XciE6JRt2zHLKzaN/21Czs01RuJIsydhcW1vH
	yqqUPWGvVNjGi1OvOLqYxL8LTpZp63sWjrm06fItZ6YQa1QhLtgUNU0sztEbLNk=
X-Received: by 2002:a17:903:2ce:b0:2f0:33d8:f88d with SMTP id d9443c01a7336-2f1e7fc1735mr23099045ad.0.1796442021717;
        Fri, 04 Dec 2026 19:40:21 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941896sm21423225ad.52.2026.12.04.19.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:40:21 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Jann Horn <jannh@google.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Barry Song <baohua@kernel.org>,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
Date: Sat,  5 Dec 2026 11:39:50 +0800
Message-Id: <20261205033951.1811578-2-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Chuanhua Han <hanchuanhua@xiaomi.com>

lock_next_vma() iterates VMAs under RCU and read-locks each, falling
back to mmap_lock when a VMA cannot be locked or the tree may have
changed under the iterator, so that no VMA is missed. Some callers
cannot take mmap_lock, or would rather skip a VMA than wait for it:
the BPF task_vma iterator can run in contexts that cannot sleep, and
open-codes such a loop on top of lock_vma_under_rcu().

Add try_lock_next_vma(), a variant of lock_next_vma() that never takes
mmap_lock. It continues a VMA iterator up to an end address, and
skips a VMA whose lock cannot be taken. A VMA being modified
concurrently may therefore be missed.

It read-locks the VMA found by the iterator directly with
vma_start_read(), instead of looking it up again from the root of the
tree, as lock_vma_under_rcu() does. vma_start_read() leaves the RCU
read side critical section on failure, so take a nested one around it,
and the caller's stays held. If the VMA has been reused by another mm,
vma_start_read() drops that mm with mmdrop_async() since
commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
vma_start_read()"), so its failure path no longer runs __mmdrop() and
takes no lock such as pgd_lock. try_lock_next_vma() can therefore be
called in the caller's RCU read side critical section, in which the
iterator stays valid across calls.

The VMA locked may have changed between the lookup and the lock. Once
locked, it is still in the tree, so if it still covers the lowest
address of interest in the range it was found in, nothing can be
mapped between that address and its start, and it is returned, with
the iterator moved to its end if that has moved. Otherwise, for
example if it was split and another VMA now maps its start, that
range is looked up again, as when the VMA was detached. Only a VMA
whose lock cannot be taken, or mapped into a range already searched,
is missed.

The next patch converts the BPF task_vma iterator, which makes its
lookup and locking about 40% faster.

Suggested-by: Suren Baghdasaryan <surenb@google.com>
Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 include/linux/mmap_lock.h |  4 +++
 mm/mmap_lock.c            | 62 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)

diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index bada7a03ddf4..792139aa4294 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -556,6 +556,10 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  */
 struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 				     unsigned long from_addr);
+struct vm_area_struct *try_lock_next_vma(struct mm_struct *mm,
+					 struct vma_iterator *vmi,
+					 unsigned long from_addr,
+					 unsigned long end);
 
 static inline void vma_assert_can_modify(struct vm_area_struct *vma)
 {
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index c7261f980cef..7d542f5d6d3f 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -522,6 +522,68 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	return vma;
 }
 
+/**
+ * try_lock_next_vma() - Try to read-lock the next VMA, without mmap_lock.
+ * @mm: the mm_struct of the address space to search
+ * @vmi: VMA iterator on @mm, at or before @from_addr, used under RCU
+ * @from_addr: the lowest address of interest
+ * @end: the end of the range searched (exclusive)
+ *
+ * Unlike lock_next_vma(), never take mmap_lock: a VMA whose lock cannot be
+ * taken is skipped, and the search continues after it. So a VMA being
+ * modified, or mapped into a gap already searched, concurrently may be
+ * missed.
+ *
+ * Context: RCU read side critical section, which stays held. Does not sleep.
+ * Return: a read-locked VMA overlapping [@from_addr, @end), with @vmi at its
+ * end, or NULL.
+ */
+struct vm_area_struct *try_lock_next_vma(struct mm_struct *mm,
+					 struct vma_iterator *vmi,
+					 unsigned long from_addr,
+					 unsigned long end)
+{
+	struct vm_area_struct *vma, *locked;
+	unsigned long found_from;
+
+	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
+
+	while ((vma = vma_find(vmi, end))) {
+		/* the lowest address of interest where it was found */
+		found_from = max(from_addr, vma_iter_addr(vmi));
+
+		/* vma_start_read() leaves RCU on failure: keep the caller's */
+		rcu_read_lock();
+		locked = vma_start_read(mm, vma);
+		if (IS_ERR_OR_NULL(locked)) {
+			/* detached: look up what replaced it */
+			if (PTR_ERR(locked) == -EAGAIN)
+				vma_iter_set(vmi, found_from);
+			continue;
+		}
+		rcu_read_unlock();
+
+		/*
+		 * Stable now, and still in the tree, but it may have changed since
+		 * it was found. If it no longer covers @found_from, another VMA
+		 * may be there now: look it up again.
+		 */
+		if (unlikely(locked->vm_start > found_from ||
+			     locked->vm_end <= found_from)) {
+			vma_end_read(locked);
+			vma_iter_set(vmi, found_from);
+			continue;
+		}
+
+		/* it may have shrunk or grown at its end: resync @vmi */
+		if (unlikely(vma_iter_end(vmi) != locked->vm_end))
+			vma_iter_set(vmi, locked->vm_end);
+		return locked;
+	}
+
+	return NULL;
+}
+
 /*
  * Called with mmap write lock held after mm->mm_lock_seq just overflowed (and
  * therefore zero), with all VMA write locks now released.
-- 
2.34.1

