Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646455;
	b=KrYY4Ctq038dp3VljKgBeDJyP51arZebMqXK6okDPpf4H+MQaBIHPSXnChSPiyPUD0xO
	 K3Bqv6fz4aygm/ysaKnNFnsGVoDSsL/OwujLEw6IPaWbawtN/WuGuRx2sxFTyrW66F9ky
	 nzsYLPcj3l9jszREZALrzUMtHfyE38KvmfEr0r3BiQk8b1ZxumWMxWOuAevJTAqtQK5MM
	 trHEWN/xtfQ5hDgP60tPbC4lrjnUyGS4HyixEEWefJlNa8RJ0LKsY8hgOqWO4T5wZhAE7
	 odZPDOQUQgV/Sc51DDP0f0VGhGIxrZrIDPPCLDqSAlWqjUAvrvUaq2CHjDLO6+0ZWpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=5ZwmVjdtXnHYgdQbHDPAuKCvNiqWG5Cf419QuZeR5ws=;
	b=l2wZR9cGO/4c5YhvKQg3ZDIbzk/s/qEbiIcA0SaR7BsbgeNYDrfeZSOL2WJUyr3CoSLT
	 K3V7HtYWG6MQ4bxny/1A71XQg8SMXzw4KLTyJ063WYzrM1JjXdrZqEOVj9EOJcX+ZZtSb
	 IreSMz2NQiA5DDFbOKE1R12gvaXDvKIuJABP5rS7bBoUw32gkZkdPry8E/l35INbFkFxf
	 lhIBKmicCuvRaWSobO/MvanIxNDKU0dJSMNlnQI9KIXNT28p8hQlTPtfkrqmkbV3hG2FY
	 WBkpapGMe/SXF+4LqSlx8MkDwV6BI8l/NMvFw+znVKkN4rgpBhKKu0/PLFS/+R47ZGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWA9Pid4;
	arc=none smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39A9606A688
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39A9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWA9Pid4
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-5145b2d20beso2794949fac.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646454; x=1799251254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ZwmVjdtXnHYgdQbHDPAuKCvNiqWG5Cf419QuZeR5ws=;
        b=SWA9Pid45enMxcP7SXrfkWydy5Ea/0wjkiQ/u3mo69ahKcLkCTbIMqcw3I/JEyR+wl
         mV/vWTEASLqKgnkn44TwYe4KS221J2CFrTyQDPR2MK3ogBRJSbFVQKpKmdp5BBzF908p
         7cU3A3ec3aPcED287InmvpXElF1Acq6aAS4lD3YjogGcVQR68MJ1baKM8+nWhj0VCb/b
         RMTnRCmokRJDBz9QJNzGE0jUxbZKt41OEEeVndxKAggX7Iz4+SQb1g9MJbRxJFggdLzZ
         3OMwYycb/7EObrSyLYfyJdXhOXhhesI8xf5XcjKI1hoRjcpbAOjkbvLPlcteEhKPhr9B
         r5+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646454; x=1799251254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ZwmVjdtXnHYgdQbHDPAuKCvNiqWG5Cf419QuZeR5ws=;
        b=td+g9jv/GPO0GMS5zTFvVuSP+Ru6zECzzfgOwAwC3wJvD7P+wphrMlfr1AGqQLauBt
         cUnyi6szHOZ1QYCbqLVE1Xocv1OEIePmzka3+ju0tFcrkaP8cgfhM1NRg80SMbNtLosl
         dZkvXeF6BsvSIz5Cq0gBQUrSNmEg8FKo1hQpAkq6P7MKBw4JFk//iybKRfQuM1ZNu2PF
         QTIWmH4N2gIZeKPZj+aaQXZZaXhC27Bu8jzz70Oddo4yAPS4TP8hRHJ1k+T61lcYndjA
         YQ3B5OGv8vue49/QBpL5oDepI6AODlESCRkiFbH5fOqpPaTOrZLrPPXM5HURuSBAAZ8P
         V7aQ==
X-Gm-Message-State: AB4q+uHHEcEg+Ov1xAtxTSVxSOzsgfir204vO4bYaNRxAH4AzOQBKV7Q
	uq+WpeokBwyMSOmPH/94DiV8fwXHlyxsGGBxlMk6l96Vt7+0T6iVqEEK/PXXNkSC7qA=
X-Gm-Gg: AZFdTZdiRkEyACyNqZMFELy5amsu01FMu5b8ZQwdtbrHk0x7F4lbBbDZtrLCTstqgX0
	6PT+TYXCfNzUirE6XiisosCYIabCVun4fSudR+394OpHXTmDYQiMV9BJeENYxJLCn1fr/42LQr9
	gpXU2EyFWNHczv+55LNnIF3l6oPbrqM2du2g+veqsxPh6pAeivwXLAPYJlGFpmPkj0eFYPU4/fg
	u3ApFnu5/IsdRvZJB0QE3BTMZchUTcjaK08VZd6smo+NuOQDuwYZS4ZGjwzw1B7TM73QUNT62t2
	5RzAUr5HQmo6XHt8Y+PPGwe4YlTOgGUtXmTwapt1GYwSJV4bbevt1EQgloA00HENqjXijf95S8H
	gBz0iS1Z38eYVKjcWApJKYzajxf3VJMGzBJ9tPgRI66AaqJkwyHGtXmEnWlr/GEdQ1nS41L8KdE
	mQHRnB8UuIAzO/VKajwsJt9hnBcaGdWZ3K8Rw5Gu9GxAFfid6rATq9M+IVfNiAOvtVrP8m15/ya
	iSu4/Y4IBnSRHHj+ozpVfPilGOZ3DOuZgkGs7iW5RgLirrQoPOTkPfLSqTYVzdnoktisgDY1ks/
	mryBS4En+BoTM63xYGoYXVTGS2zvVuPYXQDFuYlL+22gAx6VpJxhSG+7yFzX0QzpQ81lKzv+ONO
	gtcDSjnko8YQICPQUxw0yXov9+INGOCWR2JpjnrLfAXQ595XI/hS/a3ndRw==
X-Received: by 2002:a05:6870:7281:20b0:527:8f2e:8402 with SMTP id 586e51a60fabf-531b2e727e8mr863676fac.51.1798646453338;
        Wed, 30 Dec 2026 08:00:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:73::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-53070be2b52sm6216918fac.15.2026.12.30.08.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:00:52 -0800 (PST)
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
Subject: [PATCH bpf-next v3 08/10] libbpf: Split ring setup out of ring_buffer__add()
Date: Wed, 30 Dec 2026 17:00:29 +0100
Message-ID: <23c5ed04ad7b711c7a40888215373835368f22b2.1798645332.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5919; h=from:subject:message-id; bh=3gJL9xiW64Jou4ER5g0LOhZ0QwcxYtTMYXrKUCP7Sjc=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIdtULbS/zDW745ts1t93ms5xtz65zd8Vn3RZ7dfXCQ+mza5y Zf/XUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIkkODD8r/zByRv0ctKUDYEMFenLN7 tXanGy5Jg/3FbJxcH9uqH7CsM/zbB/7w9PEjhqsNuj2/yD1ZvCyzIblCPlhZfv3GBZN4uBFQA=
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
index 2e5d52c08834..dc155f63412a 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -36,6 +36,7 @@ struct ring {
 	/* ring__next() state: position of the next record and cached producer_pos */
 	unsigned long next_pos;
 	unsigned long prod_pos;
+	size_t page_size;
 	int map_fd;
 	bool overwrite;
 };
@@ -65,28 +66,24 @@ struct ringbuf_hdr {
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
 
 	free(r);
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
@@ -98,43 +95,26 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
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
 
@@ -142,21 +122,20 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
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
 	/*
 	 * overwrite_pos is the third unsigned long in the producer page, after
 	 * producer_pos and pending_pos. A 32-bit libbpf doesn't use it: on a
@@ -167,6 +146,44 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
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
 
@@ -179,11 +196,12 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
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
 
@@ -195,7 +213,7 @@ void ring_buffer__free(struct ring_buffer *rb)
 		return;
 
 	for (i = 0; i < rb->ring_cnt; ++i)
-		ringbuf_free_ring(rb, rb->rings[i]);
+		ringbuf_free_ring(rb->rings[i]);
 	if (rb->epoll_fd >= 0)
 		close(rb->epoll_fd);
 
-- 
2.53.1-Meta

