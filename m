Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349950;
	b=e7Yj+Q01aAKSRL7sxP/ZFJqnCSwkMQStkgVlN3swAKaEiVLgSNQW3CGkpeK+8GKXVCwu
	 KFf7oGpdjbjpJy9ZxSxDqDIlNomQu/JfWiCIP9VEvDqHlSmHjiqbkogdZCmZuythQK4D+
	 kr5r75ws9ytDQkwA9kckfqLCLwh3JnRGhVCcnpifbFb0KrxDTMv1Y8Kjtoy6trcroFZ6S
	 OjonEeozgv0f9kGbCWqkuT2xe0R5w8p3LQAOt6WGadfwHXvP0m+5LJj/o0w0puceV6/W/
	 JT/OF2pVIk0XcTzMd+AmwUAkrGEqmXtFtZuNr9gmPR7UJtQJOPEvlkBR3j1LAUtIYSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=BgVefRgx6h9AEfCTfBuofs4w2Z9nUO4EK5HBzBmSaD8=;
	b=R1Q9bVb8yIqgTuFo0+goMhUFgYpchgd3gMqLTNUgYWKgKI+blz/O01EySih7pfff5Yp3
	 voywXncxoxHvMI12kqIE0SAFg/re8kkJF2chmvEbLbd60j5x+JoOXQfE2LtQH+z6psQDi
	 xmZJqHLDCoixCehnBanI9Xg20+GXMm4StBDkGgieFz2nmgeVX0uZ2hG4oPY7GeyJP4sjO
	 itr9kxg5V6WXhivTUYUvz9OqnfJ7cPe61wp6nX8IsPD+IRqYTXixe6OYUsetBVu9ZkuIt
	 5KHvYrZhHgwNs395a4MIBw3UcEyrPAclroQqBGv3NjQ5v6lDwoajZ3Hw+AwkBCGE8JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT+lZZyO;
	arc=none smtp.remote-ip=74.125.230.195
Received: from mail-qk2-f3.google.com (mail-qk2-f3.google.com [74.125.230.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D22606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT+lZZyO
Received: by mail-qk2-f3.google.com with SMTP id d75a77b69052e-5364184a4b5so3645341cf.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349949; x=1797954749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgVefRgx6h9AEfCTfBuofs4w2Z9nUO4EK5HBzBmSaD8=;
        b=HT+lZZyO2kkIDGSfeeQeRl+bi7YmhFHWcks5gmdmdfi3MlSjsa0GUCWt3R47r5HhdD
         tjoj0oG/LF3p4y0sL0dqOx1COzkbeLIxY3MJeNtlK6S0P/tXkpt2GBq3WT+fAuhGNLdc
         O2BJJlZndWtfxzcQiFtRIBEaLphraE0lU+usYhuyLb22gTuYfXEwPgvLVqDB/uk1b0xL
         Bnk1akKkme7fc8VAwIT2fgosWrrfe4kKjpYJ0jVbcC/xjGFyd8DcaHxl5Y832KGiCPwN
         ahjGumay2uApOuRYNsz2ghAwShpe0OuY0JfzQRQFzTiS64+EEfYpT9IXXHAGlj49bPze
         cbRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349949; x=1797954749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BgVefRgx6h9AEfCTfBuofs4w2Z9nUO4EK5HBzBmSaD8=;
        b=Vc7eEkDxFZHeiwL0cl7ke+iw87TnkkP/GVvXgPIIxezFacHaDL6z8NdgoG5Z/zp9dn
         npj7WaQGYzoH5lijZgDrvt5WmDGE2OmIh/bgODe4SlydJyoGLFEjjj6aUB99yPHT0NKW
         0p99y+8//o6pJfIM89Oj9Dd9/Pim+izR31QSRJt28dI+TjSI0Gip9jCYuPkyp0iK1fkr
         OCnVDoAmodgZBaWk4QLGpAm+Mg6WSGkWvCbWcK503up5bUJf3dLq+tJi3/JDNxCUrcit
         sBiuKQPtmTD5Nm2h3xI7xKfEYrgGfsEHjecihu9QVxX2+qikY8SHXTYyGsKSR888Yrgw
         y4vQ==
X-Gm-Message-State: AB4q+uE1MAuNVMiFUt5ZWjJVGQRw2oqAlJ6RzC9pXHoAtR4+MlULrjVE
	A+xyqY4M3Fg9tIDm9XTbkHmojgRn7BKvpwJN3EkAMXzXMb725rhlnFZRXRn+MklMwZo=
X-Gm-Gg: AZFdTZfUkAfnBbjOff6by932vXvuj4+aYc8LxWE9/J2rdbY6suwVHEIVAcZLuHPgrSZ
	uCS1Py99cQT0bhXCnEo1+OrfvlzbeP3nbodz8SKhYK7su1gOLclhOl5oexx6RPvWCQSPtpsMw1/
	JjsqqBWTMtj1CWdi+xODewZGuAoOF8pSAAaFkT/qkNhWYAurIWmrIDUQzmo0jpX5UOEgAi0ZHld
	XNswRqjyAw4IP5OfTOjTOTL0jU31mEPX9A3joU+R6LFlNxXtXSaiKtuqDsPJ4NzNV+7Q0olfdWb
	Gg/Jh9uSlZR2Wuuk/Y9IemBVQOVWKDOFHgloxGH4nsSlQ3X9YIf0VSVz3hemH28Mejm8eMRgZDL
	b+X46t2yW15+4dbBlO8UU32iPfFi6Gs9ZTmJ7kz/ucsGd5tp5zBTAdxma4+DiXMLwoQAJF2M3Nh
	fHilcaCxsIzoyDZevSlYQ7ud54hoWyWXwWvAFH3jKD1WKVoQfuDatDE0mYaeO/TAgCgjboiAe0b
	o6/0YRthUdvnAMiC7XFmzq0yO5kdHZ1cBhEPPaAEB5sIz4aqMFx5YYnx2W1kw4bgz2ZAsU+nn7w
	iCMPRwyCuDVmSNAr74TS0DkkdODcSQDJIdP0NU7K9Aj1Zvr9itZXPe+8jyiYDiw0rbwTNHK3eOi
	iF5PWNQgGRL/Dm5tZlFoIopRmM7CfKHwsy/Xi
X-Received: by 2002:a05:622a:646:b0:533:8c7e:c6ec with SMTP id d75a77b69052e-55eab5a873bmr180834361cf.36.1797349949276;
        Tue, 15 Dec 2026 07:52:29 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4c::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56033179cf6sm14384461cf.17.2026.12.15.07.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:52:28 -0800 (PST)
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
Subject: [PATCH bpf-next v2 05/10] libbpf: Add a record API for consuming BPF ring buffers
Date: Tue, 15 Dec 2026 16:52:13 +0100
Message-ID: <716d3d570aaba7f18e1f3c4310cbaa8b73bf6b0e.1797349889.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10074; h=from:subject:message-id; bh=bEGvUbm9pM2sywuDzer+2TIzZp/8ih/1ZhVsChXoHBs=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsxiWnya5l5DGJ1daElNlH9U3It87OXrJSSmPsktOR+ckba cduOUhYGMS4GWTFFlpL/+5iMT1T+DrRdxg0zh5UJZAgDF6cATEQ/mJHhi3DfyvtfzHXcNz31OL1l1U ynRb80n04Ll+Q6bcXHVlXhz8jw2jHUZNmKi5HxuW4s3DN9jF//Yj+QymO4zk3p/ao9XHv4AQ==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently, ring buffer records can only be consumed through a sample
callback, e.g. from ring_buffer__poll() or ring__consume(). Add an API
that returns the records to the caller one by one instead:

  const struct ring_rec *ring__next(struct ring *r);
  int ring__release(struct ring *r);
  void ring__rewind(struct ring *r);

ring__next() returns the next record without consuming it, or NULL if
there is nothing to consume or on error (with errno set). ring__release()
consumes all records returned since the last release or rewind.
ring__rewind() rewinds to the first unreleased record, so that
ring__next() returns the same records again, e.g. to read records without
consuming them.

        const struct ring_rec *rec;

        do {
                while ((rec = ring__next(r)))
                        handle(rec->data, rec->len);
        } while (ring__release(r) > 0);
        /* wait for data, e.g. epoll on ring__map_fd(r) */

Records stay valid until they are released, so the caller can process a
number of them and update the consumer position once.

rec->pos is the position of the record and can be compared with
ring__consumer_pos() and ring__producer_pos().

ring__next() returns the same struct ring_rec on every call and overwrites
it, so if the caller needs several records at once they must copy the
struct. The struct is followed in struct ring by two __u64 fields that are
always zero, so if a later libbpf adds fields to struct ring_rec, an
application built against the newer libbpf.h reads them as zero when it
runs with this libbpf.

ring__release() returns 1 if the next record is already committed. The
kernel wakes up the consumer only when a record is committed at the
consumer position, so there is no wakeup for this one. The caller has to
call ring__next() again instead of waiting. To avoid missing such a
record, ring__release() needs a full barrier between updating the consumer
position and checking for the record.

The new functions can only be used on a ring that has no callback, i.e.
NULL was passed as sample_cb to ring_buffer__new() or ring_buffer__add().
On a ring that has a callback, ring__next() and ring__release() fail with
EINVAL, just like the callback-based functions already fail on a ring
without one.

The position of the next record is kept in struct ring rather than in a
separate iterator object: a ring buffer has one consumer position, so two
iterators could not consume from it independently.

The callback-based functions keep their own loop in
ringbuf_process_ring(). It updates the consumer position after every
record and handles callback errors and the ring__consume_n() limit, none
of which ring__next() needs.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 tools/lib/bpf/libbpf.h   | 64 +++++++++++++++++++++++++++-
 tools/lib/bpf/libbpf.map |  3 ++
 tools/lib/bpf/ringbuf.c  | 90 +++++++++++++++++++++++++++++++++++++++-
 3 files changed, 155 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 56300be81016..ebce88762426 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1542,7 +1542,10 @@ struct ring_buffer;
 struct ring;
 struct user_ring_buffer;
 
-/* Callback-based consumption is unsupported for BPF_F_RB_OVERWRITE maps. */
+/*
+ * Callback-based consumption is unsupported for BPF_F_RB_OVERWRITE maps.
+ * The callback can be NULL for rings that are consumed with ring__next().
+ */
 typedef int (*ring_buffer_sample_fn)(void *ctx, void *data, size_t size);
 
 struct ring_buffer_opts {
@@ -1644,6 +1647,65 @@ LIBBPF_API int ring__consume(struct ring *r);
  */
 LIBBPF_API int ring__consume_n(struct ring *r, size_t n);
 
+/*
+ * Record API: get records one by one with ring__next() instead of having them
+ * passed to a sample callback. It can only be used on rings that don't have a
+ * sample callback.
+ */
+
+/**
+ * struct ring_rec describes a record returned by **ring__next()**.
+ */
+struct ring_rec {
+	const void *data;	/* record data */
+	unsigned long pos;	/* position of the record in the ring buffer */
+	__u32 len;		/* size of record data in bytes */
+};
+
+/**
+ * @brief **ring__next()** returns the next record in the ring buffer without
+ * consuming it.
+ *
+ * Record data stays valid until **ring__release()** is called, so multiple
+ * records can be processed and then consumed together:
+ *
+ *	do {
+ *		while ((rec = ring__next(r)))
+ *			handle(rec->data, rec->len);
+ *	} while (ring__release(r) > 0);
+ *
+ * Each call overwrites the previously returned struct ring_rec, so copy the
+ * struct if its fields are needed across calls.
+ *
+ * @param r A ringbuffer object.
+ * @return The next record, or NULL if there is nothing to consume or on error
+ * (with errno set; errno is left unchanged when there is nothing to consume).
+ */
+LIBBPF_API const struct ring_rec *ring__next(struct ring *r);
+
+/**
+ * @brief **ring__release()** consumes all records returned by **ring__next()**
+ * since the last **ring__release()** or **ring__rewind()**.
+ *
+ * By default the kernel wakes up a waiting consumer only when a record is
+ * committed at the consumer position, so there is no wakeup for the next
+ * record if it was committed before the release. **ring__release()** returns 1
+ * in that case, so that the caller can read the record instead of waiting.
+ *
+ * @param r A ringbuffer object.
+ * @return 1 if the next record is already committed, 0 if not, or a negative
+ * error code on failure.
+ */
+LIBBPF_API int ring__release(struct ring *r);
+
+/**
+ * @brief **ring__rewind()** rewinds to the first unreleased record, so that
+ * **ring__next()** returns the same records again.
+ *
+ * @param r A ringbuffer object.
+ */
+LIBBPF_API void ring__rewind(struct ring *r);
+
 struct user_ring_buffer_opts {
 	size_t sz; /* size of this struct, for forward/backward compatibility */
 };
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index 2f257707db6c..b2de9a5db701 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -480,4 +480,7 @@ LIBBPF_1.9.0 {
 		bpf_program__load;
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
+		ring__next;
+		ring__release;
+		ring__rewind;
 } LIBBPF_1.8.0;
diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index 8a9d064bfcea..d25e585fd4b6 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -24,6 +24,9 @@
 #include "btf.h"
 
 struct ring {
+	struct ring_rec rec;
+	/* always zero, in case struct ring_rec needs new fields */
+	__u64 rec_reserved[2];
 	ring_buffer_sample_fn sample_cb;
 	void *ctx;
 	void *data;
@@ -31,6 +34,9 @@ struct ring {
 	unsigned long *producer_pos;
 	unsigned long *overwrite_pos;
 	unsigned long mask;
+	/* ring__next() state: position of the next record and cached producer_pos */
+	unsigned long next_pos;
+	unsigned long prod_pos;
 	int map_fd;
 	bool overwrite;
 };
@@ -197,6 +203,8 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 	r->data = tmp + rb->page_size;
 	if (r->overwrite)
 		r->overwrite_pos = ringbuf_overwrite_pos(r);
+	r->next_pos = smp_load_acquire(r->consumer_pos);
+	r->prod_pos = r->next_pos;
 
 	e = &rb->events[rb->ring_cnt];
 	memset(e, 0, sizeof(*e));
@@ -459,7 +467,7 @@ struct ring *ring_buffer__ring(struct ring_buffer *rb, unsigned int idx)
 
 unsigned long ring__consumer_pos(const struct ring *r)
 {
-	/* Synchronizes with smp_store_release() in ringbuf_process_ring(). */
+	/* Synchronizes with smp_store_release() in ringbuf_process_ring() and ring__release(). */
 	return smp_load_acquire(r->consumer_pos);
 }
 
@@ -514,6 +522,86 @@ int ring__consume(struct ring *r)
 	return ring__consume_n(r, INT_MAX);
 }
 
+/* ring__next() and friends can't be mixed with callbacks on the same ring */
+static int ringbuf_validate_rec_api(const struct ring *r)
+{
+	if (unlikely(r->sample_cb))
+		return -EINVAL;
+	if (unlikely(r->overwrite))
+		return -EOPNOTSUPP;
+	return 0;
+}
+
+const struct ring_rec *ring__next(struct ring *r)
+{
+	unsigned long pos, prod_pos;
+	__u32 *len_ptr, len, rec_sz;
+	int err;
+
+	err = ringbuf_validate_rec_api(r);
+	if (err)
+		return libbpf_err_ptr(err);
+
+	pos = r->next_pos;
+	prod_pos = r->prod_pos;
+	for (;;) {
+		if (pos == prod_pos) {
+			prod_pos = smp_load_acquire(r->producer_pos);
+			if (pos == prod_pos)
+				return NULL;
+		}
+
+		len_ptr = r->data + (pos & r->mask);
+		len = smp_load_acquire(len_ptr);
+		/* record is not committed yet */
+		if (len & BPF_RINGBUF_BUSY_BIT)
+			return NULL;
+
+		rec_sz = roundup_len(len);
+		r->next_pos = pos + rec_sz;
+		r->prod_pos = prod_pos;
+		if (!(len & BPF_RINGBUF_DISCARD_BIT)) {
+			r->rec.data = (void *)len_ptr + BPF_RINGBUF_HDR_SZ;
+			r->rec.pos = pos;
+			r->rec.len = len;
+			return &r->rec;
+		}
+		pos += rec_sz;
+	}
+}
+
+int ring__release(struct ring *r)
+{
+	unsigned long pos = r->next_pos;
+	__u32 len;
+	int err;
+
+	err = ringbuf_validate_rec_api(r);
+	if (err)
+		return libbpf_err(err);
+
+	smp_store_release(r->consumer_pos, pos);
+	/*
+	 * bpf_ringbuf_commit() clears the busy bit of a record and then checks
+	 * consumer_pos to see if it has to wake us up. We update consumer_pos
+	 * and then check the record, so without a full barrier in between both
+	 * sides can miss each other's update.
+	 */
+	smp_mb();
+
+	r->prod_pos = smp_load_acquire(r->producer_pos);
+	if (pos == r->prod_pos)
+		return 0;
+	len = smp_load_acquire((__u32 *)(r->data + (pos & r->mask)));
+	/* we get a wakeup when a busy record is committed */
+	return !(len & BPF_RINGBUF_BUSY_BIT);
+}
+
+void ring__rewind(struct ring *r)
+{
+	r->next_pos = smp_load_acquire(r->consumer_pos);
+}
+
 static void user_ringbuf_unmap_ring(struct user_ring_buffer *rb)
 {
 	if (rb->consumer_pos) {
-- 
2.53.1-Meta

