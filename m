Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527228;
	b=kQ1IQDa8ex6+NldkFf0bXaXk02YfSoouQd8iT4TUUd0/YV4J8/XgOILe6Mk63BPmH0UL
	 IDQ5izJVI6IBHy3OydDwqhNN4lXsKjJ1jOvAPjZ4EXKAPt/XehxgjmK3g6DqhnVVlW+zI
	 shxOrjQLXikIpFq0qiB+7YuIRoNIKr64bCgrXJ4+zYF6RpnoywBUshmladX/F6ukXYXk7
	 JlpDnePjftc1vdh3xa8Rz5EazUKpGUQq9eNH6DutjNQOYpHj+scBkAW3vl40ydpTO1FJ3
	 UtSVSouYIU8nuAyWTSEevXB5n8CDxSK92FZybKMSppXrpNSgPpbS3+fef2bg98D5G1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=L2DgqMy4uLK96UGXvJ0bHRQzXsmdu6/8ig3CtmmyJ60=;
	b=J0AscKUekz1EZxx5MvxSUJhWPGjmJlFhl7w4ubUIZLoJxLGA7+yRe0/1DVPrqoMtO/7G
	 ygtNRQxSJ4fCDaGoMn14oTCzlCGAFqBwHF03LjzC5EGTSO1ZKCPRJ130CQ5ECtRuZ9Qgg
	 MaCx9Cl/3N58bPUIzZIVRIEeZWmF8HhzDiNrGfglukBY54ROxlsrcqpXPpezKes+JYto0
	 tUcCWkzW9vHZ6xAYgTSov3E2gcFR5FGu5J2yjc/ttURqqEdEodm6nwkn8diEzD+wotZcM
	 nOp0V6dOd2wesbjD7MfsJUBNb1xo1oW0g6QNsIogQHOFGsrhNNdQnYiZq9xfhGp1dBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHvBQHKn;
	arc=none smtp.remote-ip=74.125.230.203
Received: from mail-qk2-f11.google.com (mail-qk2-f11.google.com [74.125.230.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7D1606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7D1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHvBQHKn
Received: by mail-qk2-f11.google.com with SMTP id af79cd13be357-93f1c16a058so69167885a.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527227; x=1798132027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L2DgqMy4uLK96UGXvJ0bHRQzXsmdu6/8ig3CtmmyJ60=;
        b=bHvBQHKnZXB3nMbsbG73L3kAF0a6U55dLWbbSJyPipafAW9wUPO+JUV9Ab2y1Mkb6m
         0njOISfr3TbryVXDv9ZMjZI2Q7W/kaDvoEAVjNBNAA2asOT/poMVALzbSpOJ/UL0owFj
         U5+SQPk/0xBAoHdLsE6yDSfzin7JDDkvbdfJhd62Kwhcs06mvsN3OLRi0xOWBeo98af8
         81geshnS5iX3TvCG61bkKM/ZrSDV3VBQ+nJZMYwsjp/XA6AfCXelv9rMnHXXNuGXwfi6
         Ik/1D1GwtS23uqkD2Ej3iNaMYs07Rg2+atavAL2OqmfNw0NqDc/NAH2t0lHsctefvoty
         6yYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527227; x=1798132027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2DgqMy4uLK96UGXvJ0bHRQzXsmdu6/8ig3CtmmyJ60=;
        b=lJnWxXeiE1QnL/EUyn/5RqM2BN5o8pyZOxRxSKO7TUSGSC8Ti6Bu1CvKo1P4CIC+cB
         h3Yi2s0JjdfBomEe3IXuQdQ4c1xHqMHJQPkt2q5tR6mAin4eM659+kFS1U5hUI5y6HSx
         vGtxGviz7DfvUwguhkUnkEEuTkMpxEMZedx5Zjbuf+Ug/5plSMITwxOPC/3/Y+ZuuoJJ
         ztsKRMh4a7YQx02mh0ZNm6J7JB724nJLDJ8rrIry3LNmOy+7BDd8ICeCBcGgYqKZPE2u
         6YZR+JJBgeE2hxrTKTVSxHa2U++ukzJTprPa071pR3mgMGGYW8jizzSZu5KrQJTH1iYU
         KXTw==
X-Gm-Message-State: AB4q+uE51xZNpdRV4K+fkdXyTruJqjh2452bNsJPc8ZDjsPucQy4O6iz
	2AJuIkDI1QYicpfcpa3ch5MNN8PTcg0FAig71/ClOXBI6Nn33LItlB0NFMUcVDyWQs0=
X-Gm-Gg: AZFdTZfnYeVHqHuGrZ+Xvj8OYUwyqFVPULWbsZE91d3ehbIHnwk1G+KD/DYv7JODtDF
	bgPL96ztriX0vmgx/CBFowitftK5h4L6LyLU5C5a4JaTNKB/2poxbUgK2atlQsszvmJT29XlkRq
	YlON5NJu42QLGYcs2yMR31+SijvTNPX/VB2vjq6YBH7EqkidoWcmUMkkWeKh6tIAyx0mAoxQibE
	l6/MmGCDVssF9aAuiAYx9i168AE9IIpEIbYpE8lxiyiHTAYHxvSXspbHKgagS8UztMpptfXQ8bK
	XeTXNAmZemuInn5TPb2wYH0p7BBNEknHbxuSyC+WD3gmYe93+Fdva8IM2m7KD2lNiGN+mRT5dqp
	pPygneexkcqdS6RUHyprRBcSolAC4rGhRY3S3+Hcixj0qzNNbb5lTeCdKN1HOUiS7uh24Zhm8EP
	pqo9BBy8RFSrXYgVxDjGdMQtmVGwipQODiJQVd0KAPF8HdNLSRuDxjDP0XEAWNViiSE7eZOdCd3
	YHbS2cxch7tqh1gkocFkBT2CT9emOadASA/ERhXlrQswrYlVlfgjcY1kzBNGsn4ZlfrxNVjdSTL
	sF7zJSlQ3M3/ky1cUG+jfeuO1rL6qfYaTfzsbc4Ekc8Umu6yAKlburo5OVBiuN2QPl0ciVBsyvn
	+OZQIScUwBYhs/l/nvphYGSZkMEicCOCt0qHd/roEmz6YNy/d1K+/npl4O2RR6lxdVHKG0I7hwa
	qikBs=
X-Received: by 2002:a05:620a:1993:b0:93e:d1d0:67f with SMTP id af79cd13be357-94f12b9fc56mr423239585a.51.1797527227393;
        Thu, 17 Dec 2026 09:07:07 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1b::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm451492285a.43.2026.12.17.09.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:06 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 13/36] bpf: Factor out the initialization of an arena's kernel range
Date: Thu, 17 Dec 2026 18:06:15 +0100
Message-ID: <c6906afa34e8b92cb76ae95b0266ee9c6842c47e.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2051; h=from:subject:message-id; bh=rj+Jky/u4Iz3s0mLkuasSI7T/u8Kmmx4YPrz1qdW0rM=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTC0mZvf8yayLWg9JJjEXdi6OuiTKohHJKKHiVn4zeYlC PU9HKQuDGBeDrJgiS8n/fUzGJyp/B9ou44aZw8oEMoSBi1MAJrLhHyPDqw+/jbezOAuvigk9csbkyw edU1csjVKela8v2XI95x7THob/GVreS3pzQ/StpyuVHjW4YNXxbt53pYf8/h53+zJi0oP4AA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

arena_map_alloc() sets up the free page tree, its lock and the free work
of the raw arena inline. Move that into arena_base_init(), which takes
the number of pages that start out free, so that another kernel range
can be set up the same way. No functional change.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arena.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 6a9bf82e6af6..1876de066a50 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -191,6 +191,16 @@ static const struct latch_tree_ops arena_tree_ops = {
 	.comp = arena_tree_comp,
 };
 
+static int arena_base_init(struct arena_base *base, u32 count)
+{
+	init_llist_head(&base->free_spans);
+	init_irq_work(&base->free_irq, arena_free_irq);
+	INIT_WORK(&base->free_work, arena_free_worker);
+	raw_res_spin_lock_init(&base->spinlock);
+	range_tree_init(&base->rt);
+	return range_tree_set(&base->rt, 0, count);
+}
+
 static long arena_map_peek_elem(struct bpf_map *map, void *value)
 {
 	return -EOPNOTSUPP;
@@ -399,22 +409,17 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 		arena->user_vm_end = arena->user_vm_start + vm_range;
 
 	INIT_LIST_HEAD(&arena->vma_list);
-	init_llist_head(&arena->raw.free_spans);
-	init_irq_work(&arena->raw.free_irq, arena_free_irq);
-	INIT_WORK(&arena->raw.free_work, arena_free_worker);
 	bpf_map_init_from_attr(&arena->map, attr);
 
 	arena->raw.scratch_page = bpf_alloc_page(NUMA_NO_NODE, true);
 	if (!arena->raw.scratch_page)
 		goto err_free_arena;
 
-	range_tree_init(&arena->raw.rt);
-	err = range_tree_set(&arena->raw.rt, 0, attr->max_entries);
+	err = arena_base_init(&arena->raw, attr->max_entries);
 	if (err)
 		goto err_free_scratch;
 	mutex_init(&arena->lock);
 	mutex_init(&arena->zap_mutex);
-	raw_res_spin_lock_init(&arena->raw.spinlock);
 	err = populate_pgtable_except_pte(&arena->raw);
 	if (err)
 		goto err_destroy_rt;
-- 
2.53.1-Meta

