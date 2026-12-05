Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442015;
	b=ak99U85wEJexsAlyLyFs52QcL/IgzRNIxzq7/YHJtbgiqE/Ma3/DZ5TwpXcJqJMU/rsk
	 qr9Ubg530R5LeBmV2b7jxogXcm+QX7yuLp8D/pGrZ3NMPiaVdrDOlQemfTn7xYDANrV4J
	 VojlXy/Wo2VQnEFKYCCdkZ5A1yDdeEg3QHu3pIlSQpk1vHs2drES+hqaWXNIpxAzn9fCs
	 gd13iBe2Ay1w7gyVSQLBY368hSg4gU6b9cF+Q0QteN4TQfXEa//Rj2zvjgrCp/OHpaOLt
	 egbXe/38mWsleDgHEymO3T/gorDFfBHwYi5CVcB51xpwMoE6ba0pbe6Bw8zWN1siqvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BXyvyckh2nchJ4WSyBGE5o8OBCGB0fMMZnOwtKGUBkc=;
	b=e7Ri31swrsfu2EQiyVKB7qwK08kX6r3iM8MXjm+kKuSF+7A0ZZN9aofqgKOufF8ENte5
	 sx+8bqythqoDDI0PT98Iv2W9BEXrAFKmjtyr6QfCJ7UaKCqY5lQTq2VqOE2gOPO3rjKVM
	 Iny4tmwLEd+A/Iv8WcYDEbZMSUAlOKm8h9k5Y8wQqD0f1lCXtfJ+BC8umHGrudV2Ek9iz
	 7AMq/LJd+Sin2PoRMGdiLbg6+UUV/8RHrDVAKb8JmPbMFceFDnryBs8KHspXzSkyXYsoB
	 Yv5nRNd7PT4wybscVhVIOwMX2zNgbpMbVmGTsn8dhrr4NdO2Erfi17A+L4nrj+bXAJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+6zfAqH;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A95606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 03:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A95606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+6zfAqH
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b403511a3eso266137a91.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 19:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442014; x=1797046814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BXyvyckh2nchJ4WSyBGE5o8OBCGB0fMMZnOwtKGUBkc=;
        b=G+6zfAqHqfhn5bpD3/hTjO7Bjs6UgdPp/SoZigqBndUwX3UkE72Hf7a/NssVxpmT4+
         sXzmhlzqIAdjhSioaduwlrMJTKqacQjI04GILwee6VlL1ARARHJnU9qwhA6EHc/4+Beo
         JV70o3Z3t91mITFB9RcFVo9YL1G/idBIs37wWuadfMSPcqScJSYeT8tqtsd6V8Se0iE7
         MemDebI2VR8MupV54VSwLSqdCUsXW+QNQyWyHqE+EbfDEjUqi4rAA9yCzO6uXugMsvJ/
         WCRdm5RyS3HnHVirVIsz8Pf4IkJJAe1C1V0xksAuThKXzQBaK0jmjqVyyyBJvynLBRE5
         vVKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442014; x=1797046814;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BXyvyckh2nchJ4WSyBGE5o8OBCGB0fMMZnOwtKGUBkc=;
        b=H2iROVl4od0IoUfj9FsQ+qKJo3MOyHs2tiX1GPgCeCic1o8WpHMx8Z56oACcXy/UnZ
         kri4hEvqnoAsaPoSADmsrxziEJjiCFaQr+vAmoz73/aLBlodtMRaCAcB/eACJU1vN2e1
         Py27XXMmZCOtH73CoJ0fSLzqPMGDTFZU0RjkrQ4ohsnJb7F9EZNskZbdKPIicN7WzNht
         bPOm/pGwQPS6NgNaAKe4MdR3fp12Sv90ixHOWoAHNIB3taCdfepNaS5VgnhEkJ1zrgZz
         6jw5Ex/OmhrUb+ONnhlWnpRI9uC+fNkdrby7UrxiFsBPC2uoZ+M7no8AvfUKBZ77iUSf
         rVtg==
X-Forwarded-Encrypted: i=1; AL+hErHKYPuazpc7l9d8SiLKawPHGG7qZE6VuqSHK9o5H+CNv8HkCopoD3QkNWyWAvrdQ1QHdOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8sKRL7TIc7AzH8khcDHY73HvPLHoCNRkFZG4qdOaRLErWNy3F
	HOc+zgt93p8cHcjan4xMsz0BoO7qVXzeSadC/vtN1EQ9/3uBkYPBtMkH
X-Gm-Gg: AZFdTZdH/Rbv7bLDSAKBz1nvGESiaxFJ7dQkA/tjaJzzwt79GQ1Se9pJefXWXeijk8j
	U+1XAW6H7UJqihWX+PcS74R/SVhY/cTcQRsegJazDe8bE9GaNLegTAJxTq0Q+2Ni/iNcp7LUkpJ
	Q2J/1BmhUSoxkT1B0qpEEWo/b9oaIutlXbcF8S3l1LW7eG5Uv2XP4TfGcZp9QU7zy9Tisv8zYjP
	fn1uHkioBYzXovHwBSjK7xelDXN0OdKYTrcJQW8P1GTzHPxL1G17s2mQHyQ86B9MAAJR0tNH6Jr
	7TeEZAWtPl3Z7xjU2Z5aN5UDQohmGoF71LJdkeHWPSYr4mZygeVIP3cOOF6FTs7a5liNiyVlzC2
	grK0JKJL53HRbH6CcsoLyUev5umv984IzkOw0ciKIQyhJGLI32qkA4Mpr04WdvO9Kb5sOpLXdpy
	Zfu5JKChjL+csQBZ9q7PuaZRE/FpO5vA+NB5Pbv/q1TKX5d+ZI9pVIcOFfZlvQgP6GnUaUety9r
	W7m5KU8A8N5kzVEwnqFoiKVyB8hTLef0aLPUkiCfPgYID0FX18Vi2CyB5d8d1OOh3j6NJPpyHG8
	32xbqQjMkmQV/OX1S9V8Vs9L6IU4wGdMdr60xVEU3kFxDtVkONBY2Gk37rA2S9zD1A0+wIsWl+P
	emCWf6MAl
X-Received: by 2002:a17:902:e5ca:b0:2e9:6468:2005 with SMTP id d9443c01a7336-2f1e83c5bdemr26041075ad.2.1796442013955;
        Fri, 04 Dec 2026 19:40:13 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941896sm21423225ad.52.2026.12.04.19.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:40:12 -0800 (PST)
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
Subject: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF task_vma iterator
Date: Sat,  5 Dec 2026 11:39:49 +0800
Message-Id: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series adds try_lock_next_vma(), a variant of lock_next_vma()
that never falls back to mmap_lock and skips a VMA it cannot lock, and
converts the BPF task_vma iterator to it.

In the discussion of the RFC "mm/mglru: walk page tables under per-VMA
locks" [1], Suren suggested a lock_next_vma() variant that does not fall
back to mmap_lock [2], and Lorenzo suggested modelling it on the BPF
task_vma iterator and naming it try_lock_next_vma() [3]. This replaces
the vma_start_read_rcu() helper from that RFC. Suren asked for these two
patches on their own [4], to see whether they fit his planned cleanup of
the VMA locking APIs. I'm happy to rework or drop them in favour of that
work.

try_lock_next_vma() takes the caller's vma_iterator and an end address,
is called under rcu_read_lock() and never drops it, so the iterator
stays valid across calls. It locks the VMA the iterator found with
vma_start_read() instead of looking it up again from the root. Since
vma_start_read() leaves RCU on failure, it takes a nested
rcu_read_lock() around it. This relies on commit 44926897b6c2
("mm/vma: drop mm asynchronously in vma_start_read()"), which is in
mm-hotfixes-unstable, so this series is based on mm-unstable with that
commit applied.

Once locked, the VMA is checked again. If it was detached, or no longer
covers the lowest address of interest, that range is looked up again.
If only its end moved, the iterator is moved to the new end. So only a
VMA that cannot be locked, or one mapped into a range already searched,
is missed. The BPF iterator already skips a VMA it cannot lock, so it
keeps that behaviour.

Patch 2 has the numbers. In short, a debugfs microbenchmark of only the
lookup and locking, over one-page VMAs (the worst case) on an
i7-14700, goes from 68 to 39 ns per VMA at 5023 VMAs (-43%), and
-38% to -45% across all sizes, with turbo on or off. Under KVM, a BPF
program that walks all VMAs of a task with bpf_for_each(task_vma) gets
about 37% faster at 5037 VMAs (504 -> 316 us per pass).

Testing:
 - Performance: the microbenchmark in patch 2 was run on bare metal
   (i7-14700), and the end-to-end BPF benchmark under KVM on x86_64.
   Both only cover the uncontended case.
 - Functional, on x86_64 under KVM: the BPF selftests iters/task_vma,
   bpf_iter/task_vma, task_vma_dead_task and find_vma pass with
   PROVE_LOCKING and PROVE_RCU, with no splats.
 - Stress, on x86_64 under KVM: a BPF program walks all VMAs of a task
   in a loop while 2 or 4 threads split and merge random VMAs with
   mprotect(). No splats, also with PROVE_LOCKING and PROVE_RCU. The
   iterator resumes at the end of the VMA it returned last, so if that
   VMA is merged with a neighbour in between, the next VMA returned
   overlaps it or even starts before it. This happens without the series
   too, at a similar rate: with 2000 VMAs and 2 writers, without
   lockdep, about 1 in 10000 passes with the series and 2 in 10000
   without it.

I used an LLM (Claude Opus 5.5) as an assistant throughout this
series. I have reviewed all of it, double checked the results, and take
full responsibility for it.

[1] https://lore.kernel.org/linux-mm/20261201131135.2914944-1-hanchuanhua@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com/
[3] https://lore.kernel.org/linux-mm/aw_fpcuaRgHvMhpW@gremlin/
[4] https://lore.kernel.org/linux-mm/CAJuCfpEWYUfVOYKGzvRJoEsb9ny1SczEg7zkgFRMwHw=cEc26w@mail.gmail.com/

Chuanhua Han (2):
  mm/mmap_lock: add try_lock_next_vma()
  bpf: use try_lock_next_vma() in the task_vma iterator

 include/linux/mmap_lock.h |  4 +++
 kernel/bpf/task_iter.c    | 44 +++------------------------
 mm/mmap_lock.c            | 62 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 70 insertions(+), 40 deletions(-)


base-commit: 7d1a16abe4cc5dccd21e3d6262e44433a5885d27
prerequisite-patch-id: 5dff458c923da4b2ce990cf4e1f009e7043d88bf
-- 
2.34.1

