Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646456;
	b=qkjZospIWr6Y0oQPuiJ2AjDpT1yrE0yI6f8VDvQj1WQErthr9pjYYXzcLsRvNh1MfqVj
	 SEBam0M8Ct5lQzFu+d7D0q3C+QBfEtYG16AgIFOGFRzl+SIF691alspteIAX+G7opyp+z
	 mbNKk03idaMXVNYzVIALRR0u5KbV0Zj82W4UEE8mxksggG0n/uqgPsXjiCn2gAJLrPutH
	 GQu73B79DqobhZlDfXbkOvj/50mAgUKY00JhHhIgwrVkFzO0X6sSZKRB/nrYVpeOsgX4O
	 EKML8TsA54wg554SkEa/2bh72B6lLba5TDBAcRSmFGFaJqqhryV4cesa2JJPZ/NPBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Lg5xmM/7pBlB8hodmGco5w8sBtDkl/jWnxWY+gxCRlQ=;
	b=4jJzP4DY5vWHbc+hdSjQxptIvVbq75FtoK5Wn6zWQJ1OKv55SkACAb6E/MzUOvC7KeKc
	 InkdGoY/IF5RGFZNfq5R+CWVFukYa95NMXX/z8CVEgYKV+uxLsXbuYkm+UIe1dh8eljg9
	 BuZrctGSmrowbDYUcQVTCgq02QHuvhFji9Xm4Lq6hQbdvUZHWPeJ2iAFOCoeN7HFhlemK
	 9WhTQEStYDq0OV+ISHMCF4rLKzeW4uKr4aKk+kpbeMdsWEknwtYq+U3eoj3XZdnopULEu
	 u3424wFBGmeMjghOCaunS0LY7cbO6MS4EudBaoL7cRahv8RCw22Pxs373mvqd9MZ3+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyzU28FY;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1008606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1008606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyzU28FY
Received: by mail-oo2-f9.google.com with SMTP id 006d021491bc7-71733a926edso1058670eaf.1
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646455; x=1799251255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lg5xmM/7pBlB8hodmGco5w8sBtDkl/jWnxWY+gxCRlQ=;
        b=RyzU28FYhz7GXJX3U7yuNOD8IH/qvVlz1h/dzxKhd+0wgxjtEj+QahCocqx7zjPZvw
         vqj0opSd/s1D3/+U2wMifkzHsacpj0IebSTdFeoKR8HeFFLElA3EERHxxBU1vo+1skI/
         mqXg8M8S7Lwa2npFzqtrUUp8caua/KK8GFusKUz4WhiR61EHGm1vh/H2BBomTiZ6RMNj
         d2L4+mtt1wT4QAi6ZSmDPfdpifkQwB9loY4r/ujE3qQMWp/ARF7F0AFXdFsFlmS/BWOo
         9lxahdMY8t7dX6svwCAXIAOTOLgLIrLo6ace7oeSF1dntkt5QY7jT4Vjsl8qgTF8whFC
         HA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646455; x=1799251255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lg5xmM/7pBlB8hodmGco5w8sBtDkl/jWnxWY+gxCRlQ=;
        b=RRY+dL4PF/KNj5D79Jjk14koVDJ2KU5g4WWn9GtxNTvgrHa9lXXkzz1Sj4foAi7rby
         dcsFpmdzOo9X7HFX+uW9cq5FamANti2tqsU4rvZrnG9KPA3A5k4NcVTv6cxjeComKs7l
         HfrFznnhNdrqZqm4OU7UveB4Q/Q/MzZUGtoA7qtt+POm9HoWxXrmLiTnw++7XuiRKkOA
         NBHin7g4O2P/I8ZFAkWmEMJ8kP3rS7qb9/aZ/W30hpHUfTjWAR3AROE0eaH/v+V+6btR
         REAPXIIdiuhkR1CKkiNaVZIxrNBhogxhgmfVk/tLfELHSWUDfTL+NoeY+eKWlN9tShsw
         u6FA==
X-Gm-Message-State: AB4q+uGXGoU+ApGEteyZDJ31f0Kv8HsXKSedPHhgtVf1ASOSq7jbE/n5
	cwRUsgkIQjtlD3xD+81fVs/45CJ8QrJkl5he4wSKLbhPewBTEop2BDbsc1poQLDPl0s=
X-Gm-Gg: AZFdTZdm7p3+qxJELpOHEYNwLIdagFhtlVguYJODu0/nmojylGKFECCTab52lwKJZBv
	yVnfb2LdBYc01PYc2GZ26T4kxfEfVpn5klGaQdDtO5+nducEpxu+8OMyy2T2EMqWsyNus51olYU
	S/msNsU/AgODqaoyGM0C+c5hEZjiaGdnjLGB3/BE5hkhgPYzQ5HL1z2L+v3MufoOu0ss8a6gK/0
	sK9Ey0ywkFzUCY2v5PAVmCCc65qzy3zPD8FfdAf4zh+YsGzE5OAH8s3qGJgTPq+gVKN1mF8srd3
	lbZouNgweSyWjVGAc1km5SkQijYJnlcQrAE9fUbVce400VfqYV+vm5gXtUu4qsmi2FXxoJGaBjp
	RH/mBy2UKpG9NPUMaABfat6ErO+i2JkVbnzuo2N/JbWN3LZHkMhGT+tfUphq3rdYJe6Sf+a1qP+
	3658ZAuqTrVelyLq9auoznAAmiaqrhF+rgd9n2U/Rh8r3eVM2Gv7Pq7oLpOU9HqQCROkJoOUl/c
	U2hgZSZ+I4MrFCB+TXOtTRHMaAhalbu83ciEkKEBxjNmbHb169KNASKv8x/2PiUiZ+Mqn0eR1Lg
	BEczlqpDpPCVKPZ4G8OKldffrndBNUZ7FvSxI+W+92WllvMVP7RTC9FZFU+k2pmp4tnTwmYNAkp
	0BacTgZvQ68xXY3NQ/qEPR7P5qJ7ohKfCPq3d6ljaX/ec9eeTNfnZ78qLUg==
X-Received: by 2002:a05:6820:2211:b0:743:9c29:bf2b with SMTP id 006d021491bc7-7439c29c59bmr14883597eaf.22.1798646454810;
        Wed, 30 Dec 2026 08:00:54 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:54::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab918sm32736207a34.6.2026.12.30.08.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:00:54 -0800 (PST)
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
Subject: [PATCH bpf-next v3 09/10] libbpf: Add ring__new() and ring__free()
Date: Wed, 30 Dec 2026 17:00:30 +0100
Message-ID: <602f792f392f5c9c4a6a6f251e3f3d69ea04862a.1798645332.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4515; h=from:subject:message-id; bh=VG3fTGGJaLSMkOtYJut7jXJOfBj1lDZHRCdcwY07RDM=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIdtULWzJkdabL0vDJu5+8MzRwNFH7NHV40t382otX5aaeqD5 5nfzjlIWBjEuBlkxRZaS//uYjE9U/g60XcYNM4eVCWQIAxenAEzk5WaG/9U9JTdlp3+fJL7x2vMdX7 hnFpTNmPL2iHGXZIXjP913d9cxMpwLKE3nFHe9f/7/+eafX/ZK33Ngv3Wuc4vKAs79qfO/S7ICAA==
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
index f09844cb2fb4..d82f163619cf 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1598,6 +1598,35 @@ LIBBPF_API int ring_buffer__epoll_fd(const struct ring_buffer *rb);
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
index c93fb91fdcfb..b0546e0295f0 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -481,7 +481,9 @@ LIBBPF_1.9.0 {
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
 		btf__add_loc_param_opts;
+		ring__free;
 		ring__invalidated;
+		ring__new;
 		ring__next;
 		ring__release;
 		ring__rewind;
diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index dc155f63412a..2a047e9ad5bd 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -39,6 +39,8 @@ struct ring {
 	size_t page_size;
 	int map_fd;
 	bool overwrite;
+	/* created by ring__new(), not owned by a ring_buffer */
+	bool standalone;
 };
 
 struct ring_buffer {
@@ -205,6 +207,44 @@ int ring_buffer__add(struct ring_buffer *rb, int map_fd,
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

