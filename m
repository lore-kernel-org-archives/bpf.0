Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349959;
	b=ktQcXrw9UNhSOCt2a+fzc8sUnHL9wax+CHw+RWJVKNSXdBfW+8IGQpel2BbXyjKINAQ5
	 o1Ib5zzGQMF0l7arRS3u8ILVi+g3k2TCkP87VyrZhDJ+JGfe9HVtJ3OVGliCTJl2zrWl5
	 evT6zOhO0spBVwyXvVsDnuXKEIbFM/6r7t9736PwGerRJA4Nlcj7goWSqim+73MUjLVX6
	 JeKJuU2KO/Y7ahLlgClQp0iPdZcFwdWEXPw2aIxvdwHqMP7dQs1uEcztGUvlH6zxhPVgY
	 niQQK5Bnr5Om70RGQ3T0+beKsig2/KutlgFzdi3fEssh7WA+wWpxi2mdqbfoobkkJJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=5sxy1eIX3vFO5PSL3bWlDbTEOAKf0zP7Q7qVYYyGE9g=;
	b=Fh8DXPU+JHlM+01qcGZjFF/KwVkh5K9wWr9hWCbg1Zs6XX+HG6+cv1hkmf4MxaShgELI
	 a0EARJL3qAcgjFH49zr3bbHhY+1i/JsBv6oyXTF+tQ32aSmcE04fhCgUgAFNKRgU7ZaQd
	 H91YZ3aFLCNQL4btwtxM76u4A8L4M8LpfUbtVZ3jklgW2YCAg+kbu8vE8DEaz+hZBvN5A
	 zlYwgCWYDtc4w1X37EZj8FsWDq7YxY7xUV7DmaRs1AaGDlM/HQdHTRlrDfFg35fUQO3HB
	 HFshC1e/He8kxB+McFe113Tm5RSHJrYy05c9nbRE+g1jADFvLlYFmhnSKWHpfW3EhYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w1/HG4ys";
	arc=none smtp.remote-ip=74.125.230.200
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2066E606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2066E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1/HG4ys
Received: by mail-qk2-f8.google.com with SMTP id af79cd13be357-94c6de10494so40009785a.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349958; x=1797954758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5sxy1eIX3vFO5PSL3bWlDbTEOAKf0zP7Q7qVYYyGE9g=;
        b=w1/HG4ysHjVzi6pHZXcPjWjcjoB3eg72PTzCJzUI758JcWVUgB9uriArbL8gRbWLku
         afQiZ3alEB4rERNh7xtqsLaSBg8I9AQC+J9L/WwEJUvbszqE04//kdS19ugs3eVr8Qfj
         n5SP05aweqW2zAAUvdZzNcMf2h3TzF/kk2pH6nS+4LFtHdpyGHBMwt+hZEfaltoCXaeE
         VpoRfZY1BjKGmaTdsigZP1TFCStQPbCYlAPfUNVeZ3zbQ6uOF/dCmcbvXMVH9qiVBkLM
         jdFV61FkFcLHTCqkTh5MD2mJ/9oqBRIqFNLhtLnww7v1O3k9XF9R/UdKQOL3bkrIDF/8
         9sJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349958; x=1797954758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5sxy1eIX3vFO5PSL3bWlDbTEOAKf0zP7Q7qVYYyGE9g=;
        b=onj8+HwQPK1G9i9wd6cHD6YzdCwH8fK5MV5SCbLLSSpeRf2ZLqxw/au1BO8rLMZk4P
         N/aNM2wXQy/pKsOqAE5WCSzigcKDKH2PTgB9gJgVfK7iU2ZgiTFbaoWQQ4GJ9Jz//WhG
         6m5/epfQB0+cJmSN/Xpt7kwoBKCJRrhRND1ghILR8C/7cFENaUu7rvg4S8PQPzQysMVg
         eliyc6Pgr7sCWQICv1W+FatUAAxHgAf2xnFiEvDPyAyBrfsu5QSv129LRl8D8H2/3GzF
         NBWgahlemKyC/TFxxAYHAV2Q/CQsrtEr2+OyvLHZbPdiLhD79Wvy2aW+AA1fXRPhSK0V
         l4nQ==
X-Gm-Message-State: AB4q+uGzkTY78hJiiY2mKDPHGDQSBtIHUMhq8bqePfy2YI0pBEI4vHyB
	k0JNHWZeWn/erFj4/Hvake9TiAl7uAhPZ9s4tbFb1pYgb/GxB8Sj0HpZqkbcFp1r1XI=
X-Gm-Gg: AZFdTZdaaF7VM7GNNP6AsF/ma6JewtctHZEvvMYWTNbrIkZp0K7pQMloP1TFBWQYDZT
	CBTQuE9Z0cvjtdX0qeL7Bk1SuQwRJW1o1+qXa9Y7ZasJ0BH51vwcl2gRj1T0r1NouD3arlQmPxW
	TiJc5txrNOAj/eBM3S5M4MAcTQO57dLxD+4EQtd0ArJArtYKj1eBHKHp3UcxCQ1kXXQu2/4OFsz
	UrFwhko/rs8187xyAFc8VAz6QDq8iS0i0KaY0+OGQukTOUTZ33IK327iwsbBo4gEiivThBWSZGM
	iJjpY5aVkFg1g/gj0pdOWP2q5pUW8sSaeJbaxKgBSOiK2+2XMbGTW36qvT+JzQWe8celnjygyjQ
	D7KrMoHP3I4fi6HyzXuOYpnjPDfvQ0HHhSPhHoDkunVQ3Z9orXzSWSSSnDVbfZTlEYEUYbutTcx
	agxdwVRD0TihNzBuQb7dbgMnD0vSUzXoM8TPc+B+ZdGVZbKQ72D11oA5fX2PuSQDIPbFEDdWtqr
	oRNlmwYtyThz14X8IVNciwfTj5MH43fY2bOKVHZnzPKh9840FbE5cQgyJ/r1SLJ9XJ8xYVM1xYC
	eE0AL60PBAjM5KaVP/gtEDMEAo0YAzaWk+FF6ZdAC8GGD6VcSLXoZBe8fYLI9+5Py5lNsfYQZ4o
	KRCgvfj/dTzeNDgq6lFqSojcfbwC5ZXQ//7i7
X-Received: by 2002:a05:620a:2304:20b0:949:733e:ddd8 with SMTP id af79cd13be357-94caeaa8e1dmr330717085a.54.1797349957694;
        Tue, 15 Dec 2026 07:52:37 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:16::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2b4d698sm146294185a.0.2026.12.15.07.52.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:52:37 -0800 (PST)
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
Subject: [PATCH bpf-next v2 10/10] selftests/bpf: Add tests for the ring buffer record API
Date: Tue, 15 Dec 2026 16:52:18 +0100
Message-ID: <517d56c28eba37916fea1b80c01e5eeae4318d31.1797349889.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=22859; h=from:subject:message-id; bh=2jSZBSTzefrO2APqkpx+jlfgwtGtaMrDHN+6KcetECQ=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsxiZnLgP9vfmf6fQmu1SvFn0U21pn5nP/3yCjV9/f3v8/M l6R1lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCKu9xkZHoquauMXcP3A9+FH9rGrJq 3FF8P+/tOMqH555X6U58tqKYa/suvfTRQ11u/cv651dXvlnwPbxDaKPrpd81wyZMZvh8cV/AA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Add tests for ring__next(), ring__release(), ring__rewind(),
ring__invalidated(), ring__new(), ring__free() and ring_buffer__wait().
Records are produced by a syscall program run with
bpf_prog_test_run_opts(), and every 8-byte word of a record holds its
sequence number, so that the tests can check all of the data they read.

 - basic: records of different sizes, release after all and after only
   some of the available records were returned.
 - rewind_discard: rewind, discarded records.
 - manager: ring_buffer__wait() with rings with and without a callback,
   ring__next() on a ring with a callback, ring__free() on a ring owned by
   the manager.
 - standalone: ring__new() and ring__free(), edge-triggered epoll on the
   map fd.
 - overwrite_basic: only the most recent records are returned from an
   overwritable ring buffer. The API doesn't report overwritten bytes; the
   test computes them from the positions of consecutive records.
 - overwrite_invalidated: ring__invalidated() checks the record last
   returned by ring__next(), and ring__next() continues from the oldest
   record that is left.
 - overwrite_race: consume while a thread keeps producing for 1.5 seconds.
   Every record that passes ring__invalidated() must have valid data and
   strictly increasing sequence numbers.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 .../selftests/bpf/prog_tests/ringbuf_rec.c    | 592 ++++++++++++++++++
 .../selftests/bpf/progs/test_ringbuf_rec.c    |  66 ++
 2 files changed, 658 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_ringbuf_rec.c

diff --git a/tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c b/tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c
new file mode 100644
index 000000000000..b32fa2a9abb1
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c
@@ -0,0 +1,592 @@
+// SPDX-License-Identifier: GPL-2.0
+#define _GNU_SOURCE
+#include <test_progs.h>
+#include <sys/epoll.h>
+#include <pthread.h>
+#include "test_ringbuf_rec.skel.h"
+
+/* Mirrors the context of the producer programs. */
+struct produce_args {
+	__u64 seq;
+	__u32 count;
+	__u32 size;
+	__u32 discard_mod;
+	__u32 flags;
+	__u32 produced;
+};
+
+static int page_size;
+
+static int produce(int prog_fd, struct produce_args *args)
+{
+	/* Syscall programs copy the context back into ctx_in. */
+	LIBBPF_OPTS(bpf_test_run_opts, opts,
+		.ctx_in = args,
+		.ctx_size_in = sizeof(*args),
+	);
+	int err;
+
+	args->produced = 0;
+	err = bpf_prog_test_run_opts(prog_fd, &opts);
+	if (!ASSERT_OK(err, "produce_run") || !ASSERT_OK(opts.retval, "produce_retval") ||
+	    !ASSERT_EQ(args->produced, args->count, "produced"))
+		return -1;
+	return 0;
+}
+
+/*
+ * Produce `count` records of `size` bytes. Every 8-byte word of a record holds
+ * its sequence number, and sequence numbers start at `seq`.
+ */
+static int produce_n(int prog_fd, __u64 seq, __u32 count, __u32 size)
+{
+	struct produce_args args = { .seq = seq, .count = count, .size = size };
+
+	return produce(prog_fd, &args);
+}
+
+/* Check that every 8-byte word of a record holds `seq`. */
+static bool record_ok(const void *data, __u32 len, __u64 seq)
+{
+	const __u64 *w = data;
+	__u32 i;
+
+	if (len % 8)
+		return false;
+	for (i = 0; i < len / 8; i++) {
+		if (w[i] != seq)
+			return false;
+	}
+	return true;
+}
+
+/* ASSERT_OK_PTR() passes for NULL when errno is 0, and an empty ring doesn't set errno */
+static const struct ring_rec *next_rec(struct ring *r, const char *name)
+{
+	const struct ring_rec *rec = ring__next(r);
+
+	ASSERT_TRUE(rec != NULL, name);
+	return rec;
+}
+
+static int count_cb(void *ctx, void *data, size_t len)
+{
+	(*(int *)ctx)++;
+	return 0;
+}
+
+static struct test_ringbuf_rec *open_load(size_t normal_sz, size_t overwrite_sz)
+{
+	struct test_ringbuf_rec *skel;
+	int err;
+
+	skel = test_ringbuf_rec__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return NULL;
+	bpf_map__set_max_entries(skel->maps.ringbuf, normal_sz);
+	bpf_map__set_max_entries(skel->maps.ringbuf_ow, overwrite_sz);
+	err = test_ringbuf_rec__load(skel);
+	if (!ASSERT_OK(err, "skel_load")) {
+		test_ringbuf_rec__destroy(skel);
+		return NULL;
+	}
+	return skel;
+}
+
+static void subtest_basic(void)
+{
+	struct test_ringbuf_rec *skel;
+	const struct ring_rec *rec;
+	struct ring_rec first = {};
+	struct ring_buffer *rb;
+	unsigned long cons;
+	struct ring *r;
+	int prog_fd, i;
+
+	skel = open_load(4 * page_size, page_size);
+	if (!skel)
+		return;
+	prog_fd = bpf_program__fd(skel->progs.produce_normal);
+
+	rb = ring_buffer__new(bpf_map__fd(skel->maps.ringbuf), NULL, NULL, NULL);
+	if (!ASSERT_OK_PTR(rb, "ring_buffer__new"))
+		goto out;
+	r = ring_buffer__ring(rb, 0);
+
+	/* Nothing to consume in an empty ring, and that is not an error. */
+	errno = 0;
+	ASSERT_NULL(ring__next(r), "next_empty");
+	ASSERT_EQ(errno, 0, "next_empty_errno");
+	ASSERT_EQ(ring__release(r), 0, "release_empty");
+
+	/* Records of different sizes, including empty ones. */
+	if (produce_n(prog_fd, 0, 10, 8) || produce_n(prog_fd, 10, 10, 0) ||
+	    produce_n(prog_fd, 20, 10, 120) || produce_n(prog_fd, 30, 10, 256))
+		goto out_rb;
+
+	cons = ring__consumer_pos(r);
+	for (i = 0; i < 40; i++) {
+		rec = next_rec(r, "next");
+		if (!rec)
+			goto out_rb;
+		ASSERT_EQ(rec->len, i < 10 ? 8 : i < 20 ? 0 : i < 30 ? 120 : 256, "rec_len");
+		ASSERT_TRUE(record_ok(rec->data, rec->len, i), "rec_data");
+		if (i == 0)
+			first = *rec;
+	}
+	ASSERT_NULL(ring__next(r), "next_drained");
+	/* Records are not consumed until they are released, and stay valid until then. */
+	ASSERT_EQ(ring__consumer_pos(r), cons, "cons_unchanged");
+	ASSERT_EQ(first.pos, cons, "first_rec_pos");
+	ASSERT_TRUE(record_ok(first.data, first.len, 0), "first_rec_data");
+	/* Records of a regular ring are never overwritten. */
+	ASSERT_FALSE(ring__invalidated(r), "invalidated");
+
+	ASSERT_EQ(ring__release(r), 0, "release");
+	ASSERT_EQ(ring__consumer_pos(r), ring__producer_pos(r), "cons_caught_up");
+
+	/* ring__release() consumes only the returned records, and tells if there are more. */
+	if (produce_n(prog_fd, 40, 2, 16))
+		goto out_rb;
+	rec = next_rec(r, "next_partial");
+	if (!rec)
+		goto out_rb;
+	ASSERT_EQ(ring__release(r), 1, "release_partial");
+	ASSERT_EQ(ring__consumer_pos(r), rec->pos + BPF_RINGBUF_HDR_SZ + 16, "cons_partial");
+	rec = next_rec(r, "next_rest");
+	if (rec)
+		ASSERT_TRUE(record_ok(rec->data, rec->len, 41), "rest_data");
+	ASSERT_NULL(ring__next(r), "next_rest_end");
+	ASSERT_EQ(ring__release(r), 0, "release_rest");
+
+out_rb:
+	ring_buffer__free(rb);
+out:
+	test_ringbuf_rec__destroy(skel);
+}
+
+static void subtest_rewind_discard(void)
+{
+	struct produce_args args = { .seq = 0, .count = 20, .size = 32, .discard_mod = 4 };
+	struct test_ringbuf_rec *skel;
+	const struct ring_rec *rec;
+	struct ring_buffer *rb;
+	struct ring *r;
+	int prog_fd, i;
+	__u64 seq;
+
+	skel = open_load(4 * page_size, page_size);
+	if (!skel)
+		return;
+	prog_fd = bpf_program__fd(skel->progs.produce_normal);
+
+	rb = ring_buffer__new(bpf_map__fd(skel->maps.ringbuf), NULL, NULL, NULL);
+	if (!ASSERT_OK_PTR(rb, "ring_buffer__new"))
+		goto out;
+	r = ring_buffer__ring(rb, 0);
+
+	/* Every 4th record is discarded: seq 0, 4, 8, 12, 16 never show up. */
+	if (produce(prog_fd, &args))
+		goto out_rb;
+
+	/* Rewind after three records, and get all records from the first one again. */
+	for (i = 0; i < 3; i++)
+		ASSERT_TRUE(ring__next(r) != NULL, "next_before_rewind");
+	ring__rewind(r);
+	for (seq = 1; seq < 20; seq++) {
+		if (seq % 4 == 0)
+			continue;
+		rec = next_rec(r, "next");
+		if (!rec)
+			goto out_rb;
+		ASSERT_TRUE(record_ok(rec->data, rec->len, seq), "rec_data");
+	}
+	ASSERT_NULL(ring__next(r), "next_end");
+	ASSERT_EQ(ring__release(r), 0, "release");
+	ASSERT_EQ(ring__consumer_pos(r), ring__producer_pos(r), "cons_caught_up");
+
+	/* A discarded record at the end is skipped and consumed as well. */
+	args.seq = 20;
+	args.count = 1;
+	args.discard_mod = 1;
+	if (produce(prog_fd, &args))
+		goto out_rb;
+	ASSERT_NULL(ring__next(r), "next_only_discarded");
+	ASSERT_EQ(ring__release(r), 0, "release_discarded");
+	ASSERT_EQ(ring__consumer_pos(r), ring__producer_pos(r), "cons_past_discarded");
+
+out_rb:
+	ring_buffer__free(rb);
+out:
+	test_ringbuf_rec__destroy(skel);
+}
+
+/* Wait with ring_buffer__wait() and consume with ring__next(). */
+static void subtest_manager(void)
+{
+	struct test_ringbuf_rec *skel;
+	struct ring_buffer *rb;
+	struct ring *r_cb, *r_ow;
+	int normal_fd, ow_fd, cb_cnt = 0;
+
+	skel = open_load(page_size, page_size);
+	if (!skel)
+		return;
+	normal_fd = bpf_program__fd(skel->progs.produce_normal);
+	ow_fd = bpf_program__fd(skel->progs.produce_overwrite);
+
+	/* The regular ring has a callback, the overwritable one doesn't. */
+	rb = ring_buffer__new(bpf_map__fd(skel->maps.ringbuf), count_cb, &cb_cnt, NULL);
+	if (!ASSERT_OK_PTR(rb, "ring_buffer__new"))
+		goto out;
+	if (!ASSERT_OK(ring_buffer__add(rb, bpf_map__fd(skel->maps.ringbuf_ow), NULL, NULL),
+		       "ring_buffer__add"))
+		goto out_rb;
+	r_cb = ring_buffer__ring(rb, 0);
+	r_ow = ring_buffer__ring(rb, 1);
+
+	/* A ring with a callback can't be used with ring__next(). */
+	errno = 0;
+	ASSERT_NULL(ring__next(r_cb), "next_cb_ring");
+	ASSERT_EQ(errno, EINVAL, "next_cb_ring_errno");
+	ASSERT_EQ(ring__release(r_cb), -EINVAL, "release_cb_ring");
+
+	/* ring__free() only warns for a ring that is owned by a manager; r_ow is used below. */
+	ring__free(r_ow);
+
+	/* ring_buffer__wait() returns the number of rings with data and consumes nothing. */
+	ASSERT_EQ(ring_buffer__wait(rb, 0), 0, "wait_empty");
+	if (produce_n(ow_fd, 0, 2, 16))
+		goto out_rb;
+	ASSERT_EQ(ring_buffer__wait(rb, 1000), 1, "wait_one");
+	if (produce_n(normal_fd, 0, 3, 16))
+		goto out_rb;
+	ASSERT_EQ(ring_buffer__wait(rb, 1000), 2, "wait_both");
+	ASSERT_EQ(cb_cnt, 0, "wait_cb_not_called");
+
+	/* The data is consumed afterwards, through the callback or with ring__next(). */
+	ASSERT_EQ(ring__consume(r_cb), 3, "consume");
+	ASSERT_EQ(cb_cnt, 3, "consume_cb");
+	ASSERT_TRUE(ring__next(r_ow) != NULL, "next1");
+	ASSERT_TRUE(ring__next(r_ow) != NULL, "next2");
+	ASSERT_NULL(ring__next(r_ow), "next_end");
+	/* A ring has data until its records are released. */
+	ASSERT_EQ(ring_buffer__wait(rb, 0), 1, "wait_unreleased");
+	ASSERT_EQ(ring__release(r_ow), 0, "release");
+	ASSERT_EQ(ring_buffer__wait(rb, 0), 0, "wait_released");
+
+out_rb:
+	ring_buffer__free(rb);
+out:
+	test_ringbuf_rec__destroy(skel);
+}
+
+static void subtest_standalone(void)
+{
+	struct epoll_event ev = { .events = EPOLLIN | EPOLLET };
+	struct ring_opts bad_opts = {};
+	struct test_ringbuf_rec *skel;
+	const struct ring_rec *rec;
+	int prog_fd, epfd, arr_fd;
+	struct ring *r, *bad;
+	__u64 seq = 0;
+
+	ring__free(NULL);
+
+	skel = open_load(page_size, page_size);
+	if (!skel)
+		return;
+	prog_fd = bpf_program__fd(skel->progs.produce_normal);
+
+	/* ring__new() only takes ring buffer maps and valid opts. */
+	arr_fd = bpf_map_create(BPF_MAP_TYPE_ARRAY, NULL, 4, 4, 1, NULL);
+	if (!ASSERT_OK_FD(arr_fd, "array_create"))
+		goto out;
+	bad = ring__new(arr_fd, NULL);
+	ASSERT_ERR_PTR(bad, "ring__new_array");
+	ASSERT_EQ(errno, EINVAL, "ring__new_array_errno");
+	close(arr_fd);
+
+	bad = ring__new(bpf_map__fd(skel->maps.ringbuf), &bad_opts);
+	ASSERT_ERR_PTR(bad, "ring__new_bad_opts");
+	ASSERT_EQ(errno, EINVAL, "ring__new_bad_opts_errno");
+
+	r = ring__new(bpf_map__fd(skel->maps.ringbuf), NULL);
+	if (!ASSERT_OK_PTR(r, "ring__new"))
+		goto out;
+
+	/* Wait with edge-triggered epoll on the map fd. */
+	epfd = epoll_create1(EPOLL_CLOEXEC);
+	if (!ASSERT_OK_FD(epfd, "epoll_create1"))
+		goto out_ring;
+	if (!ASSERT_OK(epoll_ctl(epfd, EPOLL_CTL_ADD, ring__map_fd(r), &ev), "epoll_ctl"))
+		goto out_epoll;
+
+	if (produce_n(prog_fd, 0, 5, 16))
+		goto out_epoll;
+	ASSERT_EQ(epoll_wait(epfd, &ev, 1, 1000), 1, "epoll_ready");
+	do {
+		while ((rec = ring__next(r)))
+			ASSERT_TRUE(record_ok(rec->data, rec->len, seq++), "rec_data");
+	} while (ring__release(r) > 0);
+	ASSERT_EQ(seq, 5, "seq");
+	ASSERT_EQ(ring__consumer_pos(r), ring__producer_pos(r), "cons_caught_up");
+
+	/* The records were released, so the next record wakes us up again. */
+	if (produce_n(prog_fd, 5, 1, 16))
+		goto out_epoll;
+	ASSERT_EQ(epoll_wait(epfd, &ev, 1, 1000), 1, "epoll_ready_again");
+
+out_epoll:
+	close(epfd);
+out_ring:
+	ring__free(r);
+out:
+	test_ringbuf_rec__destroy(skel);
+}
+
+/* Only the most recent records are left in an overwritable ring. */
+static void subtest_overwrite_basic(void)
+{
+	__u32 size = 120, rec_sz = size + BPF_RINGBUF_HDR_SZ, per_ring = page_size / rec_sz;
+	struct test_ringbuf_rec *skel;
+	unsigned long next_pos, lost;
+	const struct ring_rec *rec;
+	struct ring *r;
+	size_t avail;
+	int prog_fd, n = 0;
+	__u64 seq = 0;
+
+	skel = open_load(page_size, page_size);
+	if (!skel)
+		return;
+	prog_fd = bpf_program__fd(skel->progs.produce_overwrite);
+	r = ring__new(bpf_map__fd(skel->maps.ringbuf_ow), NULL);
+	if (!ASSERT_OK_PTR(r, "ring__new"))
+		goto out;
+
+	/* Fill the ring 3 times over. */
+	if (produce_n(prog_fd, 0, 3 * per_ring, size))
+		goto out_ring;
+	avail = ring__avail_data_size(r);
+	ASSERT_LT(avail, page_size, "avail_data_size");
+
+	next_pos = ring__consumer_pos(r);
+	while ((rec = ring__next(r))) {
+		/*
+		 * The API doesn't report how many bytes were overwritten before a
+		 * record. It is the distance from the end of the previous record.
+		 */
+		lost = rec->pos - next_pos;
+		next_pos = rec->pos + rec_sz;
+		/* All records before the first one that is left were overwritten. */
+		if (n++ == 0)
+			seq = lost / rec_sz;
+		else
+			ASSERT_EQ(lost, 0, "lost_bytes");
+		ASSERT_EQ(rec->len, size, "rec_len");
+		ASSERT_TRUE(record_ok(rec->data, rec->len, seq++), "rec_data");
+	}
+	/* The ring holds less than per_ring records, and the last one is the newest. */
+	ASSERT_GT(n, 0, "records");
+	ASSERT_LT(n, per_ring, "records_in_ring");
+	ASSERT_EQ(avail, n * rec_sz, "avail_exact");
+	ASSERT_EQ(seq, 3 * per_ring, "newest_record");
+	ASSERT_FALSE(ring__invalidated(r), "invalidated");
+	ASSERT_EQ(ring__release(r), 0, "release");
+	ASSERT_EQ(ring__consumer_pos(r), ring__producer_pos(r), "cons_caught_up");
+	ASSERT_EQ(ring__avail_data_size(r), 0, "avail_after_release");
+
+out_ring:
+	ring__free(r);
+out:
+	test_ringbuf_rec__destroy(skel);
+}
+
+/*
+ * ring__invalidated() checks the record last returned by ring__next().
+ * Records take 64 bytes. The kernel keeps less than a ring size of records, so
+ * the ring is full with per_ring of them, and every new record overwrites the
+ * oldest one.
+ */
+static void subtest_overwrite_invalidated(void)
+{
+	__u32 size = 56, rec_sz = size + BPF_RINGBUF_HDR_SZ, per_ring = page_size / rec_sz - 1;
+	struct test_ringbuf_rec *skel;
+	const struct ring_rec *rec;
+	__u64 seq, next_seq;
+	struct ring *r;
+	int prog_fd;
+
+	skel = open_load(page_size, page_size);
+	if (!skel)
+		return;
+	prog_fd = bpf_program__fd(skel->progs.produce_overwrite);
+	r = ring__new(bpf_map__fd(skel->maps.ringbuf_ow), NULL);
+	if (!ASSERT_OK_PTR(r, "ring__new"))
+		goto out;
+
+	if (produce_n(prog_fd, 0, per_ring, size))
+		goto out_ring;
+	seq = per_ring;
+
+	/* No record was returned yet. */
+	ASSERT_FALSE(ring__invalidated(r), "invalidated_nothing");
+
+	ASSERT_TRUE(ring__next(r) != NULL, "next_rec0");
+	ASSERT_TRUE(ring__next(r) != NULL, "next_rec1");
+	ASSERT_FALSE(ring__invalidated(r), "rec1_invalidated");
+
+	/* Record 0 gets overwritten. Record 1, the one returned last, is still there. */
+	if (produce_n(prog_fd, seq++, 1, size))
+		goto out_ring;
+	ASSERT_FALSE(ring__invalidated(r), "rec1_after_rec0_overwritten");
+
+	/* Record 1 gets overwritten. */
+	if (produce_n(prog_fd, seq++, 1, size))
+		goto out_ring;
+	ASSERT_TRUE(ring__invalidated(r), "rec1_overwritten");
+
+	/* After a rewind ring__next() continues from the oldest record that is left. */
+	ring__rewind(r);
+	next_seq = 2;
+	while ((rec = ring__next(r))) {
+		ASSERT_EQ(rec->pos, next_seq * rec_sz, "rec_pos");
+		ASSERT_EQ(rec->len, size, "rec_len");
+		ASSERT_TRUE(record_ok(rec->data, rec->len, next_seq), "rec_data");
+		ASSERT_FALSE(ring__invalidated(r), "rec_invalidated");
+		next_seq++;
+	}
+	ASSERT_EQ(next_seq, seq, "all_records");
+	ASSERT_EQ(ring__release(r), 0, "release");
+
+out_ring:
+	ring__free(r);
+out:
+	test_ringbuf_rec__destroy(skel);
+}
+
+/* The producer writes RACE_RUN records of the next size in race_sizes per run. */
+#define RACE_RUN	16
+
+static const __u32 race_sizes[] = { 8, 24, 64, 120, 256, 16 };
+
+struct race_ctx {
+	int prog_fd;
+	bool stop;
+	int err;
+};
+
+static void *race_producer(void *arg)
+{
+	struct race_ctx *ctx = arg;
+	struct produce_args args = { .count = RACE_RUN, .flags = BPF_RB_NO_WAKEUP };
+	LIBBPF_OPTS(bpf_test_run_opts, opts,
+		.ctx_in = &args,
+		.ctx_size_in = sizeof(args),
+	);
+	int i = 0, err = 0;
+
+	while (!err && !READ_ONCE(ctx->stop)) {
+		args.size = race_sizes[i++ % ARRAY_SIZE(race_sizes)];
+		err = bpf_prog_test_run_opts(ctx->prog_fd, &opts) ?: opts.retval;
+	}
+	ctx->err = err;
+	return NULL;
+}
+
+#define RACE_BATCH	8
+#define RACE_MAX_LEN	256
+
+/*
+ * Consume an overwritable ring while a thread keeps producing into it. Records
+ * that were not overwritten must have valid data and increasing sequence
+ * numbers. The length of a record must be valid even if it was overwritten.
+ *
+ * The checks run for every record, so they don't use ASSERT_*(), which logs
+ * every pass.
+ */
+static void subtest_overwrite_race(void)
+{
+	__u64 end, pause, iter, seq, next_seq = 0;
+	__u64 copy[RACE_MAX_LEN / 8];
+	struct test_ringbuf_rec *skel;
+	const struct ring_rec *rec;
+	struct race_ctx ctx = {};
+	pthread_t thread;
+	struct ring *r;
+	__u32 len;
+	int n;
+
+	skel = open_load(page_size, page_size);
+	if (!skel)
+		return;
+	ctx.prog_fd = bpf_program__fd(skel->progs.produce_overwrite);
+	r = ring__new(bpf_map__fd(skel->maps.ringbuf_ow), NULL);
+	if (!ASSERT_OK_PTR(r, "ring__new"))
+		goto out;
+
+	if (!ASSERT_OK(pthread_create(&thread, NULL, race_producer, &ctx), "pthread_create"))
+		goto out_ring;
+
+	end = get_time_ns() + 1500000000ULL;
+	for (iter = 0; get_time_ns() < end; iter++) {
+		/* Copy a record, then check that it was not overwritten. Release a few at once. */
+		for (n = 0; n < RACE_BATCH && (rec = ring__next(r)); n++) {
+			len = rec->len;
+			if (len < 8 || len > RACE_MAX_LEN || len % 8) {
+				PRINT_FAIL("record at %lu has length %u\n", rec->pos, len);
+				goto out_thread;
+			}
+			memcpy(copy, rec->data, len);
+			/* Sometimes wait before the check, so that the producer laps us. */
+			if (n == 0 && iter % 32 == 0) {
+				pause = get_time_ns() + 50000;
+				while (get_time_ns() < pause)
+					;
+			}
+			if (ring__invalidated(r))
+				continue;
+			seq = copy[0];
+			if (!record_ok(copy, len, seq) || seq < next_seq ||
+			    len != race_sizes[seq / RACE_RUN % ARRAY_SIZE(race_sizes)]) {
+				PRINT_FAIL("bad record %llu of %u bytes, expected %llu or more\n",
+					   seq, len, next_seq);
+				goto out_thread;
+			}
+			next_seq = seq + 1;
+		}
+		ring__release(r);
+	}
+
+out_thread:
+	WRITE_ONCE(ctx.stop, true);
+	pthread_join(thread, NULL);
+	ASSERT_OK(ctx.err, "producer");
+	ASSERT_GT(next_seq, 0, "valid_records");
+
+out_ring:
+	ring__free(r);
+out:
+	test_ringbuf_rec__destroy(skel);
+}
+
+void test_ringbuf_rec(void)
+{
+	page_size = getpagesize();
+
+	if (test__start_subtest("basic"))
+		subtest_basic();
+	if (test__start_subtest("rewind_discard"))
+		subtest_rewind_discard();
+	if (test__start_subtest("manager"))
+		subtest_manager();
+	if (test__start_subtest("standalone"))
+		subtest_standalone();
+	if (test__start_subtest("overwrite_basic"))
+		subtest_overwrite_basic();
+	if (test__start_subtest("overwrite_invalidated"))
+		subtest_overwrite_invalidated();
+	if (test__start_subtest("overwrite_race"))
+		subtest_overwrite_race();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_ringbuf_rec.c b/tools/testing/selftests/bpf/progs/test_ringbuf_rec.c
new file mode 100644
index 000000000000..10c146ec6a70
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_ringbuf_rec.c
@@ -0,0 +1,66 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+struct {
+	__uint(type, BPF_MAP_TYPE_RINGBUF);
+} ringbuf SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_RINGBUF);
+	__uint(map_flags, BPF_F_RB_OVERWRITE);
+} ringbuf_ow SEC(".maps");
+
+/*
+ * Context of the producer programs, which are run with
+ * bpf_prog_test_run_opts(). Every 8-byte word of a record holds its sequence
+ * number, so that the consumer can check all of its data.
+ */
+struct produce_args {
+	__u64 seq;		/* in: first sequence number, out: next one */
+	__u32 count;		/* records to produce */
+	__u32 size;		/* record size in bytes */
+	__u32 discard_mod;	/* discard records whose seq is a multiple of this, 0: none */
+	__u32 flags;		/* submit/discard flags, e.g. BPF_RB_NO_WAKEUP */
+	__u32 produced;		/* out: records produced */
+};
+
+static __always_inline int produce(void *map, struct produce_args *args)
+{
+	__u32 size = args->size, words = size / 8;
+	__u64 seq = args->seq;
+	struct bpf_dynptr ptr;
+	int i, j;
+
+	bpf_for(i, 0, args->count) {
+		if (bpf_ringbuf_reserve_dynptr(map, size, 0, &ptr)) {
+			bpf_ringbuf_discard_dynptr(&ptr, 0);
+			continue;
+		}
+		bpf_for(j, 0, words)
+			bpf_dynptr_write(&ptr, j * 8, &seq, 8, 0);
+		if (args->discard_mod && seq % args->discard_mod == 0)
+			bpf_ringbuf_discard_dynptr(&ptr, args->flags);
+		else
+			bpf_ringbuf_submit_dynptr(&ptr, args->flags);
+		args->produced++;
+		seq++;
+	}
+	args->seq = seq;
+	return 0;
+}
+
+SEC("syscall")
+int produce_normal(struct produce_args *args)
+{
+	return produce(&ringbuf, args);
+}
+
+SEC("syscall")
+int produce_overwrite(struct produce_args *args)
+{
+	return produce(&ringbuf_ow, args);
+}
-- 
2.53.1-Meta

