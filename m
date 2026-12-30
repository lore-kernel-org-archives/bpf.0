Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646449;
	b=OhTQph71UllV22hzBKGx9epW1YQbETOiFIub2Ig1g94lK8Dk3dugNwqM9S1pRxUxHZV4
	 p+6rOAe5xkQHkbwCnAAjsVkng9x+ALtYVErsnEV1SuPU6xAPCfmaS+rfL0Rtxn0nW5/Uc
	 cif8+wAqx+eT7kQYE6QzIi5Mrod6H8i86WjzPeXUHUzAfXm3RTXKwSD2yzmw07PVC2sEk
	 KQlLa6QZwbSMjuSLN6vtS8UIhU2Wcc7IYuW1FKIGKXEqFE5i4uBLyKFT3Bt/zZimNcyT0
	 O0g64Z7H/4uMgISr4GP6nLTTBqeZQBYSE9hGpi7pTQnLT2BTcUp1tINn5C9RyznHjBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=+mFP3Sw6FjAHLeQ+S8WSB1ITQulRJtqBUPs6RkWEVWI=;
	b=qNkqsE1ZrdzE8jYx2wjivVUAPmcJGyu9p+FcDjLSaZ9f3/355gULIG40TFwWu8UqkC5t
	 +hRvcqocqpYzGbrA+VjNKKQo8QZPHLb35NFF1FtDJLeotnyRYsfeH8kUwtnL3vjZELmGM
	 6YGKJ/OkThnIiNjWeTkwnZfK6HUTdTijO4UdxpmmTttEfu6T4t5vQcZAOBGPNoMWB+iH1
	 QHv8GhQHcsHL/I33/ZwCDqTkfkXqx8aYROHTo14PzazcEUEejmtRbg0+Ea9o57cWB2HCE
	 GKfNuy6yrsKYLK722SBzv3QBiaPSsOOqlijDgT7lFeBQzibabBxycp63+SEgS27tZzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gi5e4w5B;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED50606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED50606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gi5e4w5B
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-8667f7cff71so2945312a34.1
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646448; x=1799251248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mFP3Sw6FjAHLeQ+S8WSB1ITQulRJtqBUPs6RkWEVWI=;
        b=gi5e4w5BYLuSnYpPsjBsSJA0Yps/1th97cvQomd3R5l0DsHRoQF0By7FOUOzukZHZD
         YETOUa/DiMDyrPlZc1svsAyjzUfI75Secsy+Dtnxfd+1rrGVgW9fUlBVC3yK2Tqz4Rom
         DyaOvWRxP76uJaTTRbtiFKrni30ez9Q848fwfROqkg8HAFWiMQoXcytR1TCEEusnfGaS
         2ODg6wTWezfLymguhlWJl1cNK+HNTQbMr0A7LzYn+XaNcSNcsbJE0cjJMaNqhCLBuJxL
         oofR5Nau4RXIleNYbUmaFqk6XGLv9eVKjcLC5U+8jzF0SqJPMqsp3YYzFXtY0aUfCy2g
         6erA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646448; x=1799251248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mFP3Sw6FjAHLeQ+S8WSB1ITQulRJtqBUPs6RkWEVWI=;
        b=q5FE+faTqmez6JfowajvRgiIG0qdYd0lVwqRp/XX8YiQPy+yst1bs1nGm+E5aWvguw
         mZsujwpnXczEsIGxJmccKQI07o741cpqqYd+by0xZx+jHc1LDwdRvuH3j98SsF/nXzdu
         PtmCC5JKfyf+a00wY0+2fWm2qMQ3DJqPGrAit/7MhSjEboiKfmnVCbAB+26v0HmSKckf
         a9M0234c19MDzwNXKZcTDQjs06+E+GaI/PNDXg33bPW5WsRpQXpbcfF05txvXTfx4AVa
         Ilq0+OjmrOK+9/evXiIcUvAPrCnrhKsdzMXEXWmok3FA92C5i9CWOA24brNGXfpz+onD
         JVWw==
X-Gm-Message-State: AB4q+uGjaORcbTwXPXlX9eCR/O6jPGkwYsWZ3RwPPQVWJN745+dY+L88
	UbBPZRhDuP/RAZXrohFhskS92TRNS4prEaPIhfU5PDvskWBGGI5t8OEySFXFgHVcCFI=
X-Gm-Gg: AZFdTZfk+10ufdZM/eCyydpAZKecaYmPEmCekuI8XAVizNipGwQtnXKjbEJ7+MyPiA6
	jPS4GuppNLWeAOhXKBMlP1ABx8bT2G3eAf6zlpOKcrd0TxWFrQu+RKerZ2Jmkg7kWDGVfsdPEYy
	c5IndNnhY+1F93l+xDTdj7SxkLs+U9edFGuX8ZNskNDgx7ZADeLCj/rLaBvtSbCV8QVsqibOHxJ
	EMvryvR4WhT/pLcCLCGGsj5CmzQKxdUIjSJ41HY266mZR8aT6itZu0ZCfQVx1Y7i2HA7JcKynBl
	pBAoaxVkrzDbdVKP+u+Yt4gjrmDkiR6ZUu5UHc9QXBiVafdmRRCgRjrh8HMASc+eaAAtihe8sJK
	z4zZGLrlnJ1cFljgOfiwn5U+5I4ltICDjUszumH6fOk/BPraCGr24QMKch1VES+XJy3JLHCBRSG
	xSrTv3hcFl9f14Fx1ZY3yjZ0v6D7BELERZhi/H5AAQfWtqn7O8KWHkMIoBSIXLX2v0l2k2PqIOP
	GnczGSLIqisZqAxl+2T9V686OpFIb4TxBXYHKs83HZw0BACdf8OfUvMhKvnxCf29oW7/G+kaYID
	ktZaUcJquI8+1CRSNUuk7RJ38QMohdfofi02tNwJToLY86RheHxmEJ5j6QPN2sgJCwaJCQpRe6L
	xVBEv7TrqHVTQw9Ox/Mpqrid049RBIIwg/61mvB5+sdI84ds6PdFC7+6axw==
X-Received: by 2002:a05:6820:178c:b0:71a:e798:d31a with SMTP id 006d021491bc7-73ac49a2c1fmr20625688eaf.18.1798646447978;
        Wed, 30 Dec 2026 08:00:47 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:56::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm26569356eaf.4.2026.12.30.08.00.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:00:46 -0800 (PST)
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
Subject: [PATCH bpf-next v3 05/10] libbpf: Add a record API for consuming BPF ring buffers
Date: Wed, 30 Dec 2026 17:00:26 +0100
Message-ID: <dbc73165f6718aa0afcdb324313d218e9db3d020.1798645332.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10814; h=from:subject:message-id; bh=bBFv1pGdFnZEoL89cXunfDWhJdPJMS5UsK7SWy+JihQ=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIdtULdT37eJpvx5YvUtIjd1x+vNFbuee6jMXvu20OxpZdF3x tJxBRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACYi08PIcDFks17VsUYJ0yMPTi1U61 iSp3ra8YN+Q/AD3wjeBztVLRgZWuVnbs6afHDOcy+JsIm5KbzTMjyaRS5NnWCioLlcWLeOEQA=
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

The new functions are not supported by 32-bit libbpf, where ring__next()
and ring__release() fail with EOPNOTSUPP. A 32-bit libbpf can run on a
64-bit kernel, where it would access only half of each position.

The position of the next record is kept in struct ring rather than in a
separate iterator object: a ring buffer has one consumer position, so two
iterators could not consume from it independently.

The callback-based functions keep their own loop in
ringbuf_process_ring(). It updates the consumer position after every
record and handles callback errors and the ring__consume_n() limit, none
of which ring__next() needs.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 tools/lib/bpf/libbpf.h   |  67 +++++++++++++++++++++++++-
 tools/lib/bpf/libbpf.map |   3 ++
 tools/lib/bpf/ringbuf.c  | 101 ++++++++++++++++++++++++++++++++++++++-
 3 files changed, 169 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 56300be81016..8d6870e81a08 100644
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
@@ -1644,6 +1647,68 @@ LIBBPF_API int ring__consume(struct ring *r);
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
+ * **ring__next()** and **ring__release()** are not supported by 32-bit libbpf,
+ * where they fail with EOPNOTSUPP.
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
index d91512dd521b..fadad9996954 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -481,4 +481,7 @@ LIBBPF_1.9.0 {
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
 		btf__add_loc_param_opts;
+		ring__next;
+		ring__release;
+		ring__rewind;
 } LIBBPF_1.8.0;
diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index 6ae5a33593c3..3ab743ea22a0 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -23,6 +23,9 @@
 #include "bpf.h"
 
 struct ring {
+	struct ring_rec rec;
+	/* always zero, in case struct ring_rec needs new fields */
+	__u64 rec_reserved[2];
 	ring_buffer_sample_fn sample_cb;
 	void *ctx;
 	void *data;
@@ -30,6 +33,9 @@ struct ring {
 	unsigned long *producer_pos;
 	unsigned long *overwrite_pos;
 	unsigned long mask;
+	/* ring__next() state: position of the next record and cached producer_pos */
+	unsigned long next_pos;
+	unsigned long prod_pos;
 	int map_fd;
 	bool overwrite;
 };
@@ -158,6 +164,8 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 	 */
 	if (r->overwrite && sizeof(unsigned long) == sizeof(__u64))
 		r->overwrite_pos = r->producer_pos + 2;
+	r->next_pos = smp_load_acquire(r->consumer_pos);
+	r->prod_pos = r->next_pos;
 
 	e = &rb->events[rb->ring_cnt];
 	memset(e, 0, sizeof(*e));
@@ -420,7 +428,7 @@ struct ring *ring_buffer__ring(struct ring_buffer *rb, unsigned int idx)
 
 unsigned long ring__consumer_pos(const struct ring *r)
 {
-	/* Synchronizes with smp_store_release() in ringbuf_process_ring(). */
+	/* Synchronizes with smp_store_release() in ringbuf_process_ring() and ring__release(). */
 	return smp_load_acquire(r->consumer_pos);
 }
 
@@ -475,6 +483,97 @@ int ring__consume(struct ring *r)
 	return ring__consume_n(r, INT_MAX);
 }
 
+/* ring__next() and friends can't be mixed with callbacks on the same ring */
+static int ringbuf_validate_rec_api(const struct ring *r)
+{
+	/*
+	 * A 32-bit libbpf can run on a 64-bit kernel, where it would access
+	 * only half of each position.
+	 */
+	if (sizeof(unsigned long) != sizeof(__u64))
+		return -EOPNOTSUPP;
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
+	/*
+	 * consumer_pos can be ahead of the cached producer_pos if it was updated
+	 * by another consumer of the ring buffer; make ring__next() reload it.
+	 */
+	r->prod_pos = r->next_pos;
+}
+
 static void user_ringbuf_unmap_ring(struct user_ring_buffer *rb)
 {
 	if (rb->consumer_pos) {
-- 
2.53.1-Meta

