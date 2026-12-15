Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349949;
	b=2vJwfku3vfCerVMVuGAQ2ampQV5/MBtgRDhr9MybWg5HQ4RoYOX1Y+i3jb1aASZPasuS
	 6VNck9T1CywpMvz2DYA3wIbv7ghufkztXbEyC+/jXuDYhGZhLF36omTVDJzewwAeFKRK4
	 NsK5u8taTqoutAB8U252vZYGJoibIGAjNjRWUsFdRUI2B7bXR3K7XTkLRMHW9W31Q2Uh4
	 ndQb4qgYujQAxi5FMKZ3G1RTNQxndE8KsKjUdMy7kUBxw0SQGlmxy17ixNJ2ZTlm/viYG
	 iAShC/xeCB4cYhvAokJoizenbY0bryeoI+7kiRhjJmio7tyYnpbPUGB7/Da0NFJdqXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=61EPkF/w+EUlGTv2xa/ZihDL1V2V2bPgwpDM0OoqhY4=;
	b=fUFIL1W2cs+6F74UxMr6mib/xLXCkIHMhtxH8QGL+OO7J/QTg0e3b+/QiGf0UQ3m1gc9
	 Z/mlJMxTkCOMtDt5teTkebruNsMl5whIrXQ2KYWNql7nLZYWP52wRxFdcMNb1KeV3Bn4x
	 WZGiY1wnBRIEwIOhkfxJpDt1SWuLvKC5XXyh3EbqtKhYC+7z7VgVql4MJSapiNUIXl7FV
	 tbtj+Y5/77wLvjOAMr5znT7mV2valkHFXC34aeulmtZAWKFlXaGNcrO97vUJ5tDKbtasI
	 cIWPeP9SVocOoRjO/Pn7XGOuhstpQpBHWXgwFoONp5Dg7JClXiaOZndi0R5RQUYKiwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S7IDBZaU;
	arc=none smtp.remote-ip=74.125.230.139
Received: from mail-qv2-f11.google.com (mail-qv2-f11.google.com [74.125.230.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F51606A324
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F51606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S7IDBZaU
Received: by mail-qv2-f11.google.com with SMTP id 6a1803df08f44-923f355c8e6so4498066d6.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349948; x=1797954748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61EPkF/w+EUlGTv2xa/ZihDL1V2V2bPgwpDM0OoqhY4=;
        b=S7IDBZaUnGrJDPT5sYADsPKJ/oqmg/CQW8UmZ559LTmzyl5myA+Oo3TeZNp3cE8y1u
         uCb9e31YYfdXBT5z9xSkQJgq2VLuXbxoUeZQJZyyDbz1TGTpnTNrFy/N614cHwOLfsoT
         ZJnVVnwXhT3x9BIuaGkNuBGL8F3E+H1Nr7eO0eyoKmm4SxWsHmaS8IPTh24f/h4VUVbH
         OuCenlnUs3VOY7PJyCNfmOo5W+AZGc5mMQMgc1tJPZCv/j9EwWsYfTvzKDtHpF7ZnDvK
         EnNzk/NJ6TR1oqyVZ48M0aseZ3Nz52qhEU8+a/GxD1LgV6P/toE6n81OZu7t9Uw0lbOV
         JaXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349948; x=1797954748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=61EPkF/w+EUlGTv2xa/ZihDL1V2V2bPgwpDM0OoqhY4=;
        b=qyINBshKzCQeaMmOWsky6I6/3q5EfYRDBIvT3dKtxIBIa8b5q/OUnauUKMi87VZhCd
         J0Oqaz0Wvd+1z70H0AuTicKBJA5fCyGxmF4QQEL6IplcOtodzv3mpSR9eEbTze+LCnB8
         LyULyCTotcWAmrV0nHgNQRMil6KlYc8QyBXbxvnk0zmppTWXttVzi6beVLbHogpljs0g
         XucxK0SA/brmhuIb8O1KqT7z5th7mqyP91UXqrxFjqZum3R3IE4FkdmN6kBqRLScY9ca
         Y6gYlfMzRwcdLyBYqVZLZol/jYifPYR32OTlI6bMQJej4o3B+Dg5omKeUn5Hg/bJm530
         PVuw==
X-Gm-Message-State: AB4q+uHehR7Uwn0EuLvHVnpZEeP9Eb8ILqzOEXgnP3kvMaFqxXRh/qgi
	679UYjbF9qyhEnUumpMZPWM8FTOiRr4R1hb3Fz4OFePbBYTh4WKJaaNFa/+kwqfXilE=
X-Gm-Gg: AZFdTZetIkrdQZUUOdqdCWoeOSCmcKIUUwRikGu/WYCvIpgYs95rSZWO5XmurU9o/gD
	FUieUGiwzglXSJGcZBV26ot3JLzRhVXMPcvU84u2ZqbgF2eM8MxDSWDXlol6GnVyxv482NymoVz
	R4KL3WYZldY4g3YQD1zZ1DQALvfF1Vqri7jK3HGtlR1k0wreUPGMR0k7Bww7Q3EaeZ+zro4jLpE
	o+oFzuYdZqe0JRY6spyCSHDxzfM5R8jG/dp7p2zOl4BrZqPr0zT6afeIYKE4WsqCms17Ob7KzwG
	eAAXh7SmfX4zAmWdNSIw92j12VbRNoVWVD1IeEga6o2NRVUGMpdk9+jlTrlCwLTgjhDKfOejAY/
	86XYpPcQPYLtbmSHMCSanwOx1zEGvUj9gdqQmXyvsvV27T4XIoxKoAqONoiDYAQe5n0AobmXtL5
	DlPqUIYw+Xod8pwrARKz+gi1l7HxIFsu+pipfhzRPnxu5Zzzk8rZ9F3GLFy2UZYnQJihV97SjAm
	Rj9mbB/2lgzVbCl9q4nu7YVtYq4R3/awaNLVTn0bgBkmoUxlYCdmcml0FwDGaEgK6wolEEUvIPS
	XPyIpWs6NIaI1SsVallJqdc7jKnQA9ePIzkm9yd918588tTaJ5SuoE4l6iaiKn2CZnbo5Bxdt5F
	29+455CGNXoCCovtM642isX30zoTqNkYraS+d
X-Received: by 2002:ad4:5c6d:0:b0:91f:882:4854 with SMTP id 6a1803df08f44-92423bff50bmr45247766d6.55.1797349947720;
        Tue, 15 Dec 2026 07:52:27 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:73::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92426a576a6sm13322246d6.36.2026.12.15.07.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:52:27 -0800 (PST)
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
Subject: [PATCH bpf-next v2 04/10] libbpf: Account for the overwrite position in ring__avail_data_size()
Date: Tue, 15 Dec 2026 16:52:12 +0100
Message-ID: <bd23c771481f6d572ec6192571892cdebda38b57.1797349889.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3781; h=from:subject:message-id; bh=yheXzeqtFTk0NPLUdv+d+HioWmwIaHCb8CMKqlQL6tw=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsxiWnpJf6V3PER6b0HD14r/rn9xCX9+Yf77pyazOff++hj wImUjlIWBjEuBlkxRZaS//uYjE9U/g60XcYNM4eVCWQIAxenAEykT5iRYcda928ra+aW3pXvks/Yof +b03i5+++rvnav2+3t/rMHFzL8Uw19fUOKL3TSgorPf75nvo84Ebnp/b36z149sZ3nFrK0MQAA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

In overwrite mode the kernel overwrites the oldest records when the ring
buffer is full, and keeps the position of the oldest record that is still
there in overwrite_pos. The records between consumer_pos and overwrite_pos
are gone, but ring__avail_data_size() still counts them.

Read overwrite_pos, which is the third unsigned long in the producer page,
and return min(producer_pos - consumer_pos, producer_pos - overwrite_pos),
like ringbuf_avail_data_sz() does in the kernel.

A 32-bit libbpf can run on a 64-bit kernel, so it gets the size of the
kernel's unsigned long from kernel BTF. Without kernel BTF,
ring__avail_data_size() falls back to returning producer_pos - consumer_pos.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 tools/lib/bpf/ringbuf.c | 59 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 57 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index 78fcb3df243f..8a9d064bfcea 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -21,6 +21,7 @@
 #include "libbpf.h"
 #include "libbpf_internal.h"
 #include "bpf.h"
+#include "btf.h"
 
 struct ring {
 	ring_buffer_sample_fn sample_cb;
@@ -28,6 +29,7 @@ struct ring {
 	void *data;
 	unsigned long *consumer_pos;
 	unsigned long *producer_pos;
+	unsigned long *overwrite_pos;
 	unsigned long mask;
 	int map_fd;
 	bool overwrite;
@@ -72,6 +74,49 @@ static void ringbuf_free_ring(struct ring_buffer *rb, struct ring *r)
 	free(r);
 }
 
+/*
+ * A 32-bit libbpf can run on a 64-bit kernel, so it gets the size of the
+ * kernel's unsigned long from kernel BTF. Returns 0 if kernel BTF is
+ * unavailable.
+ */
+static size_t ringbuf_kern_long_sz(void)
+{
+	static size_t kern_long_sz;
+	struct btf *btf;
+	size_t sz;
+
+	sz = READ_ONCE(kern_long_sz);
+	if (sz)
+		return sz;
+
+	btf = btf__load_vmlinux_btf();
+	if (!btf)
+		return 0;
+	sz = btf__pointer_size(btf);
+	btf__free(btf);
+	WRITE_ONCE(kern_long_sz, sz);
+	return sz;
+}
+
+/*
+ * overwrite_pos is the third unsigned long in the producer page, after
+ * producer_pos and pending_pos, so its offset depends on the size of the
+ * kernel's unsigned long. Returns NULL if a 32-bit libbpf can't find that
+ * size.
+ */
+static unsigned long *ringbuf_overwrite_pos(const struct ring *r)
+{
+	size_t long_sz = sizeof(unsigned long);
+
+	if (long_sz != sizeof(__u64)) {
+		long_sz = ringbuf_kern_long_sz();
+		if (!long_sz)
+			return NULL;
+	}
+
+	return (void *)r->producer_pos + 2 * long_sz;
+}
+
 /* Add extra RINGBUF maps to this ring buffer manager */
 int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 		     ring_buffer_sample_fn sample_cb, void *ctx)
@@ -150,6 +195,8 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 	}
 	r->producer_pos = tmp;
 	r->data = tmp + rb->page_size;
+	if (r->overwrite)
+		r->overwrite_pos = ringbuf_overwrite_pos(r);
 
 	e = &rb->events[rb->ring_cnt];
 	memset(e, 0, sizeof(*e));
@@ -426,11 +473,19 @@ unsigned long ring__producer_pos(const struct ring *r)
 
 size_t ring__avail_data_size(const struct ring *r)
 {
-	unsigned long cons_pos, prod_pos;
+	unsigned long cons_pos, prod_pos, over_pos;
 
 	cons_pos = ring__consumer_pos(r);
+	if (!r->overwrite_pos)
+		return ring__producer_pos(r) - cons_pos;
+
+	/*
+	 * Records before overwrite_pos are gone. Load it before producer_pos, like
+	 * the kernel does, so that it can't be ahead of producer_pos.
+	 */
+	over_pos = smp_load_acquire(r->overwrite_pos);
 	prod_pos = ring__producer_pos(r);
-	return prod_pos - cons_pos;
+	return min(prod_pos - cons_pos, prod_pos - over_pos);
 }
 
 size_t ring__size(const struct ring *r)
-- 
2.53.1-Meta

