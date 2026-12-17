Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527223;
	b=XjklTDR2EE5/XW7m55DOmpFHQEJ4I3F1489vu98uTv0l7ncmSIqv6VSNmSH/Dx+hu5UQ
	 PBC7Phr+QPagZ8mtr4/nZK1PVu4d5IGpDe9UGuDfLC5QvLCZ/s9mNcW0p08/a+6l0pm3K
	 UvxV4ZhvJttWTDjQpnfxUaxemShAxGjN7m3SmmyS40VoK5pPaW2tqrxfGbfbgYmHFq6OH
	 ZZWlsnARDkORcXy2qb4UT2ImAkklVRVeKBeGJJrwIqIuiUH8xP42+E0mgcGkbwIHf4v2n
	 C0n65a1bZstUoHKxLS4t4Nu37E2KWDror1ouByWwOQ9GSRDMlqQV2QyH3fLkDZqL7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=tSAQiNahX5t6AknfT7rtk9mE0FQ5DugUdgeN3FsIsQ0=;
	b=jUfyUT61ekAc5c1sndyYP+j2tvitNOY8jKE7DL4r56HVeXX31ra8vdGCm+ALgKqg92l4
	 sWHzwuzwjd6SmlTVmUd6PH6qK33BVCJQY4g4+j3dbkJWhkqjDYxPeTe7lbTTgn5H0lI6B
	 n/X52YYq18MydSG31ngD055UWJrGRZ7e2iUYLFObyvnvh8nTUJzstm5L31dIVzpuljbYt
	 5vEZB4D/rsHXGBrufw+8Guuii7X1/91mxO3N82vW/ZOBHolpv9UtC1BM+jARbXL6OqZm2
	 iHJ33eTzJrZQw3HLFFZLmYguIC4pFcD1eEhGM1zI3XqDSbDkzcYPBlZA3TQPzh6UJow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsUkLqdD;
	arc=none smtp.remote-ip=74.125.230.200
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E192F606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E192F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsUkLqdD
Received: by mail-qk2-f8.google.com with SMTP id af79cd13be357-9369a6afaf8so55542985a.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527222; x=1798132022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSAQiNahX5t6AknfT7rtk9mE0FQ5DugUdgeN3FsIsQ0=;
        b=FsUkLqdD1OdQW/lMvILVsJcxIcPFUPXeWxd2f59qB3jMDSYnnjp8DqQuB7lgTTCKj8
         ouSXMCQbp0XmHSQ+MQWY04qpBP8P5m0eebcxNfDwfSEP2uTOP6PdOjCMSKIMj356KPeW
         2l1UTjDNGWiPeQQw2gQjd7E3aeSBHf1zBExpbPCBz9AY3u5Hwim3sRDnnRAeiHR8IuPe
         sFY0696/DXZlGbSYpNQTbQdbyF8C0lJnRFbosMV4yUZz8iKHpk/dgFhPZhiHaVA5c9Aq
         J6XirFsgX4LMSyG+tqjR4CGrVleNqHyJ63Toy3cMiX1rWI0wCOkwUaCh8iOEGgRMCdO2
         6X+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527222; x=1798132022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSAQiNahX5t6AknfT7rtk9mE0FQ5DugUdgeN3FsIsQ0=;
        b=fjtPQ0TKEP+urPvuTxrgAJKtVwhZZZrY0+jwjEiairCt6gYR7Le58ub4t27GZqWVYI
         FS1Q6/E3fwLE6f9+KbOyoqqe3qQpQieaX4ZtFgNWyDva+L2Fs+18qGmb0ya0MBqMgu5m
         EbiRRbMiMPnuKY1BCjXXwrfonhVLdUQrbr9gA2CORVRV9KkMSQqzwpk5gL417BhQ9TNP
         4WXrjAD/bQ/FH/juO6yCvi1ExiSEvEEZDC5Jgoao8Td2fHqI1MrBhjvXBoNjnmsv5EMe
         33f8/8m1+1qSaFYsfAiHU0uOE2/N5WI8Ptw4HQz3Bts4ChlLclW7g/87hW2tEWbda0a5
         0t8Q==
X-Gm-Message-State: AB4q+uHJRF0NCNBmXL1LvCxZMQHYIzM3sRj/nqmkYOH9sFaL9WpYSk6A
	fAcp1Xz4j+5v6QzK7WQUyBUlTrLoNu/6zT0UUFOvnq9jYCY8B0l9LvlHt0uUVTJBzHc=
X-Gm-Gg: AZFdTZdbMA97yCmYV1+JcXipPFGxBJmwnpRKlY3H5RhD8AiH2FTJ3lNeOy/8tiVVZT6
	JIgRqX4qCM2Kj4UxqMQR8DYNP3FrTU2F3NYXo+B6dzhk15xWyoOgCxJXp1eulJBLslWtibV3291
	GuaRjtZ/2u4Ado2yG7zLx5198rF2vVZGNOfVHOcWG2SH1+Yc1+u+5ykB7TCm7aO6QkKDUDdKaqg
	5W4mqXXYOPkMrgmEofXjm9eD7f6DTl9JpQnADh/7+krzDy1WiidsMxw/kCIIE+vgd+P7WfwD5te
	G4dY5ziuObU/FLIJfkVt0oX3JdZXDQ6ATE/qW1dAVf2bZ/n+oCHM+iLp7PhFTKSAcQK8d3SQToY
	uWEmeTbnDmZKwtMCbL51F2JL+ifeHHs3idRs74sX6UAIqWJweRDPf+Mm73YzKF/XOYgzhi0Tkid
	0BqndRb3LOpdu3NpHU/oac4pGuWB1ksAVJ2Kdkjf4nt3cL9mQm25UQkNsJ5la1WFlFMH7YGli96
	XpWSfU5040gnztFHEber13ASYrSg/hpzLNY6NV0jiwwG/VNpi0Yj/LnN0cSvTtPVQ0LV+xWrNhV
	IYvxjDiNS8tru2U5I6KVjnfbQyQnGuzCymoideQpQr1xlk/aaVRQZQKwT1IHQkM5damV3214EP7
	pSgjOuQNQNxHHEIjYtTskYCn3VxEi1ujUiOf5/yt+RKMb5dk3IhZVduP8fA==
X-Received: by 2002:a05:620a:178c:b0:949:78c0:e186 with SMTP id af79cd13be357-94f10f576f2mr440255085a.25.1797527221896;
        Thu, 17 Dec 2026 09:07:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:54::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554c0dsm463324885a.20.2026.12.17.09.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:01 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 10/36] mm/vmalloc: Add get_vm_area_align()
Date: Thu, 17 Dec 2026 18:06:12 +0100
Message-ID: <7fa8d3dc32b5344a0e5202ceaa8ef6f9d563b47e.1797527075.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2929; h=from:subject:message-id; bh=hETFOYL9H2bmTH+QoZRbjKNjPtGfkB25qha3R3ttLK0=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTPXOfuUZdguOT7cQ82vOZzzm0y53VLIgOMnw1P5rf3+l J97vKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwEQmdTL8L/v79d5FRscN4Us0bl7c7v kp9WjM/fU94udUBHpjC+eG7GVk6NWb8q36mWK5NofkY42cJr+a87vXqc15f7FcdvZ/Zf057AA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

get_vm_area() does not let its caller choose the alignment of the area.
Subsequent patches add BPF typed arenas, which reserve 4 GiB VM_SPARSE
areas and need each one to start on a 4 GiB boundary. The low 32 bits
of an address in such an area are then its offset from the start.

Add get_vm_area_align(), which passes the caller's alignment to
__get_vm_area_node(). Reserving 8 GiB and aligning within it would
waste 4 GiB of kernel address space per area. Reject an alignment that
is not a power of two or is below PAGE_SIZE, and VM_IOREMAP, for which
__get_vm_area_node() replaces the requested alignment with one derived
from the size of the mapping.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Uladzislau Rezki <urezki@gmail.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: linux-mm@kvack.org
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/vmalloc.h |  2 ++
 mm/vmalloc.c            | 21 +++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/include/linux/vmalloc.h b/include/linux/vmalloc.h
index 034a693777ca..54e32b76c208 100644
--- a/include/linux/vmalloc.h
+++ b/include/linux/vmalloc.h
@@ -250,6 +250,8 @@ static inline size_t get_vm_area_size(const struct vm_struct *area)
 extern struct vm_struct *get_vm_area(unsigned long size, unsigned long flags);
 extern struct vm_struct *get_vm_area_caller(unsigned long size,
 					unsigned long flags, const void *caller);
+extern struct vm_struct *get_vm_area_align(unsigned long size,
+					unsigned long align, unsigned long flags);
 extern struct vm_struct *__get_vm_area_caller(unsigned long size,
 					unsigned long flags,
 					unsigned long start, unsigned long end,
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index a4c22c569b1d..95f9e6ae5cdb 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3334,6 +3334,27 @@ struct vm_struct *get_vm_area_caller(unsigned long size, unsigned long flags,
 				  NUMA_NO_NODE, GFP_KERNEL, caller);
 }
 
+/**
+ * get_vm_area_align - reserve a contiguous kernel virtual area at an aligned start
+ * @size:	 size of the area
+ * @align:	 alignment of the start of the area, a power of two of at least %PAGE_SIZE
+ * @flags:	 vmalloc flags other than %VM_IOREMAP, which sets its own alignment
+ *
+ * Like get_vm_area(), with the start of the area aligned to @align.
+ *
+ * Return: the area descriptor on success or %NULL on failure.
+ */
+struct vm_struct *get_vm_area_align(unsigned long size, unsigned long align,
+				    unsigned long flags)
+{
+	if (!is_power_of_2(align) || align < PAGE_SIZE || (flags & VM_IOREMAP))
+		return NULL;
+	return __get_vm_area_node(size, align, PAGE_SHIFT, flags,
+				  VMALLOC_START, VMALLOC_END,
+				  NUMA_NO_NODE, GFP_KERNEL,
+				  __builtin_return_address(0));
+}
+
 /**
  * find_vm_area - find a continuous kernel virtual area
  * @addr:	  base address
-- 
2.53.1-Meta

