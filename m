Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646452;
	b=N4ioZsZXp0vkV9IiIMP+pnOTo4yWLQwaCIncvUt/TXj1AZzoNfHM6vVIWJgeovfhJRkW
	 PWx/JhLfWXe5iqxlfn4ooSvcplGkO3vdAbCY951PAb1QcKttD/zAy6bCxhq/9qhGPTrbe
	 NlighgkEp3mKFPDKx7J+KrYkbp+0vvq1+5fikVH356Izbn0w7rC6qKCFULZt1p9Ib/XfC
	 271U14KhvLA+X6wdUPOEgALiPWPqbI6KQW8LOKCcaOL+v9oadpF3yXkhHIlTWu5qeVk/7
	 DUBpSIVXBrk0RBEslvp7GgOO1KGoaGwkeNMJhrPrHLK15heGsjNOKw+vdmvg6g4Zfkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=/A74wa9oYKtVKflJygbp2SAAbm/q3LnBX8rJAPRO//0=;
	b=xuwYDKQCfLMFW89VwUZiDqoD9Pu2Tlp6B4zml9JRvthnNGQgh+DkhBLNF1AfVqTPncxD
	 kPjJkNKqbUy297+YNsMTcTMsAoijPXcHWHcS2+nGn2Xa8lSTp+P+fffQW3fSzlnqSRPX4
	 GDyRxzpm3e/Hi6xCzegbnLIQjfLEe5dpfB6oCzBbb9RG4xd5JwUbVA3J45wImeYlzHHHM
	 eZMSARakuZZjSR2sD6m8B60QMMb3ZnnzbAMe7Rv+Okc5FcfZqz2JxNY9ojlffv0LKGkAT
	 KgyP3UFRIUJ5cqgH/hjiUeNumOdLWqx4xe0xlqc8Sj3P6lGgT0kRtSAmh9rpByfqjgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTvWwc4V;
	arc=none smtp.remote-ip=74.125.231.129
Received: from mail-oo2-f1.google.com (mail-oo2-f1.google.com [74.125.231.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273D2606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 273D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTvWwc4V
Received: by mail-oo2-f1.google.com with SMTP id 46e09a7af769-865f364f920so800626a34.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646451; x=1799251251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/A74wa9oYKtVKflJygbp2SAAbm/q3LnBX8rJAPRO//0=;
        b=tTvWwc4VNrbUG+dSM8MyB04IablRjx5g2dCDFrba7HRluKaTzPsPMqf2qZC6hlzyXh
         rSX0wIMf0BtWTzaiAkr6twsLDSjGU6X95uQmcgJXIndsfZXtYuqZjE3kvcgbV68rM0mu
         CcJ5Vtm7fV98X744XYnskg2OBqH8qzGZEQ/ohKg3eXvymCu2LoOi9HoLYk9ENOA6z+Kl
         ooSpspmdohAfcVVWZjAtWllvHimeHy0tvMKlKXc/9Stok5z5OrDznLYitU64qRRgXA7B
         5/87PaL45VxXzCsFkbmE39kOfVmQEB7lVCipawqsjsBVOAXXLBBlTqVFZEvnB35asGoK
         B3BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646451; x=1799251251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/A74wa9oYKtVKflJygbp2SAAbm/q3LnBX8rJAPRO//0=;
        b=V/y1/utHdVScm6+EImsuIanc5R7dcydX+KiZVWH/Vzk9z0OzqZBE/KS9qH+Dq6xt1m
         q7Q0rjp0YcNPvU/IpG+tBeMYzactjs3xY70Mg8ZJzuBVl51OzNNHI+5Njeg3JaELvF86
         WLclQWCS3EYAzWrqQ7yO5klE/0y4lZg+2092AGZFqRzQchzkyb+MlGB9FkEUNWBdiFXN
         c+/ws7QbwU1exE4SbA9VMKB4Km9qg3UMihe4PBtcvKff4x25pdQoYpnnJZqRysaxNXfk
         u5oCepAx9V7ybiUe33nAJWQliJPFxqrs+J4LlFlqfg05ux6izEg70RTLTPFGa6bkIEiH
         YCtA==
X-Gm-Message-State: AB4q+uHqqnHfe+B51ZXpMilI7OhINmiBBITt8nhJHyI1sF355Kr03sKR
	8Nrj7Q7Zbi/lg0U5sagX6jyzAjoe0191UjFOMo3AHR0DJ9dTZlBT2vsPgI8x+mPD8jA=
X-Gm-Gg: AZFdTZcqezyOHCZp58ozGdSbA0mK+jk7gJ9ed9Y/SclAhO4aSbLTpZdAGB2UmV55mlr
	oGlf1XpXJyttRL152pFSFPXB9pcMF6sQeCTA3Zv3opFa6bvZjDQYwAeoNHLz8IMaj9GgElPy8++
	Qav1CKgdXoWU/g7oYK6L9TbTkE06ZQQpM4ezRu/x+1MQXunEmSZWyH6THi3e4+3VEhSWCSyKOjU
	JFP9RfRa2KsfVJL7upoLXO04D3Tfoupe1wP3xvmGQSLPDTZXlXLTr3f7Vh3AWAawAlITrRPPhXm
	ujPuZ1pRpNtSfswJSohYKgO5vcmJhMS0Fd4zij6/fNwBj2HBUKhkoG/c23qQXYQebR7EAgIozvE
	yeVEYWnmJuqYYiKeuEVhYJtV3SIcJlqAK3QoCJCS3cAkYbg8YW6lWKA5ZIwiLzKjJJWQpsanVSp
	6L0VD6bMU1jzFNhwktjp85Kj+kbXZtgCjFMxro4fdJTg10oOcqZLMgfaS9sjwoq31Xxe/cFhCQP
	8IHimFV9EDvrI20brImm/8o3sYakU2VvrCk7UY2xwhNMl+KYRcIqncyoCH4kRK0jMYkic3teICH
	CM/BzlYrTh5t3k7yj3MsQRIFmQLfTGmVAXT+Ly/RrgVP/YQhkGpVG4zG3jIH2OOCqfAv5G6T8SV
	WtCTQM23uG/tb1zvGWPXNQEeEBLcI08sZseHwmplPsHbTq3q+shkpIDbuDA==
X-Received: by 2002:a05:6830:4427:b0:868:767a:2f9e with SMTP id 46e09a7af769-868767a33fcmr3984989a34.24.1798646451022;
        Wed, 30 Dec 2026 08:00:51 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4b::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm31788135a34.2.2026.12.30.08.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:00:50 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	kkd@meta.com,
	kernel-team@meta.com,
	Tamir Duberstein <tamird@kernel.org>,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v3 07/10] libbpf: Support overwritable ring buffers in the record API
Date: Wed, 30 Dec 2026 17:00:28 +0100
Message-ID: <4e05a3a6cb476401a94f1a06f2d0a61b95ad0c69.1798645332.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1798645332.git.memxor@gmail.com>
References: <cover.1798645332.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9149; h=from:subject:message-id; bh=wNF5TQQwyS4zJkqTVKNYcjfELA7RII7MDNIVccoKH1I=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIdtULfT5l2lXZS8c1X07J0F2v0Ke4b+dVTvvVe+xO6b/5N3E Z3OKO0pZGMS4GGTFFFlK/u9jMj5R+TvQdhk3zBxWJpAhDFycAjCRc9oMfyUj1W1XvTn+1T/KTWmq22 kXg89rqw1//eU8f3HJ36sHjvQy/I97FfNuwflDqwVLzA/9KLdS0fz4g2vZ74cTFvRz6Mjcms0AAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

In an overwritable ring buffer (BPF_F_RB_OVERWRITE) the kernel doesn't
wait for the consumer and overwrites the oldest records when the ring
buffer is full. A record can be overwritten while it is being read, which
is why such ring buffers can't be consumed through callbacks.

Add ring__invalidated(), which returns true if the record last returned by
ring__next() may have been overwritten. The caller has to copy record data
first, and use the copy only if ring__invalidated() returns false
afterwards:

        do {
                while ((rec = ring__next(r))) {
                        memcpy(copy, rec->data, rec->len);
                        if (ring__invalidated(r))
                                continue;
                        handle(copy, rec->len);
                }
        } while (ring__release(r) > 0);

ring__invalidated() returns false as long as the producer is less than a
ring buffer size ahead of the record. For regular ring buffers it always
returns false.

Overwritable ring buffers get their own implementation of ring__next(),
ringbuf_overwrite_next(), so that the regular path stays unchanged.
ringbuf_overwrite_next() does the same check for every record header
before using it, so pos and len of a returned record are valid and only
record data needs ring__invalidated(). If the check fails, it continues
from the kernel's overwrite position. There is no retry limit: a producer
that continuously overwrites records faster than a single header can be
validated is not expected in practice.

ring__release() now also returns 1 if the producer has lapped the consumer,
so that the caller calls ring__next() again and continues from the oldest
record. A gap between the end of one record and rec->pos of the next means
that records in between were overwritten or discarded.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 tools/lib/bpf/libbpf.h   | 39 ++++++++++++++++-
 tools/lib/bpf/libbpf.map |  1 +
 tools/lib/bpf/ringbuf.c  | 91 +++++++++++++++++++++++++++++++++++++---
 3 files changed, 124 insertions(+), 7 deletions(-)

diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 311381ab4d47..f09844cb2fb4 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1696,6 +1696,9 @@ struct ring_rec {
  * Each call overwrites the previously returned struct ring_rec, so copy the
  * struct if its fields are needed across calls.
  *
+ * In an overwritable ring buffer (BPF_F_RB_OVERWRITE) record data can be
+ * overwritten at any time; see **ring__invalidated()**.
+ *
  * **ring__next()** and **ring__release()** are not supported by 32-bit libbpf,
  * where they fail with EOPNOTSUPP.
  *
@@ -1715,8 +1718,9 @@ LIBBPF_API const struct ring_rec *ring__next(struct ring *r);
  * in that case, so that the caller can read the record instead of waiting.
  *
  * @param r A ringbuffer object.
- * @return 1 if the next record is already committed, 0 if not, or a negative
- * error code on failure.
+ * @return 1 if the next record is already committed (or, in overwrite mode, if
+ * the producer has lapped the consumer), 0 if not, or a negative error code on
+ * failure.
  */
 LIBBPF_API int ring__release(struct ring *r);
 
@@ -1724,10 +1728,41 @@ LIBBPF_API int ring__release(struct ring *r);
  * @brief **ring__rewind()** rewinds to the first unreleased record, so that
  * **ring__next()** returns the same records again.
  *
+ * In an overwritable ring buffer, records that were overwritten in the
+ * meantime are not returned again: **ring__next()** continues from the oldest
+ * remaining record.
+ *
  * @param r A ringbuffer object.
  */
 LIBBPF_API void ring__rewind(struct ring *r);
 
+/**
+ * @brief **ring__invalidated()** checks if the record last returned by
+ * **ring__next()** may have been overwritten.
+ *
+ * The kernel can overwrite records of an overwritable ring buffer
+ * (BPF_F_RB_OVERWRITE) while they are being read. Copy record data first, and
+ * use the copy only if this function returns false afterwards:
+ *
+ *	do {
+ *		while ((rec = ring__next(r))) {
+ *			memcpy(copy, rec->data, rec->len);
+ *			if (ring__invalidated(r))
+ *				continue;
+ *			handle(copy, rec->len);
+ *		}
+ *	} while (ring__release(r) > 0);
+ *
+ * If records were overwritten, **ring__next()** continues from the oldest
+ * remaining record. *pos* and *len* of a returned record are already validated
+ * and don't need this check.
+ *
+ * @param r A ringbuffer object.
+ * @return true if the record may have been overwritten, false if not. Always
+ * false for a ring buffer that is not overwritable.
+ */
+LIBBPF_API bool ring__invalidated(const struct ring *r);
+
 struct user_ring_buffer_opts {
 	size_t sz; /* size of this struct, for forward/backward compatibility */
 };
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index 48826545a3c9..c93fb91fdcfb 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -481,6 +481,7 @@ LIBBPF_1.9.0 {
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
 		btf__add_loc_param_opts;
+		ring__invalidated;
 		ring__next;
 		ring__release;
 		ring__rewind;
diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index 191f4c8cfe9f..2e5d52c08834 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -506,11 +506,67 @@ static int ringbuf_validate_rec_api(const struct ring *r)
 		return -EOPNOTSUPP;
 	if (unlikely(r->sample_cb))
 		return -EINVAL;
-	if (unlikely(r->overwrite))
-		return -EOPNOTSUPP;
 	return 0;
 }
 
+/*
+ * Overwrite mode: check that whatever was read at pos, and at later positions,
+ * was not overwritten while we were reading it. The producer can overwrite pos
+ * once producer_pos is at least a ring buffer size ahead of pos.
+ *
+ * The caller's reads have to be ordered before the producer_pos load here: by
+ * loading a record header with smp_load_acquire(), or by smp_rmb() after
+ * reading record data.
+ */
+static bool ringbuf_pos_valid(const struct ring *r, unsigned long pos, unsigned long *prod_pos)
+{
+	*prod_pos = smp_load_acquire(r->producer_pos);
+	return *prod_pos - pos <= r->mask;
+}
+
+/* ring__next() for overwritable ring buffers */
+static const struct ring_rec *ringbuf_overwrite_next(struct ring *r)
+{
+	unsigned long pos = r->next_pos, prod_pos;
+	__u32 *len_ptr, len;
+
+	prod_pos = smp_load_acquire(r->producer_pos);
+	for (;;) {
+		if (prod_pos - pos > r->mask) {
+			/*
+			 * The producer lapped us, continue from the oldest record.
+			 * overwrite_pos is never ahead of a producer_pos that is
+			 * loaded after it.
+			 */
+			pos = smp_load_acquire(r->overwrite_pos);
+			prod_pos = smp_load_acquire(r->producer_pos);
+			continue;
+		}
+		r->next_pos = pos;
+		if (pos == prod_pos)
+			return NULL;
+
+		len_ptr = r->data + (pos & r->mask);
+		len = smp_load_acquire(len_ptr);
+		/* if the producer lapped us, this is not a record header */
+		if (!ringbuf_pos_valid(r, pos, &prod_pos))
+			continue;
+		/* record is not committed yet */
+		if (len & BPF_RINGBUF_BUSY_BIT)
+			return NULL;
+
+		r->next_pos = pos + roundup_len(len);
+		if (len & BPF_RINGBUF_DISCARD_BIT) {
+			pos = r->next_pos;
+			continue;
+		}
+		r->rec.data = (void *)len_ptr + BPF_RINGBUF_HDR_SZ;
+		r->rec.pos = pos;
+		r->rec.len = len;
+		return &r->rec;
+	}
+}
+
 const struct ring_rec *ring__next(struct ring *r)
 {
 	unsigned long pos, prod_pos;
@@ -521,6 +577,9 @@ const struct ring_rec *ring__next(struct ring *r)
 	if (err)
 		return libbpf_err_ptr(err);
 
+	if (unlikely(r->overwrite))
+		return ringbuf_overwrite_next(r);
+
 	pos = r->next_pos;
 	prod_pos = r->prod_pos;
 	for (;;) {
@@ -549,9 +608,25 @@ const struct ring_rec *ring__next(struct ring *r)
 	}
 }
 
+bool ring__invalidated(const struct ring *r)
+{
+	unsigned long prod_pos;
+
+	/* rec.data is NULL until ring__next() returns a record */
+	if (!r->overwrite || !r->rec.data)
+		return false;
+
+	/*
+	 * Order the caller's reads of record data before the producer_pos load.
+	 * Pairs with smp_wmb() after the producer_pos update in the kernel.
+	 */
+	smp_rmb();
+	return !ringbuf_pos_valid(r, r->rec.pos, &prod_pos);
+}
+
 int ring__release(struct ring *r)
 {
-	unsigned long pos = r->next_pos;
+	unsigned long pos = r->next_pos, prod_pos;
 	__u32 len;
 	int err;
 
@@ -572,8 +647,14 @@ int ring__release(struct ring *r)
 	if (pos == r->prod_pos)
 		return 0;
 	len = smp_load_acquire((__u32 *)(r->data + (pos & r->mask)));
-	/* we get a wakeup when a busy record is committed */
-	return !(len & BPF_RINGBUF_BUSY_BIT);
+	if (!(len & BPF_RINGBUF_BUSY_BIT))
+		return 1;
+	/*
+	 * A busy record wakes us up when it is committed, so return 0. In
+	 * overwrite mode return 1 if the producer lapped us, as len was not
+	 * read from a record header then.
+	 */
+	return r->overwrite && !ringbuf_pos_valid(r, pos, &prod_pos);
 }
 
 void ring__rewind(struct ring *r)
-- 
2.53.1-Meta

