Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442030;
	b=coy+1rJENZQmVmp0l3FlX1W+3aedrRREP/j0jaf76ZzzoX8FYG/SNNgUXEUFC8YHfrtz
	 E5ObDCUV/UGy8b4bkVWK7zJfHpFmKxixdKUX2YG+FIbBzXAM5YXtOXeXkFg3FapagLNh5
	 IIS5q6HWPKjXrFAXhjlhnPLdierTmgy2jJaLPK2vJdc0SE5BJAHjNT6I6ny2rDuhYnEo5
	 jbnkQOuWtCqRhCNmA5It/n+T/KC5YIrmR7Y6Fa+vkR3h5KCxFQAkHzW8tmEHdUsUd4rtw
	 tEcJIzoPGf1OIv6xAt+NJ2LIm2bzoyczEbTsjtO+BS036B4UBGArDxAIFCtj5eeLFTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PYRw6iS+2X5CJ0LVnygvmyqITKQyySdL6W8ilNONRHg=;
	b=VCqDFJnDhs7VDfXELi6Qe9z1mxJsm04DShb/8MWlQr42iIK8bG1T/yDofHb4TmezQ31P
	 jRsNdejRbPSihiU2WB7YkRJDbTl4FYO5oF3lFX+esNL7VB6U5bU/ztP/g3NntJSj/JqQS
	 vxHDRX7FI6ss7JEqtxwbmrFAZS1gp43h4y2+XniQvhq4f5pP7FiZ/1HptSXQrgUgBhEK5
	 xom/6jbzGBVatK8OnP4wTTxqerY8YE0RobBZBZUUmShkmi/R4X1ww0+Sq0hKVaLPi+eDd
	 jpvVFY1IyTZFSVvaNsDhHSY5tPYjdUXSUvBbix44iR0frTXjD+/3YwdHMuLIhSJJYdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNrfl3pD;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76267606A32F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 03:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76267606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNrfl3pD
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b403511a3eso266186a91.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 19:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442030; x=1797046830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PYRw6iS+2X5CJ0LVnygvmyqITKQyySdL6W8ilNONRHg=;
        b=fNrfl3pDNz5fg4jKWD3WZRlvm8tisyOPxZa9AvoqWqkwf0cjHusrLQL/0PU3qNS8HQ
         vK3HmyqMk1u0jigKaFZyd6V+t3mIoJ1aXzdLB03vrbNXUMVSOrooyYoZNtX8m9F+DqSU
         5hOthW0w3JRqPPdqyw+ErQJ1apOINNySmVmvx2VAkDSHRBkgYRo9jhjzV3EzYNtLbq9C
         qOs2pt8ebBTZxP50u5FNtugSMN0JkX9+n6qjtM1QDezN78n/9TFFT5kZxTvrgujL5yp1
         KfovBoNJsQ96UEVZlvIy0gQ1qGiDMpvOFTYcZTEQqfjRlRO1xPghaf9D8PIWwwz4hvZ5
         cuoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442030; x=1797046830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PYRw6iS+2X5CJ0LVnygvmyqITKQyySdL6W8ilNONRHg=;
        b=01f0OdV8xigdXH4GZEMbFCdIDO+0u7zkg6niBPO8pvK/1aqXvbrqb/3mpeagpT4BG1
         sZlM+mJ00oyqFqNzDcEzMGHWLR/3/gHQzs8ct9WZyh3EIhTGjxiuHeUg69/pkSoF4813
         GjVdwQUuQQLMo8wPrb+DWQR6zo8+RJuuSpJkPGB/P/ykfxLFZTvyzC/lQCs/fWCmvE/B
         HNL91JU4pmaFxRm4cn8FQZp6POS+gdAIGjbEEwgWrdc4mp6r7uMyMPgS0R4AsR8bXRyJ
         Zg242wwz8agjJWnFFb/KldaxvBsT87xmcDdReSk/HmYT3ShwAZ0sd7rPFxJhGLvM62r4
         04qA==
X-Forwarded-Encrypted: i=1; AL+hErGxsLhlTxczd6CElRYIgVInYNb0P7yukPzmZ9Gi60at4I4nWHzDVNVlqKyca7a4W9XCNmE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEVqt+9DrWPtc4/Ubrt7EfL0PkxFH54kclXNUs+MF9ydsQPTja
	Q+tv/bReOhCm8Cpenuzpce7njvkvW2q8u/5AXftR6nKpcRAo5SqmXdJR
X-Gm-Gg: AZFdTZdLY3gSP8k7+eZl7gYCoqK2/JXF9kdbNDIrlycCsgG+gJqNgyspZKiOP5VUpFQ
	UV8Ionun9KL0hLszgbTKGkJ02IuTFaGmyF8h/BKEMNOnn6CqjXZ/KdKtLPyX7H9EirOzugwRSND
	BDOj7ucl0ee4uRqZqvr0tkkA1+65AY9M1pVYpFucAIFGVu7wmjZ6pm2v5U5eJlUqHm5eyivD1OA
	Rd06Zir/a6CCkzCz+MuhfjvczvJRrC7BZ7cZ9U8XixANVrv35t+oGn2ef/TEFg3gfMX5vpYzOz2
	a9Fgk6L5aB0ib5zxD8b7Wm0oBoj3kQ4fkf+5v6cR5eRzgWdCDuz4pS+JU3Fe0NBElrCY8xoMS9m
	CJ/YNcZMzGno+Mst6DDJYeNS0lvwbF6ixdiKWqEPzaL/itTfXFif+nHAKb0BGG6LtKxoHbBjGQc
	wrv6QZOPVej+rD1eMCH+WpyGex0feFD4NOKbjt4hWWPI+lW8XU+QmkV98QiyCUW5RlQL2b9/IRG
	y3d6OOWLZMSwkt7aEtzycIehmA9361xUjqnlNqdpeLFsJCfP1eFlu/Ae5rV9902CeQFIA0SKFIN
	vmZSPk3lLOZMZ/S1ZYb2pFAns5rLgkfMvP7kIi2CD6i0dsXm5Pwf01W5fX277cI=
X-Received: by 2002:a17:903:2acd:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f1e7fa89famr22712755ad.0.1796442029648;
        Fri, 04 Dec 2026 19:40:29 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941896sm21423225ad.52.2026.12.04.19.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:40:29 -0800 (PST)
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
Subject: [RFC PATCH 2/2] bpf: use try_lock_next_vma() in the task_vma iterator
Date: Sat,  5 Dec 2026 11:39:51 +0800
Message-Id: <20261205033951.1811578-3-hanchuanhua802@gmail.com>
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

Commit bee9ef4a40a2 ("bpf: switch task_vma iterator from mmap_lock to
per-VMA locks") made bpf_iter_task_vma_find_next() open-code a
lock_next_vma() without the mmap_lock fallback, since the iterator can
be called from contexts that cannot sleep. It finds the next VMA under
RCU, leaves RCU, and locks it with lock_vma_under_rcu(), which looks it
up again from the root of the VMA tree. Since the VMA may have changed
in between, it retries on failure, advancing by PAGE_SIZE when the
range it saw is stale, to guarantee progress.

try_lock_next_vma() does the same without the second lookup. It locks
the VMA the iterator found, and when that VMA has changed, it looks up
the same address again with the same iterator, which only moves
forward, so there is no stale range to advance past. Use it, and update
the comment that says lock_vma_under_rcu() checks vma->vm_mm.

As before, the iterator returns the next VMA it can lock that ends
after the previous one, and skips a VMA it cannot lock.

A microbenchmark measures the lookup and locking cost of the
iterator. A debugfs file, not part of this series, runs a copy of the
old and the new bpf_iter_task_vma_find_next() alternately on the mm of
the calling process, locking and unlocking every VMA in turn as the
iterator does, and reports the median time of a full pass. The process
maps single-page anonymous VMAs, alternately RW and RO so that they do
not merge, which is the worst case for the lookup. On an i7-14700,
bound to one P-core with the performance governor, the median of five
runs in one boot, with the range of the five in brackets:

  VMAs   before               after                change
  50023  3740 us [3729-3749]  2272 us [2246-2284]  -39%
   5023   343 us [342-344]     197 us [197-198]    -43%
    523    31 us [31-31]        17 us [17-17]      -45%

Per VMA, that is 74 -> 45 ns, 68 -> 39 ns and 60 -> 33 ns. With turbo
disabled, the change is the same, -38% to -45%. Making every second
VMA PROT_NONE gives the same results, since the iterator locks every
VMA either way.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 kernel/bpf/task_iter.c | 44 ++++--------------------------------------
 1 file changed, 4 insertions(+), 40 deletions(-)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10b..a12c125eef9d 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -941,53 +941,17 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
 	return err;
 }
 
-/*
- * Find and lock the next VMA at or after data->next_addr.
- *
- * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
- * containing a given address but cannot iterate. An RCU-protected
- * maple tree walk with vma_next() (mas_find) is needed first to locate
- * the next VMA's vm_start across any gap.
- *
- * Between the RCU walk and the lock, the VMA may be removed, shrunk,
- * or write-locked. On failure, advance past it using vm_end from the
- * RCU walk. SLAB_TYPESAFE_BY_RCU can make vm_end stale, so fall back
- * to PAGE_SIZE advancement to guarantee forward progress.
- */
+/* Find and lock the next VMA at or after data->next_addr. */
 static struct vm_area_struct *
 bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
 {
+	VMA_ITERATOR(vmi, data->mm, data->next_addr);
 	struct vm_area_struct *vma;
-	struct vma_iterator vmi;
-	unsigned long start, end;
 
-retry:
 	rcu_read_lock();
-	vma_iter_init(&vmi, data->mm, data->next_addr);
-	vma = vma_next(&vmi);
-	if (!vma) {
-		rcu_read_unlock();
-		return NULL;
-	}
-	start = vma->vm_start;
-	end = vma->vm_end;
+	vma = try_lock_next_vma(data->mm, &vmi, data->next_addr, ULONG_MAX);
 	rcu_read_unlock();
 
-	vma = lock_vma_under_rcu(data->mm, start);
-	if (!vma) {
-		if (end <= data->next_addr)
-			data->next_addr += PAGE_SIZE;
-		else
-			data->next_addr = end;
-		goto retry;
-	}
-
-	if (unlikely(vma->vm_end <= data->next_addr)) {
-		data->next_addr += PAGE_SIZE;
-		vma_end_read(vma);
-		goto retry;
-	}
-
 	return vma;
 }
 
@@ -1020,7 +984,7 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_vma_next(struct bpf_iter_task_v
 	/*
 	 * The verifier only trusts vm_mm and vm_file (see
 	 * BTF_TYPE_SAFE_TRUSTED_OR_NULL in verifier.c). Take a reference
-	 * on vm_file; vm_mm is already correct because lock_vma_under_rcu()
+	 * on vm_file; vm_mm is already correct because try_lock_next_vma()
 	 * verifies vma->vm_mm == mm. All other pointers are untrusted by
 	 * the verifier and left as-is.
 	 */
-- 
2.34.1

