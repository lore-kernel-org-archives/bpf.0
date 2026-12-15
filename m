Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349957;
	b=BtY77vR2N0rtIETge35iE37pmDy7C4w+xFV068dOrLfAM333tYuNESlXHtU7fpztC4cN
	 C/dhhum/Ccq11UicuD7wNNoaBzZXp8DDMTcmegT5Yu4EvAT7EtT7Qu+2Sa1hTDWCiVf01
	 ytjmnvKfldcOwhztx7PaMhIYGr6ggvvyvDG6vpWIK/CZ4kTGWK9U8BDpC7hAkFfqyGE/h
	 swdpplyt821JkJPlD+Sv17yyVuCQe1h9F5/vz/W8lHRMxCf9I/BwJBtLRzycSwqoah6KN
	 SlUYVFiiAr02yQJEF5wIkwqJCwBlVvR/0kzC9SLz2JdYttFss/mnATmNKqj2E8lltOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=8AcUSdDaAqs06twVJlQzv4GI6y0tybK3jc1unjfwrEI=;
	b=BtiN1BNx7SvDbxCVjSadFtJI1KlZEdtP59JD65Ko3nrYdCLvTRokPnAlLN08+Zpx1CIo
	 9Gfu/RaU6Os4kUuqNXNHUJnAiskrcafBOdG0SmYkEgzfniR0Hua05q05IzhGtsE1d2HCD
	 i+BGIHWO88ZdjKF1TUCPYfHkSM3cON7I01nyj6uRyBNO8kchkUuLgCipsB108zQ3e21dy
	 6/F946tpNb2G2CqIDsyq0mWEqT3xDFPBC2U6h6mcNGkri2N6w/KZK00l7WtsYZEj5cALO
	 e6TPiX3cqdof6sZ1wt44IRz4FNa0+8jCaMqmROxHWRhtXncEByVCCtfoqydhzk03CQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYcI+FYD;
	arc=none smtp.remote-ip=74.125.230.203
Received: from mail-qk2-f11.google.com (mail-qk2-f11.google.com [74.125.230.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAA3606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DAA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYcI+FYD
Received: by mail-qk2-f11.google.com with SMTP id d75a77b69052e-5364605e711so2224781cf.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349956; x=1797954756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8AcUSdDaAqs06twVJlQzv4GI6y0tybK3jc1unjfwrEI=;
        b=WYcI+FYDLCW1gN6SePI5xHfjs1YNOU7sqV/lkARdnfboxt2/dK3VRQHeiSb5fxQ5cX
         Hxfczhqnag/k2gvsZauVs/yU6YkfL6DDa/GQPsObrSUPtYCDhHJhzzQohvKC/BXhB5Z+
         3rIp/2mRqAmf9o6/2hgUYHEiIoFeJRcMCpn4Gjqg6ca7rY6jteAlCGxCcOEFGXGan6om
         8EEYi4GDllxUrp9IvsKCCfkVytHtzeGzdjw/EdEol3CVRh2Mc1HOJcYgNK9pyB482Z6q
         mGWHxE1v7HsSsm8KrwhdOiWOQGNGBqhb0l7qXV4l12Dha4kRiQljfM0TUYKqC501piFi
         zGaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349956; x=1797954756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8AcUSdDaAqs06twVJlQzv4GI6y0tybK3jc1unjfwrEI=;
        b=oPbl39TDx95tEcILBdeMMCNisdZOGKeVvOFqBO5QR2bGCFDhT5kZNh+0e87fYuzz55
         p2cinMwXEoLOEo8iwPNUddnfY10LgbJ1C5wSmZpvpwMHPReHXR2zy2ijcdSuy4nBxVW/
         NZxW6o9PBBpdkCw7vgwPNbdcxs2KwEV8oUYoY5RnUHMZWHpFrz+lqKtxF+/ftUZ57LbK
         Bh1SJzvDVCcY1PgE/b7ZOclD9K8CdZLrQgNmFwNB5RtbEeQUwLDqtISg4HJZXn+4S5+M
         bNsbiHh3IxKkbsEq7LpLR+SxaeKrHaXvBP78T/hJiHSSm6zj8VG1HYDaXVMTfG4i8h21
         nehQ==
X-Gm-Message-State: AB4q+uFBucKxWzC8Vh7gldAbsMKRr3LU4gGGfCBVLgkMVVDZ8C5SimXI
	uNbcYhrycrl8UFYMimJeAFWN21hbfJGDnIQWOx4uEaCTdiVpHwrwBzi2wxjYtlABFYw=
X-Gm-Gg: AZFdTZfF3CbmhswV/fe6R5Gttcw6m+T6eyYaFGk/xOMkHN6CMTmjiFKnpGqILL8+mq8
	IQRuRMrfeKcAC22ban8DfewCs+YocAlj6cg37nN4XFHYNZr5dsplIR8BqxHnfjMSoG15Vm1dpdI
	jOmPcQsH2untVUGqkglQbLx1qE7ATe2Xw/w+lzfA5Jw94KTYmWN6rOa8m+eV5sUGExMFMfob0yM
	RPZuifOSv16nU+78zGMT6s679uebFa3J8aCrq9qL09HBB4X5jd3VaKibS+uSGAKAaRGCcR10nY7
	0sO0bZ4R9N+heOJcwc2GT4qYrIYk4L8NLqw34XZvz+J7aipHOJ/CyogN4IZ6s4lWUn9Y2XzRjaj
	dYC0uxtVPML7/0q7KrEJxMGXjI6DEtl8LxL+9m+JdC8o5VdoYraPwX9y45FZ1brt0GrGtObZ5am
	tC0xYqFBTvh35wt8SOU+Y91ciXz8OesWOkEHE/ggd0ftkth6Dny/q73vjhTv/8VHCf0VQQFYP+U
	oQ+yRoUaosvTSap8g0Usz+ujjNe5/wXRPHvcHISdYk8BSs2o32IDDH7F4x5kbWuDUb3tmaAvRNB
	DD7tBRgjcWrVbj/wMRoqaPeJjqdgY3U2DbZKOPTBKAn1NSAjsvpulv9TAsIQzqnUEquvJI031mr
	66abDMS6T7WTy2f5OI5L1epeRYNTaGfX/64J274gO6by9HkiCvbQLena2bA==
X-Received: by 2002:a05:622a:83cb:b0:560:324b:92e6 with SMTP id d75a77b69052e-560324b9558mr30468741cf.26.1797349956175;
        Tue, 15 Dec 2026 07:52:36 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5f::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603314ac27sm14341721cf.15.2026.12.15.07.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:52:35 -0800 (PST)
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
Subject: [PATCH bpf-next v2 09/10] libbpf: Add ring__new() and ring__free()
Date: Tue, 15 Dec 2026 16:52:17 +0100
Message-ID: <c31878d8f5e275ebc7a0d6a8212779d8e264a6a2.1797349889.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4509; h=from:subject:message-id; bh=fYqAh/VzLZ63jPnIG855tlsu8IaMmPTVrMjvtHXp9bU=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsxifmYdrew+ppnu0sPipy546j1Y25y5ezc9qb3T80X9gjc efC1o5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABPpEWT4w3nqPIO6lKOF0wVWrrKMgI RG5fiVKqfeNvd+u8lenfJcj+G/u+2iKxLPL2580695uCQ3Q3vVWS9xo94nvYfvLni473ghMwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently, a struct ring can only be obtained from a ring_buffer manager,
which creates an epoll instance and owns all its rings. An application
that consumes a single ring buffer with ring__next() and polls the map fd
in its own event loop doesn't need the manager.

Add ring__new() to create a struct ring directly from a ring buffer map
fd, and ring__free() to free it:

        r = ring__new(map_fd, NULL);
        epoll_ctl(epfd, EPOLL_CTL_ADD, ring__map_fd(r), &ev);
        for (;;) {
                epoll_wait(epfd, &ev, 1, -1);
                do {
                        while ((rec = ring__next(r)))
                                handle(rec->data, rec->len);
                } while (ring__release(r) > 0);
        }

Rings that belong to a ring_buffer manager are still freed by
ring_buffer__free() and must not be passed to ring__free(). It is an easy
mistake to make and hard to debug, so ring__free() prints a warning and
does nothing for such a ring.

ring__new() takes an opts struct for future extensibility, like
ring_buffer__new() and user_ring_buffer__new().

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 tools/lib/bpf/libbpf.h   | 29 +++++++++++++++++++++++++++++
 tools/lib/bpf/libbpf.map |  2 ++
 tools/lib/bpf/ringbuf.c  | 40 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 71 insertions(+)

diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index b2115d1e16eb..a062d0109099 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1594,6 +1594,35 @@ LIBBPF_API int ring_buffer__epoll_fd(const struct ring_buffer *rb);
 LIBBPF_API struct ring *ring_buffer__ring(struct ring_buffer *rb,
 					  unsigned int idx);
 
+struct ring_opts {
+	size_t sz;
+	size_t :0;
+};
+#define ring_opts__last_field sz
+
+/**
+ * @brief **ring__new()** creates a ringbuffer object for a single
+ * BPF_MAP_TYPE_RINGBUF map, without a ringbuffer manager.
+ *
+ * The ring has no sample callback, so it can only be consumed with
+ * **ring__next()**. Free it with **ring__free()**. To wait for data, poll
+ * *map_fd*.
+ *
+ * @param map_fd File descriptor of a BPF_MAP_TYPE_RINGBUF map.
+ * @param opts Options, can be NULL.
+ * @return A ringbuffer object on success; NULL and errno set on error.
+ */
+LIBBPF_API struct ring *ring__new(int map_fd, const struct ring_opts *opts);
+
+/**
+ * @brief **ring__free()** frees a ringbuffer object created with
+ * **ring__new()**. Rings returned by **ring_buffer__ring()** are freed by
+ * **ring_buffer__free()** and must not be passed to this function.
+ *
+ * @param r A ringbuffer object, can be NULL.
+ */
+LIBBPF_API void ring__free(struct ring *r);
+
 /**
  * @brief **ring__consumer_pos()** returns the current consumer position in the
  * given ringbuffer.
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index c9945da72ac3..a8ad65e0a88e 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -480,7 +480,9 @@ LIBBPF_1.9.0 {
 		bpf_program__load;
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
+		ring__free;
 		ring__invalidated;
+		ring__new;
 		ring__next;
 		ring__release;
 		ring__rewind;
diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index d5d0fbd41c96..b1a385126f6d 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -40,6 +40,8 @@ struct ring {
 	size_t page_size;
 	int map_fd;
 	bool overwrite;
+	/* created by ring__new(), not owned by a ring_buffer */
+	bool standalone;
 };
 
 struct ring_buffer {
@@ -244,6 +246,44 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 	return libbpf_err(err);
 }
 
+struct ring *ring__new(int map_fd, const struct ring_opts *opts)
+{
+	struct ring *r;
+	int err;
+
+	if (!OPTS_VALID(opts, ring_opts))
+		return errno = EINVAL, NULL;
+
+	r = calloc(1, sizeof(*r));
+	if (!r)
+		return errno = ENOMEM, NULL;
+
+	r->page_size = getpagesize();
+	r->standalone = true;
+
+	err = ringbuf_map_ring(r, map_fd);
+	if (err) {
+		ringbuf_free_ring(r);
+		return errno = -err, NULL;
+	}
+
+	return r;
+}
+
+void ring__free(struct ring *r)
+{
+	if (!r)
+		return;
+
+	if (!r->standalone) {
+		pr_warn("ringbuf: ring__free() called for a ring owned by ring_buffer, map fd=%d\n",
+			r->map_fd);
+		return;
+	}
+
+	ringbuf_free_ring(r);
+}
+
 void ring_buffer__free(struct ring_buffer *rb)
 {
 	int i;
-- 
2.53.1-Meta

