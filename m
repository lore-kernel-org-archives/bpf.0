Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646459;
	b=xOm1cRwc3JqjE/7kTKbI4ZBVkrSSFjBY0rsaZ7w24bWa8PdquybR+y7BFPc5nGG3ee9r
	 OGOc5uEa15zR+OgKggOKGWfUZXOhkQ8URy0CI47imIcvS4C9hkUk7d6iCA2DzbrOsIFWZ
	 9wbXVtIQkuNL2Yo/7AtEtf6iH4fK4C/ib9PKkyBPdbI7PJO4eRsBW6CwvEVgSQ0gsvxcS
	 ardGYBp96yOPnWcX7niShNJOtLhquMb49Vcr54jXQKmgLjZTCmAZAtjiVZiLl+4+ejY0J
	 AR1IlmryKhFAcp0AVX/K1nXsZ0U3exy0kJorUtIP2TeTns8xG6baaoiCCjCBQrrV45A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=2yf7FFIZ5hsLPzfnRCS9kKToGmTekSE9yOe9UmCUlVw=;
	b=bKyoQa4jWH13NqJeVdNcRGXbX+gOUDjHGFuKUo+HfWAA8scaYyihOtvZ/8dAZFAykPDJ
	 rgx+0oTHpQO0fmnEDHzmyTW80jAVTqi4tihSJvChwJnYdQ5D7uGwSx1o4gTQS6sTlGHI8
	 pHwg3EJk5UIMCQTWkvrTFv/wu4X6heQibLZ49yP37vStI3Unjmr0t7M5HuSVmvTEPi5P2
	 ToSflrFPYjvykA/adPsQvjSpzAAkBiLUlD2ruQ2XLfCFBkvJcthFK9eagwBpa9W4IC85i
	 M0AGyg5mXOeyAiLm3QdNsGt1dY8hpTCUOZgYOzpd8GD2YxWD/nPDdvTF3vhsQjGv+9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPLqnnTz;
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C492E606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C492E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPLqnnTz
Received: by mail-oo2-f3.google.com with SMTP id 006d021491bc7-731620c118cso2480007eaf.1
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646457; x=1799251257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2yf7FFIZ5hsLPzfnRCS9kKToGmTekSE9yOe9UmCUlVw=;
        b=FPLqnnTzvg5W235ozgyv7OaeUzLSc5flohd+aMFLgmSLrE9z4mkZWa6z+ftkKliqhR
         VDNAUdhw4ojqCszuskWH1EZgA0nVTDbQEanNXhWu697buy6H9uUer5UxZzG+FkCTzvo+
         +O5yFFcKk8gobJIimdI4u9kbu8pjPkRXd5iwqxfDJEVxSToJkZDatNSv6QOfmYVYIWSL
         ntuIQcxceimv76G42ejWz2m5hL20itPdfd1C1CWbJzt90dABCegBr7npPo7e2HSwsMdb
         XS5AmOyrWRxy/uEStjLr2np2gVRtyOf6NGulY51Yg8IbhimQaLfvfmnQ52YluB5JJuk8
         Fu1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646457; x=1799251257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2yf7FFIZ5hsLPzfnRCS9kKToGmTekSE9yOe9UmCUlVw=;
        b=XYQnUlhFE9SAFRMeMqbC5s9w/qaiN9Pxv00EU3sTXD6d/fXqJswWyYLJ7Srg1ZhvSC
         si+WLGYs/jd39SubhSqCpPd3WOwKeZLij2QNY/4jbCSNnoLKC2y/Ly87+lnWSdq7Oadj
         tvdj7VXPuhfOV4uBHqoIrluzf5vyOuJZJFAvfXkpUUXvn0Ue2Z6wp0a9QQiLHHELs3hL
         iFBYch6OYZOnKbjnxthEvL4nZorm7CrxgZ8pyIB1dm8lyj8EvWazTfhY8qJVPX+C5i6l
         EGUlLqPvV/iuhP1aXvkT1zuoRBh/Y5fzzSkvir36+ikE+3QAE9SGyBw7zZbqGvxHTWZg
         htTA==
X-Gm-Message-State: AB4q+uFGwf5FTU6l0o/PDjqtyY2REbW7yzMjsDYO9hY9AGG6HNkALk1z
	RIHFXDUjpZv5eIdSPNlVALIvZ3QLWJ0B2AXpSUHwIhEJoBPMH5UBr3Rj6MmQLO1mNxY=
X-Gm-Gg: AZFdTZdWFnRG2QzaMQyh9uk9B9juVzccT6+AXQiurSILd2vxu17bf9gVpIz2DS/yIE9
	ndTuiinK9Qqn0Y+qsTCBgWBEGyA4Gu92Pjr3HetRZUw0MWXtBaS0bxoQ3D9beNgImk0RRfK1ep0
	Ko+mRiDU5kfUktWdcTeTXV3foQp6XSyKFGdhOoiBpzGi5RqyCS6ZTG1ElkdZoX4uCZx7etIk9a0
	Zrfkife2jVdo5jSC+SBOaKcviRrHsu/44auaMK26cS+qpcz/IQnMDw1mLTlamx1d8Em1tgDTzTg
	04tt2cHre8raDrkQ1KPWCL31+cSFahSeUd6k4nTR5/3ItDttgmFrAw4o6tpbZ6hk6bSDtn3Iy+b
	kLCtXpRh77cTAF2SdtPldzLq4Gt5k+A0UJAmchOaTs4uoEilJdjRW5B62mFRsNLUxASTCX/Gumk
	1IJmcDFvZ3D6+LzZJUfVnXMTQYH/bq51LPDIUy51HPR54XW0PLwcIJI5usGTzNQwDSAupKO6KoM
	JKlPhX8HN5r1Xy+ff7CMM5yfhRN6pALtP10CyPQXntwQXpthBcLrZVf2KoqmJp0Fw0NUr9hZvg+
	h+1Ek8VL3X5f1EX/r1iZwhbtYibbFkqRNRaEoNPSpun6lyFDFdOxNEJ6FiEW4yB+PhQ7+szL83N
	tjf5AYnwC8jgA4h0eFDNt8fnjaV4CDeLi5BnFpNQ0fcu1MpLS11uYIG/SxA==
X-Received: by 2002:a05:6820:1393:b0:73b:38ef:8ca7 with SMTP id 006d021491bc7-73b38ef8dedmr19421649eaf.57.1798646457236;
        Wed, 30 Dec 2026 08:00:57 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4c::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73248da9b32sm24123235eaf.9.2026.12.30.08.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:00:56 -0800 (PST)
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
Subject: [PATCH bpf-next v3 10/10] selftests/bpf: Add tests for the ring buffer record API
Date: Wed, 30 Dec 2026 17:00:31 +0100
Message-ID: <044ec57dcd3ac281bbee35a4a9ae6c6731180e6d.1798645332.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=20168; h=from:subject:message-id; bh=Np9xmWdVHdUIAeAo3Bo/aaLWaxvaNPgDlF8cuu3s8Bc=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIdtULexy5uWdDou8VolxSAb/b3JWy6l2tBKeNXWBN7OX7+o8 vX8dpSwMYlwMsmKKLCX/9zEZn6j8HWi7jBtmDisTyBAGLk4BmIgCJ8P/0BDPKe0S9svTl7HLfDu4If dlR+3k/HRhRzPn0ylxT1oTGRkObMr/d/hgrep6vuhcu0LRyJSUmOt1q3j220Um8tq7RHIBAA==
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
   map fd, ring__rewind() in a second ring for the same map.
 - overwrite_basic: only the most recent records are returned from an
   overwritable ring buffer. The API doesn't report overwritten bytes; the
   test computes them from the positions of consecutive records.
 - overwrite_invalidated: ring__invalidated() checks the record last
   returned by ring__next(), and ring__next() continues from the oldest
   record that is left.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 .../selftests/bpf/prog_tests/ringbuf_rec.c    | 509 ++++++++++++++++++
 .../selftests/bpf/progs/test_ringbuf_rec.c    |  64 +++
 2 files changed, 573 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_ringbuf_rec.c

diff --git a/tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c b/tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c
new file mode 100644
index 000000000000..eef3c66d0258
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c
@@ -0,0 +1,509 @@
+// SPDX-License-Identifier: GPL-2.0
+#define _GNU_SOURCE
+#include <test_progs.h>
+#include <sys/epoll.h>
+#include "test_ringbuf_rec.skel.h"
+
+/* Mirrors the context of the producer programs. */
+struct produce_args {
+	__u64 seq;
+	__u32 count;
+	__u32 size;
+	__u32 discard_mod;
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
+/*
+ * Wait until `cnt` rings have data. The wakeup for a ring is sent from
+ * irq_work, which can run after the producer has returned.
+ */
+static int wait_rings(struct ring_buffer *rb, int cnt)
+{
+	int i, n = 0;
+
+	for (i = 0; i < 100; i++) {
+		n = ring_buffer__wait(rb, 1000);
+		if (n < 0 || n >= cnt)
+			break;
+		usleep(1000);
+	}
+	return n;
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
+	ASSERT_EQ(wait_rings(rb, 2), 2, "wait_both");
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
+	struct ring *r, *r2 = NULL, *bad;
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
+	/* A second ring for the same map, which doesn't consume. */
+	r2 = ring__new(bpf_map__fd(skel->maps.ringbuf), NULL);
+	if (!ASSERT_OK_PTR(r2, "ring__new_second"))
+		goto out_ring;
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
+	/* After a rewind, the second ring continues from the new consumer position. */
+	ring__rewind(r2);
+	ASSERT_NULL(ring__next(r2), "second_ring_empty");
+
+	/* The records were released, so the next record wakes us up again. */
+	if (produce_n(prog_fd, 5, 1, 16))
+		goto out_epoll;
+	ASSERT_EQ(epoll_wait(epfd, &ev, 1, 1000), 1, "epoll_ready_again");
+
+out_epoll:
+	close(epfd);
+out_ring:
+	ring__free(r2);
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
+}
diff --git a/tools/testing/selftests/bpf/progs/test_ringbuf_rec.c b/tools/testing/selftests/bpf/progs/test_ringbuf_rec.c
new file mode 100644
index 000000000000..78db3fac50e7
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_ringbuf_rec.c
@@ -0,0 +1,64 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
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
+			bpf_ringbuf_discard_dynptr(&ptr, 0);
+		else
+			bpf_ringbuf_submit_dynptr(&ptr, 0);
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

