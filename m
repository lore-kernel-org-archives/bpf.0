Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349954;
	b=D+PW1hTu3bm683aJSgxWFlXZMvoQaFf0pXW/h4enf/cwm7Xdb8UJ0oj0QgvUO/NoQAVg
	 hSeHueKiYqe/bJUqjEQuXJ0O6gNj5oybewjRF/1n1OehgvYDpQb/O5Gl3QbHEwOJaHTId
	 oG/Ac/CzMIFxLeErcbmTuQAz310c9ev14OnECGimW7BLaP1wSi5Be4b3VEuNQLxP07QAC
	 WexQbSiwbW2UQOW3xGNn2I58j+r74gXoATh3uPpjkbnrDJpAfoxMjiM6jjlqOsJhlk8Ot
	 kJ3Yb8Aj5A27PDZR1rFcf0WR4bGmm7k7/wHQUgw5daaPcaWj/nm6YmSsyIlJfmtVOnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=m0xIYthAlxXIeUonm/FRoUmdgZlhcW//AiiIdrgCvhM=;
	b=s/xpcgE9/CNrpYCXm5Y1d+/5e6P7ZnsdqyLMnmc02lprzYj1uXRaNG41lNdQ4MvHz4H2
	 l+w/4FmcRcP2uDEoiSP2rEX8P2yupEn/7XwU2A75tEhDWsoG5VEq51iUamXBm9KqMziPv
	 YXKJoMPpl5Ry18CL9WJJ7boBriw+CQpfdw8R78fVco028gcneqO82Ut71bJhDIME2V+0I
	 nxUfF1iMoUNv1Bqk6vpoGNTCdyBrEdnSVpQSCa9SfFIlbNuxLelYbrtcvhY27DZyjPCmk
	 9Ymjr2d7yWjs5ztvml3yQKot8Iwwt9btxO6+/tpuIl2VFf3oq2kyrv6XFqFdiTFpJqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8o6hyh5;
	arc=none smtp.remote-ip=74.125.230.198
Received: from mail-qk2-f6.google.com (mail-qk2-f6.google.com [74.125.230.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B196606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B196606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8o6hyh5
Received: by mail-qk2-f6.google.com with SMTP id d75a77b69052e-55eda923c3aso5909441cf.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349953; x=1797954753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0xIYthAlxXIeUonm/FRoUmdgZlhcW//AiiIdrgCvhM=;
        b=k8o6hyh5B137WZDzK0RFlzy0sF1ZJWrA7MXPYo09AlnIAuRBA9uNW9vhT/bbIMrJF/
         ClDjjTmqst6taKe7JixhRX+857bMjpVMhGcDfHBh4BfoYmViGshMziitO63EJnr+eVAQ
         T1bVrgSIxuNFkQemrmljP+z4LgzpCyqQvwXVTr1DkRPaKdkgBwdRrThhBBrzaNz/HGl7
         GvH5AwJ/vCKK5DobmWFg11gduju67ZmIehtAm+ts+5bVkFQglLWC046kGprs6Lozqsuy
         GE1m9zzy3NJOYSRyf/NnHDB5h30nuMOsJMEGefYed0Gl0d5KJDPd17aTYgLTtO6gimdC
         af5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349953; x=1797954753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m0xIYthAlxXIeUonm/FRoUmdgZlhcW//AiiIdrgCvhM=;
        b=Eub/9GQst17xHveTX1Ttcl/LKjfGaFzsM7P684OBG9Ddatmp3KI6sEjS4ujKtkhIrX
         Gw6W5XX18ElxksqiyV/gNQ13T0jygS1F8FsAc6mGAeP9nIS7agU1js3LI7PmvaAqbklh
         hTBk3CEAL1moI3WVQMunR5osw4FcHONtAi5TNkzTlQPDxwHe1TIeLwWnEc78NAD/wsPh
         0iGcDw9qrY/03QMhV1Xxq8GmRhBmWjUMkrV0nCmOszZX4fyvMwpPH1tHYTNljwY9rdjU
         saWlYaydYuIcYGWs6I5UxS/4tm9eNtpsbigF+HyZgJw/atO3PZVJewD+aNrWocABh1r+
         ZBfA==
X-Gm-Message-State: AB4q+uEz3HqWJ2CFYC9rDOs7FQoawgz9W4bQP6WDkWh1GkEX9pYJD2N8
	Ob/wAEPdJgVMHb1wvzRjJK+WHxh8xP8fvaeK/27as/17t27wuh8Uodhi3g1zYKlhLdQ=
X-Gm-Gg: AZFdTZc9S2AvXJgPJUKgaTnMS8kXfQIWswGK5wg45du2zsZw8Gd7xS7zZkqvO66HHpt
	aE2qOEu9zvC7yrac0Ic/Vhr2KBxgfqp9JQzyguNsQeanYZ3M6XYPhcPn8mjDNwrBtnbjCAQtsCP
	hsvxx3Ek0JE+sceZJ+JT/N5HTdx9XRV4qT/0aLuc1Uvgc9rrErNtM8wZsZ2xFDBoqXQ5EdaRELM
	blBRNelCN67ZpLEXqlJHDiVVk+l6e7gz99sqNA3l6LhQ6fVvd0A50IFXnlUalC9X3kdfmq9v1I4
	OfHhEB/r896dZqPgwiJN3hkwt4Cgfh26rdvWYmI9E2vZ6TMkWrjjobzekJlH6krYaxvBepcdqHx
	sdHSObxT3uiAKHXKE0PrfzqlsSgQKDFm9ZB5wiUT3PJxbptbfJAqpz7/4sSv4V5rnuVAYWKcYoV
	L8xsjQBQv67pztS/wHRe17Urq/9FRJK/kZYNJYmOYC0638K4ZvtYEkyy7kw2xWxmQqsEmXPg/5J
	21P+kF/tRcEwQcdCSlBeYr+U2w8tve6OWb45IajeweI99eKRvRnV3xbHxblCsWTn03dUKRLMqem
	4jWxlXm5OciLX0ov4U//0oK3nEJKlEqDITrVF7T1Q5+/lvia1rS51qBmR+PIm2u3Zd2w/ubdpnt
	zSuUpXuDwQtg/v8C07iSoONQ5ddfxACbko+o=
X-Received: by 2002:a05:622a:7b87:b0:560:2503:1dd8 with SMTP id d75a77b69052e-5602fe5ada3mr41527261cf.57.1797349953037;
        Tue, 15 Dec 2026 07:52:33 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:b::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603305e7e0sm14288071cf.1.2026.12.15.07.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:52:32 -0800 (PST)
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
Subject: [PATCH bpf-next v2 07/10] libbpf: Support overwritable ring buffers in the record API
Date: Tue, 15 Dec 2026 16:52:15 +0100
Message-ID: <e67c9314275f1e9fb259d89794d81c802714d187.1797349889.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9300; h=from:subject:message-id; bh=5lE+hdhY51dw5QWI6/GIi6A0G0PB4cWDsQmM5/jYnwo=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVsxiflM3mxL49TeHyvs9f6lPOXhK3XXvH3n6Mx+ZktFhXVO nFc7SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMBG9yYwMJ4xX2cyd+OtsSmRjONe95s afjf+t1B2vvdv9ryx2b2l6FcP/jFvL38TOuMi1ec6cbuYvrdEOraEF7dMOn3DtVJwSd2orLwA=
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

A 32-bit libbpf needs kernel BTF to find the overwrite position; without
it, ring__next() and ring__release() fail with EOPNOTSUPP. Its positions
wrap after 4 GiB of records, so a consumer that falls that far behind the
producer can get garbage as a record.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 tools/lib/bpf/libbpf.h   | 35 ++++++++++++++-
 tools/lib/bpf/libbpf.map |  1 +
 tools/lib/bpf/ringbuf.c  | 96 ++++++++++++++++++++++++++++++++++++++--
 3 files changed, 126 insertions(+), 6 deletions(-)

diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index b03ba997723e..b2115d1e16eb 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1692,6 +1692,9 @@ struct ring_rec {
  * Each call overwrites the previously returned struct ring_rec, so copy the
  * struct if its fields are needed across calls.
  *
+ * In an overwritable ring buffer (BPF_F_RB_OVERWRITE) record data can be
+ * overwritten at any time; see **ring__invalidated()**.
+ *
  * @param r A ringbuffer object.
  * @return The next record, or NULL if there is nothing to consume or on error
  * (with errno set; errno is left unchanged when there is nothing to consume).
@@ -1708,8 +1711,9 @@ LIBBPF_API const struct ring_rec *ring__next(struct ring *r);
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
 
@@ -1721,6 +1725,33 @@ LIBBPF_API int ring__release(struct ring *r);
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
index 49bff9a86883..c9945da72ac3 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -480,6 +480,7 @@ LIBBPF_1.9.0 {
 		bpf_program__load;
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
+		ring__invalidated;
 		ring__next;
 		ring__release;
 		ring__rewind;
diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index 7845f8734aa9..a86e2c9b1861 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -539,11 +539,79 @@ static int ringbuf_validate_rec_api(const struct ring *r)
 {
 	if (unlikely(r->sample_cb))
 		return -EINVAL;
-	if (unlikely(r->overwrite))
+	/* a 32-bit libbpf can't find overwrite_pos without kernel BTF */
+	if (unlikely(r->overwrite && !r->overwrite_pos))
 		return -EOPNOTSUPP;
 	return 0;
 }
 
+/*
+ * Overwrite mode: check that whatever was read at pos, and at later positions,
+ * was not overwritten while we were reading it. The producer can overwrite pos
+ * once producer_pos is at least a ring buffer size ahead of pos.
+ */
+static bool ringbuf_pos_valid(const struct ring *r, unsigned long pos, unsigned long *prod_pos)
+{
+	/* pairs with smp_wmb() after the producer_pos update in the kernel */
+	smp_rmb();
+	*prod_pos = smp_load_acquire(r->producer_pos);
+	return *prod_pos - pos <= r->mask;
+}
+
+/* ring__next() for overwritable ring buffers */
+static const struct ring_rec *ringbuf_overwrite_next(struct ring *r)
+{
+	unsigned long pos = r->next_pos, prod_pos;
+	__u32 *len_ptr, len, rec_sz;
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
+		rec_sz = roundup_len(len);
+		/*
+		 * A record never ends after prod_pos. If this one does, the producer
+		 * lapped us by 4 GiB on 32-bit and this is not a record header.
+		 */
+		if (unlikely(rec_sz > prod_pos - pos)) {
+			pos = smp_load_acquire(r->overwrite_pos);
+			prod_pos = smp_load_acquire(r->producer_pos);
+			continue;
+		}
+
+		r->next_pos = pos + rec_sz;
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
@@ -554,6 +622,9 @@ const struct ring_rec *ring__next(struct ring *r)
 	if (err)
 		return libbpf_err_ptr(err);
 
+	if (unlikely(r->overwrite))
+		return ringbuf_overwrite_next(r);
+
 	pos = r->next_pos;
 	prod_pos = r->prod_pos;
 	for (;;) {
@@ -582,9 +653,20 @@ const struct ring_rec *ring__next(struct ring *r)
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
+	return !ringbuf_pos_valid(r, r->rec.pos, &prod_pos);
+}
+
 int ring__release(struct ring *r)
 {
-	unsigned long pos = r->next_pos;
+	unsigned long pos = r->next_pos, prod_pos;
 	__u32 len;
 	int err;
 
@@ -605,8 +687,14 @@ int ring__release(struct ring *r)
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

