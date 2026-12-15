Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349953;
	b=XYXORs4sUJyV3NdXfHRvyluc/Vwi0OqRuKNRCYoz7C5nUPDsq7+vJjjSIYUTcP+qNzqR
	 OEiVYP3PX4S1URt8zQkJ5aPfcU8APaoPCn5sAyIISjsgo4WUV/EBRAZbW8gWN2122GJJA
	 ipXZogQvdBZDaQKQiEVWusRblmXSW1JRV2mMT1OguYFVW+0OKZpYra/AH7Y4Lnbhc9654
	 IqFIdPqwIgnPBdcRLEJ9UcuAEtPgaQ7N3ntAzet/rK/UnWD23H/qrPEVyL9chVnhi/1Y8
	 RDkfRq7hjntzh0S5GYqJKLyKg6n2aXwrjhxWWQ6z2XC71I17H9x2K5KWS3uToQsHMuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=h+pmwfLPjSrm8LCaN6YfBC816bWFQFLb8Z7esY6lGTU=;
	b=b1tZIe9GiUQ6dm5go9BiATihYccM31LKB+1lcDiDeDM1j22votV87WtDPPjvOikpwUee
	 cJQMwniyHadAR2dcv/rRoxJ27kAwlFhsYdkTvCLPyfN26uS4dKCH8VM/cDKSKhKA9CE70
	 ckRKF3beOYwGXRUl5WC7f/E5M859QomtIKdjlIW58waBRGHN7v4x9F4l9Vsgw4ib+UHeV
	 cGxyeCsGnr1bMr4314wGWSqkbdKjq3VYDlt+/+uocecUXaRa3EJcZVvkVXf18d/SsOrzN
	 sRByYJwu9VL1Tz0DqlbujYOko4C8ckADBjdthdy7enxlgij6mJywVDQEkonS18dwNTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W/ldJKlI";
	arc=none smtp.remote-ip=74.125.230.200
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976D1606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 976D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/ldJKlI
Received: by mail-qk2-f8.google.com with SMTP id af79cd13be357-9369a6afaf8so57681285a.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349951; x=1797954751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h+pmwfLPjSrm8LCaN6YfBC816bWFQFLb8Z7esY6lGTU=;
        b=W/ldJKlIgk474yIk0QGpA41eWpbkKx+8GZHNz6Ku/Ca9kh2MCFvGc8otsMkPDuSY4u
         h11ea2AjnVg/YpEblH6gQ/4XwdBDpZqFZMxNs/UntvqYe3vI7YC8/zXNrW7WDgI4y1Ed
         CrrVWtWMcyYKwfflagh63ntYPE3sqEBK0FSX9SCgC+9/d0TX35qiaB6uI9rPq6B0RWpm
         +zRQPlP0B066Kvlr7XAyaUNYGa2Qjhy53kqRB03SZhCItx61PeLslXrivyJODmFq99Je
         CqBovBlTDzKuoH4ZhsZNFykfjQa55d94L9atg3JJZ350zS3bvvAlhc9zgWJnxE6ezzxu
         LjxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349951; x=1797954751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h+pmwfLPjSrm8LCaN6YfBC816bWFQFLb8Z7esY6lGTU=;
        b=pmIQox9iqXRPZPM9Htxvz06PJpo38ccmEaq2x4CW9OLA2XtjFWN+fkzeuOrxQnN5Uo
         yxIytVPHDaKkvwS4vld9Q31Kncg7PyatBtfCWRGt+qADEnVjhWpKTr1AJg5Q0v24tUhy
         8tiuc9raC3XbLoOwM2bYqYZagvFAID7jItbaJoPhxRIj7oPsnomdmwYM2JIe+LsFHrG7
         HEtTP7+KHNbn1ARDgMU8B3ihzdpRv7xARr/RekTnwLtXp/yQaCaZTuEXJt76ts1+jSX/
         +c+icXQJ3IbYn633F+xxGVDe6bs2fkoIalBKBfyjR4KUUjeLufl0I8Zt1UzlPE8Dsy5z
         1lng==
X-Gm-Message-State: AB4q+uFeDF8a23smPgCLqVnMK+jSnj+r3GmAJ/MveF+EYPfVP0dCWuC7
	ZKvxk4AP8sG3p+a/+pg12O9AblS50f6Mh05gCXHGwEuOEcMZYDkL1D4D6xlzTpgll7U=
X-Gm-Gg: AZFdTZe1mTq7hA5cCMgpeOzIijTpdBN0jITuTDNuiCIhOLsGb6IGCjgIoq2szCuz8Yy
	R2RDg7xD4IWJEVQ/ygV++WivVR3Z1zpcR41QZKz5FyV6+3ZwsMDmrQnOITaMbibOE5oL5G+PlTe
	xG4qElhfIWEEBvo5Zx5tkMZUXIuo8UHN0iCSpgH2z+uOsEVnF3tRcSQAqLTbZzvzNAH1Fu8GwKs
	XgmNUlDm/+2SnWEfV3K2Xz1p3yGUKePPhcFvO/KQ8HOLoZxGMnGemiWoLAnPu1LF2vueFkAeYBC
	bRvcdQ5pcUDTN6mCWAtYgEkIGPXDi92lOiiK2Y2eaBmCvQoVVC+AnsmdmSV/NMZkk6e0rsDRZaB
	J5T2OqjqOf1WeKNF1AF5xmBc6shCm4Q3Tv9Y2TFXCtF/3C+WBoNV7eJ/1k4Hgdd41hwJecYIB84
	ZVubc66d+ZQzBrJmh/gISD6AJB41UvGrSCQuAXsifVSGkk/l1Bmw6gOvWJA2cqZHUFBlS5aJxfn
	FgXUDpOgFG9O/JCnwZiHGZz6xSmtnG34o0F3DyI7BemFlUkLCw5x/p+yIIdGw1xzGTsccGZmz6S
	1l9DX6DDeCV10Mpf/ldLoV3BiEC4B0DPEuhYO8krpMUaW7uyft/9vsOXmHidQDTP7hkMC+SzBBn
	oaFEqsiqEpR2PGNxnMaBbzt82t+SdetttnYAS
X-Received: by 2002:a05:620a:17a9:b0:944:941:c060 with SMTP id af79cd13be357-94b0030b102mr1998911585a.15.1797349951472;
        Tue, 15 Dec 2026 07:52:31 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:16::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb302cc9asm143146485a.42.2026.12.15.07.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:52:31 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com,
	Tamir Duberstein <tamird@kernel.org>,
	Xu Kuohai <xukuohai@huaweicloud.com>
Subject: [PATCH bpf-next v2 06/10] libbpf: Add ring_buffer__wait()
Date: Tue, 15 Dec 2026 16:52:14 +0100
Message-ID: <8aebaa2582cba16c1fb2359a045c4dc659ac0412.1797349889.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3894; h=from:subject:message-id; bh=Fo6jHhPB3a3nxY8ly2NX/eLbCtPXIO0FMUuz+45qa3k=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsxiSlg3omTmZ8k2z0OVSaen7zPZuX+5Z0ZM35NjV1V07DS cfPJjlIWBjEuBlkxRZaS//uYjE9U/g60XcYNM4eVCWQIAxenAEykpoeR4T6/d1v2qSTnqXV8+wqmHc +arrw4oMcnmmXBi20i3xQ6ZjD8lVIKTDnEueTpmzB7AXaGrJAlrUZMa584nS6I/BE+3e8pAwA=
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
 tools/lib/bpf/libbpf.h   | 15 +++++++++++++++
 tools/lib/bpf/libbpf.map |  1 +
 tools/lib/bpf/ringbuf.c  | 16 ++++++++++++++--
 3 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index ebce88762426..b03ba997723e 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1561,6 +1561,21 @@ LIBBPF_API void ring_buffer__free(struct ring_buffer *rb);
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
index b2de9a5db701..49bff9a86883 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -483,4 +483,5 @@ LIBBPF_1.9.0 {
 		ring__next;
 		ring__release;
 		ring__rewind;
+		ring_buffer__wait;
 } LIBBPF_1.8.0;
diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index d25e585fd4b6..7845f8734aa9 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -433,9 +433,9 @@ int ring_buffer__poll(struct ring_buffer *rb, int timeout_ms)
 	if (err)
 		return libbpf_err(err);
 
-	cnt = epoll_wait(rb->epoll_fd, rb->events, rb->ring_cnt, timeout_ms);
+	cnt = ring_buffer__wait(rb, timeout_ms);
 	if (cnt < 0)
-		return libbpf_err(-errno);
+		return cnt;
 
 	for (i = 0; i < cnt; i++) {
 		__u32 ring_id = rb->events[i].data.fd;
@@ -451,6 +451,18 @@ int ring_buffer__poll(struct ring_buffer *rb, int timeout_ms)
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

