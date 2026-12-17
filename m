Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527242;
	b=pf0XqMAnGosEOo9m1LLNxqm+JpT+nTnYwdYQ+w2JYEHSHXXwOnSpMmY39zi59OeJ/0pt
	 UdaYd1OCdX5kqHtF3jYB7mDfhiATqrmredl4+bomKGpbi7RnqEvlqLzIO0E2XZA9s8glL
	 vZGPa3aIats9zr5o3p0/jklymKVHPcKLH9UArwDZc/Fpq9QatEcQ0OlP9FAsBFgfcjl8r
	 u0BsJIGcRgeXmSoyaga1Dp+dlpvf+cFCIM8UbKwh2/eTAdVsbpmwSAuzIJENry2ENag/B
	 MFRlRnNmxEroe2y2yrqUBH3eZQG651dXfM6rRjHbVgx2RSpYCzH7CsXEvW1sMC+qsDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=SsY0Pb3JDt+VyyGblw7/99cMBYRuI0y0p14DL9FWDMI=;
	b=SV+bewtIDRmqUixxJLO8NjyBwsKqwAHh9Wp0t359cJnIeU9BybWjgx4wjun1ADgaE0Ag
	 mwSHZ35wYhea5DumUGWxRwueEyWcsM8UycJYNRl0sRLG/1kaJupR3GS51V4WK7jlN4hRa
	 L2blY3wJ10DnyKA5BkUNS67yajRlpQkTr985ViVVY1scseIyDeTcFnim0vEfIaRbzyS4D
	 F+i08rgMy41Kw6cmIUPsaungCxnJsqZ6IkhINnviOLwyyPHyFNqfCmyNwmaUUE+/WI0oz
	 hq7o5S6c0Q9DqUkJq+2pHuqBJ5KGmma/klOWx9U8N0PiJWZxqqDvjk/bDW9HajMwiCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtFXUi2N;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3D2606A33A
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD3D2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtFXUi2N
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b7bf7aef7eso1840557b3.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527241; x=1798132041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SsY0Pb3JDt+VyyGblw7/99cMBYRuI0y0p14DL9FWDMI=;
        b=FtFXUi2NQ2Wc/fi10rWurJOPXawyQwSDvcKN9V+ae42hg4kP716V7PP3QUlJ2YKuVe
         MP8DTHb89moMh/qdbSz9Mv9Edu6ay2PT647Nl7ZWhKlT+zKx9M2ciE6OJBF91mFu9t9c
         PLwxvNU9t17v3ZbYAi13TpY1zk4HPogTxYqXhHDhen0SmqMs2BnnDOmYoT8rbfaViSL8
         nkZCNdN/ZEZU6InxwwxB9KyaBjGND/4iP20UiCdy7eiJN5/y2ylNtqLwx2wRzdw8r7ss
         tKdci3ARPAp0DCRsZ9uI61q/8aKtiosrYdsvdnein21coYYwSMvddP3vSJOK4kpKCMOV
         zhUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527241; x=1798132041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SsY0Pb3JDt+VyyGblw7/99cMBYRuI0y0p14DL9FWDMI=;
        b=oqpJ88CvtWV5RrHZB1zmzMwSagu6Y1WJx9u2DjDLIe0D6OjCwdDfR4e0QiQ7upJwNG
         1OKTA5OIqz8qFk+ZxKOTRgeaYCbQK5aTqnbdMwQuZT0MEHmQI+NgQOsNptfnDv7oLu+g
         obsBw6APLjbH0aN/E8+Kv5IWfQFFUv5UDLBslxS74ClPNGeFYTXX0G74iSnDjkdvN6h9
         bCbEt5KpkWePjfHHry57+qfEFb9b/sjJxi3fhLssgeeQIXv0qwaY5hcegV/SXRB4NxVt
         VDInbCpSy1xxsS+Vo5LsnIkOJnTJYz44csEKxXK2Qa8/G+Rd1AIoOgBY8EHl5e6NTl9r
         LvhQ==
X-Gm-Message-State: AB4q+uFBeFEJ/olQtp2R+xy3oeZ2OjN5y9sCVhB9Meb8aqsczoE7Hd0G
	+lug9aEikHJXGTm5BZ793Ckwjab7/90+H2tyyHLUpje45ref9UN9vRDsg48JhmHbXHE=
X-Gm-Gg: AZFdTZfNJa4mSJYfuqvrgLQGlW6gPb7oDxEB36FYyvFvtpwX5NWeWMkcWdV/dc3bC1W
	lOiaB+fYyJ0uYv+U52qqMDMVmdq81Kfa/Nlivg7nfkfKCeg7nDnpeGUL/T9K/33a6QpWEnL42qO
	dtiw1QEJoMzCSui0pRdgxJCB5h7BdCF1JK6DESJaJPorzpyvDdOge6+C8ORzWWfFCSRZH1BDQut
	J1osZbrJrz6SQee3JGbAvpntNTNVsVBd5RU/VRdxNutAWRV0iYii5GoJRXP2JaqNGa6DWu8p2X2
	DnP/CRYt4Xv9Mcz/CHQIPPBWxCJpiHngtOr9/Mi4oZ94FzYq1c3OETTudEkSpq6p/6/5nncJXEO
	J/vzr8ZiEdwD5IgImNucnAnLrM62YQ9Kg9W4x4Y03eN1q02nm5VvIFsbfGUU76H78RN7Cv7gavr
	HAD6I87FXUgoqNIEYgnFef0FWTps6FRTfqHii8vbZhrPRoKgVh6f+/HmblHVsyV7rUtSfZGnK7V
	hBWQ0i+j0YzQ780tJEQ246UkARBGw23WGa4LyykCc9zNwdQvKaFt+0Reu9TYAse7v6i7IutO/5+
	Fm85gmbUFFlk64Pukbv8sjojAYskaJsMJXJPJXjy7bAm38m0JUhbSyaiud2DAygLJ6aZou2sXmh
	rAgnkh03y1M20gipvhKl0Qcxl+H1pxF2j8I54nLi/t6zLTdGjW5JeDnFsQsG9YHVNuodbif5wif
	+SkSk=
X-Received: by 2002:a05:690c:c6c1:20b0:8b7:e55b:b473 with SMTP id 00721157ae682-8b7e56b1a44mr4938987b3.72.1797527240466;
        Thu, 17 Dec 2026 09:07:20 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:48::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be14csm47693606d6.3.2026.12.17.09.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:20 -0800 (PST)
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
Subject: [PATCH bpf-next v1 21/36] bpf: Split a typed arena's field record by page
Date: Thu, 17 Dec 2026 18:06:23 +0100
Message-ID: <e8275cbbb63f72efa2fda90539cd56186ef16ba6.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5575; h=from:subject:message-id; bh=ZGzegyrR1tBGbpDFWS3HTN/QmY6dQ1HghpVph9imE1w=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTN0/fOHGXSk2K6KmTGXTuyI+9/Yb1WS1OPUa7zUWz7+p xch0lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCLNjxj+l5V/PXbvaOptnbuWJrqfE8 45XPOXbpdafuHlOVd7diuXfEaGdZVtTxpvnGDaybXs8KeHP8rPW6ivE8/ImCHBe+S+V+IrRgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The kernel frees the special fields of a typed arena page through the
page's direct mapping, once the page is no longer mapped in the region,
so that no program can reach an object while its fields are freed. The
pages of a chunk are separate allocations, so when a slot spans several
pages, the fields of one page have to be found without the rest of the
object.

When a typed arena is created and its chunk has several pages, split the
struct's record by page: page_records[i] gets the fields in page i of
the chunk, with offsets from the start of that page. The *_off members
are rebased the same way, or set to -EINVAL when the field is in another
page. For example, with 4 KiB pages, a kptr at offset 9000 of a
10000-byte struct is in page_records[2], at offset 808.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arena.c | 78 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index c4a8f5a74d59..5ceaca5841cc 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -297,6 +297,11 @@ static long compute_pgoff(struct bpf_arena *arena, long uaddr)
  * pointer into a pointer to an object, see bpf_typed_arena_mask(). Whatever
  * the value, the result points to the start of a slot, so each access through
  * it lands on the field that the verifier checked it against.
+ *
+ * The pages of a chunk are separate allocations, so an object larger than a
+ * page is contiguous only in the region, not in the direct mapping. The
+ * kernel frees the special fields of such a page through the page's direct
+ * mapping, with a btf_record for that page; see typed_split_record().
  */
 struct typed_region {
 	struct arena_base base;
@@ -305,6 +310,7 @@ struct typed_region {
 	/* Protected by arena->lock, see bpf_typed_arena_get(). */
 	refcount_t loads;
 	bool kept;			/* kept by the map until the map is freed */
+	struct btf_record **page_records;	/* fields of each page, if a chunk has several */
 };
 
 static unsigned long typed_nr_chunks(const struct typed_region *r)
@@ -312,6 +318,11 @@ static unsigned long typed_nr_chunks(const struct typed_region *r)
 	return bpf_typed_arena_size(&r->ta) >> r->ta.chunk_shift;
 }
 
+static unsigned int typed_chunk_pages(const struct typed_region *r)
+{
+	return bpf_typed_arena_chunk(&r->ta) >> PAGE_SHIFT;
+}
+
 struct apply_range_data {
 	struct arena_base *base;
 	struct llist_head *pages;
@@ -541,6 +552,64 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 	return ERR_PTR(err);
 }
 
+/* The offset in page @index of a record's *_off member, or -EINVAL if it is not there. */
+static int typed_page_off(int off, u32 index)
+{
+	return off >= 0 && off >> PAGE_SHIFT == index ? offset_in_page(off) : -EINVAL;
+}
+
+/*
+ * For a chunk of several pages, split the struct's record by page:
+ * page_records[i] gets the fields in page i of the chunk, with offsets from
+ * the start of that page. The copies share the references that r->ta.record
+ * holds.
+ */
+static int typed_split_record(struct typed_region *r)
+{
+	const struct btf_record *rec = r->ta.record;
+	unsigned int nr = typed_chunk_pages(r);
+	unsigned int i = 0;
+
+	if (nr == 1)
+		return 0;
+	r->page_records = kvcalloc(nr, sizeof(*r->page_records), GFP_KERNEL_ACCOUNT);
+	if (!r->page_records)
+		return -ENOMEM;
+	while (i < rec->cnt) {
+		u32 index = rec->fields[i].offset >> PAGE_SHIFT;
+		struct btf_record *sub;
+		unsigned int first = i;
+		size_t size;
+
+		if (index >= nr || r->page_records[index])
+			return -EINVAL;
+		do {
+			i++;
+		} while (i < rec->cnt && rec->fields[i].offset >> PAGE_SHIFT == index);
+
+		size = struct_size(sub, fields, i - first);
+		sub = kvzalloc(size, GFP_KERNEL_ACCOUNT);
+		if (!sub)
+			return -ENOMEM;
+		r->page_records[index] = sub;
+		sub->spin_lock_off = typed_page_off(rec->spin_lock_off, index);
+		sub->res_spin_lock_off = typed_page_off(rec->res_spin_lock_off, index);
+		sub->timer_off = typed_page_off(rec->timer_off, index);
+		sub->wq_off = typed_page_off(rec->wq_off, index);
+		sub->refcount_off = typed_page_off(rec->refcount_off, index);
+		sub->task_work_off = typed_page_off(rec->task_work_off, index);
+		sub->rcu_head_off = typed_page_off(rec->rcu_head_off, index);
+		for (; first < i; first++) {
+			struct btf_field *f = &sub->fields[sub->cnt++];
+
+			*f = rec->fields[first];
+			f->offset = offset_in_page(f->offset);
+			sub->field_mask |= f->type;
+		}
+	}
+	return 0;
+}
+
 static int existing_page_cb(pte_t *ptep, unsigned long addr, void *data)
 {
 	struct arena_base *base = data;
@@ -572,10 +641,16 @@ static int existing_page_cb(pte_t *ptep, unsigned long addr, void *data)
 static void typed_destroy(struct typed_region *r)
 {
 	struct arena_base *base = &r->base;
+	unsigned int i;
 
 	if (base->vm)
 		free_vm_area(base->vm);
 	range_tree_destroy(&base->rt);
+	if (r->page_records) {
+		for (i = 0; i < typed_chunk_pages(r); i++)
+			kvfree(r->page_records[i]);
+		kvfree(r->page_records);
+	}
 	btf_record_free(r->ta.record);
 	btf_put(r->ta.btf);
 	kfree(r);
@@ -589,6 +664,9 @@ static int typed_init(struct typed_region *r, u32 size)
 	r->ta.slot_shift = order_base_2(size);
 	r->ta.chunk_shift = max_t(u8, r->ta.slot_shift, PAGE_SHIFT);
 	err = arena_base_init(base, typed_nr_chunks(r));
+	if (err)
+		return err;
+	err = typed_split_record(r);
 	if (err)
 		return err;
 
-- 
2.53.1-Meta

