Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349956;
	b=sXeovIl3blgvQ3VCKBbEl6nCBZS2HgNwhCe8kAIOTjYYFq5483JfxX2f4KuXn4lGDIgI
	 baF9ih6x7GxY1jgxLJ4PWKMTY7bW8QVFfLv6WfIkiagYdpVR5T5tpl1s+nvegbvQn6Cqr
	 5Ld3ZbTq/PTEH/ScfrpeR1BFNgI/tsYGrxF2XyKsE0ELIVQerH2Qe6cCZF24C1WufCdbx
	 CKxjLPLGtaTR5blyhXbYFfxinQGGBbQLhykc9UEIPUtElV9hHfKMWt8fGxbv9vuU3XBP8
	 mKeiAq6KFVb/Q4M+ZaHCD4P8lW2NJ1wxPOCH/m+nPu7y8WdP0qleCvMJcv2ypBqVAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Tw/WzGSM0JepjM4HpgDAMcuMT1TSQgEQfRXaONaEsNE=;
	b=FPxYherGhmZ/iizYeYGPonIViNyhoNXRAuB1Ygb9nFmcmAbs1aN2c5adfBVSR2Ru5Mpm
	 mLQrc5SleLe07jgvWF4pZDD+2iAegYfFEvyRGmrs0j3a4lnb3MYsG89wwNGW2QTiJTErJ
	 IdfnXyBSGcblVsa7R+K4TwVBTtCarCIhARN+ssYOMO9c8wKMXHCXvbX7jk3zRnJcqNl2p
	 WoT4rMKTkfFYD2EIDyo9GbHvPQ1xf2Sc6JY+afwagWAdYek2o2qsEV0sIK+q2FOO6b3dW
	 OE9LH6N7V9V57RBymQXtmiV8ekrh0JAgFy71xIhniDVYUHusbbeMJcR/BydIf9UNJ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBYCm6oF;
	arc=none smtp.remote-ip=74.125.230.193
Received: from mail-qk2-f1.google.com (mail-qk2-f1.google.com [74.125.230.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38D3606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E38D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBYCm6oF
Received: by mail-qk2-f1.google.com with SMTP id d75a77b69052e-55e6e1f4d95so4261021cf.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349955; x=1797954755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tw/WzGSM0JepjM4HpgDAMcuMT1TSQgEQfRXaONaEsNE=;
        b=SBYCm6oF3o41g/e0gfi+pCK6+9pf8HM+qRqmgRkdxQUTH2lBvcDAr6UqgGuUpGOZlm
         JJOuLybiG3ftIkifWKNe5sW7saKR9fU/7zDorFnpiKgFqiPhslLkwQ9eUuQi3RpZAQOs
         aui9UaR8L5c+bmtRqt77lvZOiw7KSmg/VU3u99PekN2lpa7bAJdhoC1NwQhTNHV4XTSQ
         zGsRIVosktPPrPBLOio3Mr/gbw2bVUEnJ5TJMgOfcv9A56rtHB8sfy3UKvG8If+8vqD3
         DJ+Z2f/vP5NxxCPOj/kUu5S98ZJ3TYE0myfTOBG0288LatxnvPzn1RkDKlAGcTp7DviR
         ZeUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349955; x=1797954755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tw/WzGSM0JepjM4HpgDAMcuMT1TSQgEQfRXaONaEsNE=;
        b=y2d44sy8kuEp4NmU6y7BQxP2GgPM/fFCg+Gp90NfAwy4R1OA3EO6pwF6eH3xyiHdOw
         b3OPUTRMY5HfcmmupCph1bFOCwavJsH3p6va9pCFyNUIcE6MccfG64D2w/DH+IIZo97H
         RLynAUfUjJJR3qOETLu6YlBjzkoKFrbIpPB6tBsl8PJF9EVra4OTl9aC3hCV64hlQZaa
         /SXRs2EwBjqxhz4EBzew3Bk6T/PYb36ZlHyP1Nrh26ckiwnFMbcuC+cQzbIcuCvf6oO+
         cPe4+aGp9hZ6WDYAy3S6D1/8cQzJ9b6g1LYcWZbKfIbnRMlbgKOOKWleLB3R/BNb+uLv
         L3Kw==
X-Gm-Message-State: AB4q+uHqyLbsDD5vdi4AxQojl3fbDXmtv+3IAXKns2KZl45pDoZ/puNQ
	xpfosPdI7sgg87WVGEBeNn06Itb6apP21ann0Q+i6e/CkWng7pTjZy30pmJ1oAP7P5M=
X-Gm-Gg: AZFdTZdjpyC0Q+JZLBdr66buC5cyz1EJxs9tKl3AyIpmgZEjPs2R4yX2GLJqODB2nOD
	bDell/XeDiHt0RvOrqsuKbwJ5t3yrKmPt0Yw7T3Td1RiZujLyAiPGNEeZM2O2/uQ09uJ6Da4h7I
	/wyw/TU1+ZOlfrQotWWBZxBUtIn3yTzbc2sVTbVCBaW4u26Ka6q+BZhQEXWL0WnqlWsnxSwRgY/
	Cuk+OqGtUoJw2qci6nYJ0FI2ZaJy11lC9PrdeVRhWh1UF1EII0kpBxG4utNHTavOsfXAhpd9GN/
	taqKAakduQgWgCCTHLvAXFQrZMAEDevqhrNz4zhpVVVMFL6aLvsuUatprtr8d0FCV572eJJIvAR
	2x393CxMDyR8rlW2Y2+ZYZJzl7U4GBbe977ZRKmiI7d9J10fSeY2Cn64Ypkro534MHTGVBGPeAJ
	DF4/qXQA9fHmjaYjbdXgAXr0OpfKvv8GU7uIC2aNYeT0X92His9+7eB5Z7fMrc//7sfCWGty2Ki
	ijX0GOo/zxr/lawBAnsIrLrA6yrNab8C7JK7sF1cUPBjvt6q8mC9o56UsulvzXIFYAbDCHItr8z
	NGwkqiAvSf3MqND/FJD11Qp5LkX5QGO0NZQKb+WGUbupga1aZP40x0F2SKCfe6qV+vVoky2GUgG
	uTTgUPYqb/HABi+sQ8m8xYfRfjW8FYVW319vElt+X2u+LqJNnCcIJw1ycxw==
X-Received: by 2002:ac8:6a15:0:b0:55d:c011:7a7f with SMTP id d75a77b69052e-5602fda3cc2mr36955761cf.22.1797349954653;
        Tue, 15 Dec 2026 07:52:34 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:21::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603314a10esm14101861cf.10.2026.12.15.07.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:52:34 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com,
	Tamir Duberstein <tamird@kernel.org>,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v2 08/10] libbpf: Split ring setup out of ring_buffer__add()
Date: Tue, 15 Dec 2026 16:52:16 +0100
Message-ID: <9c3cdbb763b45939b94b2324527d40a2cf58586a.1797349889.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5884; h=from:subject:message-id; bh=VEYca60JCLeXjjw1RsVOVh4VIsnbhGTApPYhtBpYWMY=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsxiflszK2zOsIZV4rkf6m+F4q3XJBcenxt3jSZrSr/fE9Z /GXrKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwEQEqhgZrjw3X2Z85IaxgZ4tq37Y3M 5jZieOrD2/3Sgo7Oz7SxH8yQz/jFVCJL3fFrd8qw+W+v/KcvuW5Ozcy1p7/irIrDJZdVCUHQA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Move the part of ring_buffer__add() that validates and mmap()s the ring
buffer map into ringbuf_map_ring(), and store the page size in struct ring
instead of taking it from the ring_buffer manager. This way a ring can be
set up and freed without a manager.

No functional changes intended.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 tools/lib/bpf/ringbuf.c | 92 ++++++++++++++++++++++++-----------------
 1 file changed, 55 insertions(+), 37 deletions(-)

diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index a86e2c9b1861..d5d0fbd41c96 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -37,6 +37,7 @@ struct ring {
 	/* ring__next() state: position of the next record and cached producer_pos */
 	unsigned long next_pos;
 	unsigned long prod_pos;
+	size_t page_size;
 	int map_fd;
 	bool overwrite;
 };
@@ -66,14 +67,14 @@ struct ringbuf_hdr {
 	__u32 pad;
 };
 
-static void ringbuf_free_ring(struct ring_buffer *rb, struct ring *r)
+static void ringbuf_free_ring(struct ring *r)
 {
 	if (r->consumer_pos) {
-		munmap(r->consumer_pos, rb->page_size);
+		munmap(r->consumer_pos, r->page_size);
 		r->consumer_pos = NULL;
 	}
 	if (r->producer_pos) {
-		munmap(r->producer_pos, rb->page_size + 2 * (r->mask + 1));
+		munmap(r->producer_pos, r->page_size + 2 * (r->mask + 1));
 		r->producer_pos = NULL;
 	}
 
@@ -123,14 +124,10 @@ static unsigned long *ringbuf_overwrite_pos(const struct ring *r)
 	return (void *)r->producer_pos + 2 * long_sz;
 }
 
-/* Add extra RINGBUF maps to this ring buffer manager */
-int ring_buffer__add(struct ring_buffer *rb, int map_fd,
-		     ring_buffer_sample_fn sample_cb, void *ctx)
+static int ringbuf_map_ring(struct ring *r, int map_fd)
 {
 	struct bpf_map_info info;
 	__u32 len = sizeof(info);
-	struct epoll_event *e;
-	struct ring *r;
 	__u64 mmap_sz;
 	void *tmp;
 	int err;
@@ -142,43 +139,26 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 		err = -errno;
 		pr_warn("ringbuf: failed to get map info for fd=%d: %s\n",
 			map_fd, errstr(err));
-		return libbpf_err(err);
+		return err;
 	}
 
 	if (info.type != BPF_MAP_TYPE_RINGBUF) {
 		pr_warn("ringbuf: map fd=%d is not BPF_MAP_TYPE_RINGBUF\n",
 			map_fd);
-		return libbpf_err(-EINVAL);
+		return -EINVAL;
 	}
 
-	tmp = libbpf_reallocarray(rb->rings, rb->ring_cnt + 1, sizeof(*rb->rings));
-	if (!tmp)
-		return libbpf_err(-ENOMEM);
-	rb->rings = tmp;
-
-	tmp = libbpf_reallocarray(rb->events, rb->ring_cnt + 1, sizeof(*rb->events));
-	if (!tmp)
-		return libbpf_err(-ENOMEM);
-	rb->events = tmp;
-
-	r = calloc(1, sizeof(*r));
-	if (!r)
-		return libbpf_err(-ENOMEM);
-	rb->rings[rb->ring_cnt] = r;
-
 	r->map_fd = map_fd;
-	r->sample_cb = sample_cb;
-	r->ctx = ctx;
 	r->mask = info.max_entries - 1;
 	r->overwrite = info.map_flags & BPF_F_RB_OVERWRITE;
 
 	/* Map writable consumer page */
-	tmp = mmap(NULL, rb->page_size, PROT_READ | PROT_WRITE, MAP_SHARED, map_fd, 0);
+	tmp = mmap(NULL, r->page_size, PROT_READ | PROT_WRITE, MAP_SHARED, map_fd, 0);
 	if (tmp == MAP_FAILED) {
 		err = -errno;
 		pr_warn("ringbuf: failed to mmap consumer page for map fd=%d: %s\n",
 			map_fd, errstr(err));
-		goto err_out;
+		return err;
 	}
 	r->consumer_pos = tmp;
 
@@ -186,26 +166,63 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 	 * data size to allow simple reading of samples that wrap around the
 	 * end of a ring buffer. See kernel implementation for details.
 	 */
-	mmap_sz = rb->page_size + 2 * (__u64)info.max_entries;
+	mmap_sz = r->page_size + 2 * (__u64)info.max_entries;
 	if (mmap_sz != (__u64)(size_t)mmap_sz) {
-		err = -E2BIG;
 		pr_warn("ringbuf: ring buffer size (%u) is too big\n", info.max_entries);
-		goto err_out;
+		return -E2BIG;
 	}
-	tmp = mmap(NULL, (size_t)mmap_sz, PROT_READ, MAP_SHARED, map_fd, rb->page_size);
+	tmp = mmap(NULL, (size_t)mmap_sz, PROT_READ, MAP_SHARED, map_fd, r->page_size);
 	if (tmp == MAP_FAILED) {
 		err = -errno;
 		pr_warn("ringbuf: failed to mmap data pages for map fd=%d: %s\n",
 			map_fd, errstr(err));
-		goto err_out;
+		return err;
 	}
 	r->producer_pos = tmp;
-	r->data = tmp + rb->page_size;
+	r->data = tmp + r->page_size;
 	if (r->overwrite)
 		r->overwrite_pos = ringbuf_overwrite_pos(r);
 	r->next_pos = smp_load_acquire(r->consumer_pos);
 	r->prod_pos = r->next_pos;
 
+	return 0;
+}
+
+/* Add extra RINGBUF maps to this ring buffer manager */
+int ring_buffer__add(struct ring_buffer *rb, int map_fd,
+		     ring_buffer_sample_fn sample_cb, void *ctx)
+{
+	struct epoll_event *e;
+	struct ring *r;
+	void *tmp;
+	int err;
+
+	r = calloc(1, sizeof(*r));
+	if (!r)
+		return libbpf_err(-ENOMEM);
+
+	r->page_size = rb->page_size;
+	r->sample_cb = sample_cb;
+	r->ctx = ctx;
+
+	err = ringbuf_map_ring(r, map_fd);
+	if (err)
+		goto err_out;
+
+	tmp = libbpf_reallocarray(rb->rings, rb->ring_cnt + 1, sizeof(*rb->rings));
+	if (!tmp) {
+		err = -ENOMEM;
+		goto err_out;
+	}
+	rb->rings = tmp;
+
+	tmp = libbpf_reallocarray(rb->events, rb->ring_cnt + 1, sizeof(*rb->events));
+	if (!tmp) {
+		err = -ENOMEM;
+		goto err_out;
+	}
+	rb->events = tmp;
+
 	e = &rb->events[rb->ring_cnt];
 	memset(e, 0, sizeof(*e));
 
@@ -218,11 +235,12 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 		goto err_out;
 	}
 
+	rb->rings[rb->ring_cnt] = r;
 	rb->ring_cnt++;
 	return 0;
 
 err_out:
-	ringbuf_free_ring(rb, r);
+	ringbuf_free_ring(r);
 	return libbpf_err(err);
 }
 
@@ -234,7 +252,7 @@ void ring_buffer__free(struct ring_buffer *rb)
 		return;
 
 	for (i = 0; i < rb->ring_cnt; ++i)
-		ringbuf_free_ring(rb, rb->rings[i]);
+		ringbuf_free_ring(rb->rings[i]);
 	if (rb->epoll_fd >= 0)
 		close(rb->epoll_fd);
 
-- 
2.53.1-Meta

