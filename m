Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646451;
	b=yR8i5BpX/Gzv+SGUC8+OVbWUyfJujR29VA1VjmtVRnKfw2LzDYSb74XQUIrfeJF49iUq
	 cWz1vbpuZ2UDnz7RTenF04axQdXNx81jL6TCgN663Oprimn3Z9FBLG8M5qdnHllMDJxXK
	 DQUv7DZ7qdMKvAHCFbIkCRckUdU2dhtQu1iQnEEarSaDrPKXwdBb5jju7iZpS4SCtoa6P
	 FqCcTiW7qwWer0grswabAgLMo6wBhM7ptVLvnJ9gdeNF+teMPCnlsmw0L8aYf9gUn5ZOu
	 OEYINYmEaYl/LoI/cyF4eupdvL/oFzcRzMixpfC2cgI/UqkkELshVXh4xIDAFUi1zpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=pd9TwclzBTW8taPtMS824pKIrX4lPUF1rJyuRi56TaM=;
	b=CQN7PyRdQD0+rBwfUNhPQ+aPLAMp4l9mtdFZJtLqKF7BnfDoxtQrSWBKBpG4iou8P9Fs
	 gIqZDV5woO15zRd3E6AVVfSQbPcxW89RjD0jJTVT9Rmgg+TW88W5Rjc8FitoHcPIhKrZr
	 Uix5nbRmw2ixwztrEdeqo/dTMWlUw6N+4jUj+oyEekIeWKDatbJoKZFkm6obmx3UljJK+
	 7QME4FTqw9Lhi7+yHuCEuV+Hq3Cu4NVpR5UWHUqDTaPgyn89zUB+bgljUroXtKsJWo7VB
	 b21i0eTjDfUbIzZtTY3elfmTcEyisbXYnrkJeoI38oZj7vTTaGpqXlzzoPGrY8vgVvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MGZ/I7Bx";
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF68606A687
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF68606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGZ/I7Bx
Received: by mail-oo2-f3.google.com with SMTP id 006d021491bc7-7414ab8735dso1897733eaf.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646449; x=1799251249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pd9TwclzBTW8taPtMS824pKIrX4lPUF1rJyuRi56TaM=;
        b=MGZ/I7BxvBF5BwQaziwNWPKCU6MjRH0fDDLlXsw0m3mH4abVAPZpjGHvNRdghBs1DA
         GV5/KD7SN6/r+21oflp9oSnyLFdV0PaLk7ehopkKPSDr0oazeVyGEyu7fIFbamNq0Yk4
         ydKo2sPXVnvj5Hh2IHwMW7iFXd2DHW458zgE0+uSM8T41pEyeI6gNJiNWGfkwX+mHb4d
         35ZyS6Jy37V8C3ecFXl+hGmjm59eS51ZWxtkNZfS/mORhF2BEOHizdgDGNUqMSTMB3SZ
         dEICKvEwrEl0+0JKaa6wTrq6a7gNcTgU4zyYZTJkbnv3SlxSB7xENjcV6rD3fEKt8rZ6
         xT9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646449; x=1799251249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pd9TwclzBTW8taPtMS824pKIrX4lPUF1rJyuRi56TaM=;
        b=jUsf7efR4WQhdvwfLXFX4mONhDEH7rHXTa2zUjjgOv5SZr5TTq59p2mtXBhkFGERHO
         YuEdIenES7NQNMTbPhsEp7ZXUgddY1mWT2R0Uok9mggerY0vRX2vnhoM3zOZ6aGHaSKp
         SfnSy/ckCLQAdPt2LZL/cJJiTUul2L33ACtUWGxKTPo2gCp5Qa7XbPJoVT2QpUbl9YEA
         wFzyYrCfMw5tkPUiH8GmxXTE/VfFOQRWLxPSGz94MhskAMyBaNQcmAxxyYEJ4yAa7nro
         f46jl8RLw4pDX6O/oFH+eD6+nLRsZxWi/hEPwBKVcROWV4I0057V4mHUCid7o9FrSnhC
         ae5Q==
X-Gm-Message-State: AB4q+uG2D5lckyZTHB1+ZLC4DBPSDFwp2Mm3O/BCwcq69jmwF3Ek7G+y
	KmR6KiPG6RjmPrl3ZkJldTofiBfAxtmOGVlqkOrpnAfodEwZJuN5OmbY6USLswioYjU=
X-Gm-Gg: AZFdTZezMoQM5BZEXW/DpZrUbQiyYZ02lc9wCp6HF5MstB8wUoP7RhtBjKcC2uNYKs1
	hWzrwKKfSmqwWoOV/KcZVnH2KLKozs/WwTcKNX190RlatmCmToDdxa/4R2WY6I8Rinx1QcyOPCE
	+uNjLk//1jZSmA49VNzycDqX7g1Kyatnlhl2TKkuNHJdSlBh5Ym2TK5+CXwEZHp2MNhQlSFiJpl
	jqzfcfzJe8M2oI5WpU0VXAL/tCEtCNF3uAcJ4vOi3IZpMZZ/xcf9NKCglv279n0xZ9bENlxFYFM
	wpp45rDRF5GIPsB3QLdh7kdhwBx2I/WBay6ehPxSJVq19mh0R0M4rYUUr1sgUM9vhB+BiNRbbEZ
	AGt91Jd/kXV5K+ctXLt1J6NXSzlDZoWCH3S6pW7brlCk+nPHdwG3EFMNvRYgYVCEAB6ZOGjUXl+
	PAV6CFFYQ6kNOiAuT2wUEGCN9UAPSkIvPtvCpAKDEczNAS/v5yU4JEvoiYwypGtpFCF3UXLkcQz
	3gHQA87gu60lRi/ipfSifKFzz5B9x9bRAq+qG+F3i0WFgEYCcGjkmNmYMQGHu5A3CGTsSG3jY8h
	GYag7QCh9BGWD91DYHuRkoLNRorX1HVzNVU99A+xHgPiny42w3WNwzsfM2VayBwzhyLCAPXUySa
	Mv+LQ14zDU6uqQFZnH091xsJKrfHC7RYz+oNumMpk7Q49+PCFFM36R3PxgQ==
X-Received: by 2002:a4a:e90b:0:b0:731:5798:3bdc with SMTP id 006d021491bc7-73ac695ffc9mr20538491eaf.49.1798646449476;
        Wed, 30 Dec 2026 08:00:49 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:13::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm25387282eaf.7.2026.12.30.08.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:00:49 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	kkd@meta.com,
	kernel-team@meta.com,
	Tamir Duberstein <tamird@kernel.org>,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v3 06/10] libbpf: Add ring_buffer__wait()
Date: Wed, 30 Dec 2026 17:00:27 +0100
Message-ID: <01d6fdbd8f52ffa6f99cc39eb002473f1361232a.1798645332.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4093; h=from:subject:message-id; bh=wu0arxSRp552zBUtmaWxb93iXeqk6xwomIB5EwV+d5o=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIdtULTQ486rSux2el0z1rQ4t423+73N3pfgegW+mmwXni779 kuXfUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIm8qmFkuLd2tqnm49ez3bcJuP9b3l f75G9zWsWxzBnBs9k3RVZtL2L4p7FAzizNxMySoyXq/Zbt0/K72V2V3FcLGnaLZ137vKOTFQA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

ring_buffer__poll() waits for data and then consumes it through the sample
callbacks, so it fails when a ring has no callback. Rings that are
consumed with ring__next() don't have one, so the only way to wait for
them is epoll_wait() on ring_buffer__epoll_fd().

Add ring_buffer__wait(), which only waits via epoll_wait() and returns the
number of rings with data. It works for rings with and without callbacks:
the caller consumes the data afterwards, with ring__consume() or
ring__next() on each ring. ring_buffer__poll() now calls it to wait.

        rb = ring_buffer__new(map_fd, NULL, NULL, NULL);
        r = ring_buffer__ring(rb, 0);

        while (ring_buffer__wait(rb, -1) >= 0) {
                do {
                        while ((rec = ring__next(r)))
                                handle(rec->data, rec->len);
                } while (ring__release(r) > 0);
        }

Suggested-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 tools/lib/bpf/libbpf.h   | 19 +++++++++++++++++++
 tools/lib/bpf/libbpf.map |  1 +
 tools/lib/bpf/ringbuf.c  | 16 ++++++++++++++--
 3 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 8d6870e81a08..311381ab4d47 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1561,6 +1561,25 @@ LIBBPF_API void ring_buffer__free(struct ring_buffer *rb);
 LIBBPF_API int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 				ring_buffer_sample_fn sample_cb, void *ctx);
 LIBBPF_API int ring_buffer__poll(struct ring_buffer *rb, int timeout_ms);
+
+/**
+ * @brief **ring_buffer__wait()** waits until at least one of the rings has
+ * data, without consuming it.
+ *
+ * Unlike **ring_buffer__poll()**, it doesn't call sample callbacks, so it also
+ * works for rings that are consumed with **ring__next()**.
+ *
+ * A ring has data when the producer is ahead of the consumer. It can still
+ * have no record to return, e.g. if the next record is not committed yet or
+ * all records were discarded.
+ *
+ * @param rb A ringbuffer manager object.
+ * @param timeout_ms Maximum time to wait in milliseconds, 0 to not wait at
+ * all, -1 to wait indefinitely.
+ * @return The number of rings that have data, 0 if the timeout expired, or a
+ * negative error code on failure.
+ */
+LIBBPF_API int ring_buffer__wait(struct ring_buffer *rb, int timeout_ms);
 LIBBPF_API int ring_buffer__consume(struct ring_buffer *rb);
 LIBBPF_API int ring_buffer__consume_n(struct ring_buffer *rb, size_t n);
 LIBBPF_API int ring_buffer__epoll_fd(const struct ring_buffer *rb);
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index fadad9996954..48826545a3c9 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -484,4 +484,5 @@ LIBBPF_1.9.0 {
 		ring__next;
 		ring__release;
 		ring__rewind;
+		ring_buffer__wait;
 } LIBBPF_1.8.0;
diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index 3ab743ea22a0..191f4c8cfe9f 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -394,9 +394,9 @@ int ring_buffer__poll(struct ring_buffer *rb, int timeout_ms)
 	if (err)
 		return libbpf_err(err);
 
-	cnt = epoll_wait(rb->epoll_fd, rb->events, rb->ring_cnt, timeout_ms);
+	cnt = ring_buffer__wait(rb, timeout_ms);
 	if (cnt < 0)
-		return libbpf_err(-errno);
+		return cnt;
 
 	for (i = 0; i < cnt; i++) {
 		__u32 ring_id = rb->events[i].data.fd;
@@ -412,6 +412,18 @@ int ring_buffer__poll(struct ring_buffer *rb, int timeout_ms)
 	return res;
 }
 
+/* Wait for data in the ring(s) without consuming it */
+int ring_buffer__wait(struct ring_buffer *rb, int timeout_ms)
+{
+	int cnt;
+
+	cnt = epoll_wait(rb->epoll_fd, rb->events, rb->ring_cnt, timeout_ms);
+	if (cnt < 0)
+		return libbpf_err(-errno);
+
+	return cnt;
+}
+
 /* Get an fd that can be used to sleep until data is available in the ring(s) */
 int ring_buffer__epoll_fd(const struct ring_buffer *rb)
 {
-- 
2.53.1-Meta

