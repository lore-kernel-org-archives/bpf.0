Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928787;
	b=2/+FOuvNyhBVK18CD5RdC0gquoMeVBHV5hUmdyak4l8E+MuKrWcOpOHPURlQu4RG+FXL
	 vdgQLOnN4oZuzseeUr8O0wcrqROnLzcXVzBRpT3Nx5qaU56JrKcUe0KSkrWuJPHhITsYI
	 wHSQ51UmCbIcfQIdGFyLxY+EWpxrlA9H/7uUZsvkhIA2xr78AKblNRNg1aN9+li1XvLpy
	 EHmEqv3ACKOqB1mdiFPZ+moRtjI40fr4eRq2yHL2shyaFxuJ9URp5lj3zDGfQ6Gog95l/
	 6FJrKw7Cdk92S+cRNo5x18wg1KSSzRNBbkFAvJXO+8O1NHkYmXco1F7NI2COJq2kztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
	b=dtmzl9MHDwe1y5DHz/rM4aCS8DzQohaz8lP/q6TdL4mSjRXgS3IYkV0ft3rT9TbNb7J7
	 H1O8aehGgE2nbIbVwoAWNIo1cIYdh0/Mln+AwMqLKiYxM2YvXazcmOYggDxUEiHV/WLDv
	 b4DvaIiMdlvJKg1ypVC23L24MNsm3eL64e0bcgLj0tQKpFLO2FJZcWvn3jzu0VqSd+u6b
	 mkNGXmSozNsz/VN6/kRbj2+u/LrVBxPpN81VediFrda+Z2VAoBcn+aBh7Y2ngfhcRVkEs
	 wbZZK+cSVxDmK7J+jFIBrVulh6TemaN7dXNbMf1F/N+3/dbM9Jd6eUjnOwwvoAC85Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOChbSJY;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF395606A32E
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 18:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF395606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOChbSJY
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc20334795so1508125e9.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928785; x=1797533585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
        b=aOChbSJYRd6kH0CUVzpFKkjqliowBQ3vH11P7zt8wBgNdZ7VIPUIJOYqW+E8NXltHz
         S3vA7+sgfDfHfUCyIowau2+IMSNTLpDEIm1jNvupm4Pj0VXqheAGPro0SRbpsBym7MsJ
         /ubnDmxYUaqkIuPzbIydFay69Mc0gcS9XQuRFCMwlTMWbRTU7LRZ8lTZdrvPG4kiqBue
         J3H15CZHgpCKB1nF+6Rh6hp94mtNdLD6g/W57P1scwkTX1HcpAJ93XkqOymTHDyyIPOF
         DchuFv9j3jeZSL6f/z4bpTjg4jMcqxFGhTI2YUPJtoCHPAT3J81Vt2rwwJu2yPUwcr6S
         v+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928785; x=1797533585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
        b=q3Y7V97Z2uhavji+Xj7BfCGz8YT5TfHNzAlW+KKQ+s0hENz2wB9hQCehiHEU1w7iLi
         PlSb4/39p5XheyCUzQGPCorAs63gn+3x+PRp6lIHkSSvamO8P5JBm7pU2aWYG4B6Tel5
         JoGYZFGblkSHlxkGmyApAa/WWVMhxJIy94sPwPQ+Fyf8MPtosgeSYeb8pCidoFMCHoiZ
         Gz3EaS0jApsIjmqp0ouerN+hzqAkJOcAK+Qti6wiX5Gi82DrjZUqeM+6RuP0iUUtW+GK
         /rn5ocomaCEk4BCo/Uejsyp6L5Pjo6/jlxL6aHG4cg4HI6lvg5elzp1mWLE/Llx+RRif
         TBuQ==
X-Forwarded-Encrypted: i=1; AL+hErGx9FEqdvdNz/dmGI/KMkA30rn4+ylk6CFonpDTcJ752uiJ7mP47YrMuIezbcuIBbaip+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x8iDT2MbrUhrs45MClh/E7zfXlVGUJ0pUw0jd7eAvJ7v2Vxl3
	WbQQDhFyPsCu3TJeyNXzdV7hVqSpAg5hqWrL6w7nD7n/WKqPZ7SVBlN8
X-Gm-Gg: AZFdTZc2mwmmsRIR95UBlB4Fusc5jp4ZOtxdg0CyHSKD5rhdilUF4LQIoqgPvlCoDE2
	CHIS4edRD7vgw9ooKwKDMw9rPs9FjLUH+4lys9X8rATIcP4qfES3I+8dxWlJMFLqyf1SMuPwmzj
	9ZyjhCgwH4m/T/XXFDMBmRwAkwnB51+Sjl7xbuHvqFOb1upfrpMtG41GnjuVxUYks8j1gBTmjaS
	yTCIfDz4ZLrRdDtVlAbvEjlkl5pHsek5sWc4SYv/QiLEH1D7oe6r4330F5RUj+rcr5u3wBMYmrt
	suKa26OOQxWoKigY1l84qUh2rh5hyjrjPJL53vyOtlXc0+BTCFoC9LjXf7NkOwVa/rhDqz7oEg8
	N8JmCRc/VJUsq57oH071y8hfWsJDjUjVlTmNwIrP79ZZttrkoEkM7Xioli7NVyI3XV2/dujoetT
	l1a6iJgibeIDEYg5IFOu/gzy9Fg31urX2kxmv2Ra6Xyk/RmlS5lRMH6n6ejMMv0nMbAeI0ABj5W
	2NaS8y1wyVKDI3pNxBmWAIARfmzqcptZ1sUAGVWdw5rCqJDq0N3bXF3Uex9uHqzw9MgsL6wRrWZ
	TekPELUyuBMS3rpnLM2lG6w0PiQt+le9Idc=
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr4414325e9.32.1796928785069;
        Thu, 10 Dec 2026 10:53:05 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c66sm3641265e9.3.2026.12.10.10.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:53:04 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] bpf: Add a map_get_pages map operation
Date: Thu, 10 Dec 2026 19:52:53 +0100
Message-ID: <20261210185254.555018-2-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210185254.555018-1-stjepan.poljak@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A BPF ring buffer can be read outside the kernel only by mapping it
into a user process, as its pages are private to ringbuf.c. A
hypervisor can read guest memory directly, so a guest kernel that tells
it where the pages are lets it consume the ring buffer with no copies
and no exits, and with no process in the guest. Add map_get_pages, an
operation that gives the pages mmap() would map, in the same order and
each once, and bpf_map_get_pages() to call it. Like snprintf(), it
fills up to max and returns how many there are, so a max of 0 sizes
the array. Only maps whose pages are fixed for their lifetime implement
it, so that a caller holding a map reference may keep using them; ring
buffers do, and give the consumer and producer position pages and then
the data pages. It gives struct pages, so how they are addressed, by
physical address or through the DMA API, is the caller's to decide.

Signed-off-by: Stjepan Poljak <stjepan.poljak@gmail.com>
---
 include/linux/bpf.h  | 10 ++++++++++
 kernel/bpf/ringbuf.c | 16 ++++++++++++++++
 kernel/bpf/syscall.c | 12 ++++++++++++
 3 files changed, 38 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index ff0436781293..0060f96306e1 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -148,6 +148,15 @@ struct bpf_map_ops {
 				     u64 imm, u32 *off);
 	int (*map_mmap)(struct bpf_map *map, struct vm_area_struct *vma);
 	vm_fault_t (*map_mmap_fault)(struct bpf_map *map, struct vm_fault *vmf);
+	/*
+	 * Fills pages with up to max of the pages mmap() maps from offset 0,
+	 * in order and each once, and returns how many there are, which may
+	 * be more than max: a max of 0 sizes the array. Only maps whose pages
+	 * are fixed for their lifetime implement it, so the pages stay the
+	 * map's until it is freed, and a caller that keeps a reference to the
+	 * map may keep using them.
+	 */
+	int (*map_get_pages)(struct bpf_map *map, struct page **pages, u32 max);
 	__poll_t (*map_poll)(struct bpf_map *map, struct file *filp,
 			     struct poll_table_struct *pts);
 	unsigned long (*map_get_unmapped_area)(struct file *filep, unsigned long addr,
@@ -2918,6 +2927,7 @@ void __bpf_obj_drop_impl(void *p, const struct btf_record *rec, bool percpu);
 
 struct bpf_map *bpf_map_get(u32 ufd);
 struct bpf_map *bpf_map_get_with_uref(u32 ufd);
+int bpf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max);
 
 /*
  * The __bpf_map_get() and __btf_get_by_fd() functions parse a file
diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
index 447863ece26a..1283c8b79e52 100644
--- a/kernel/bpf/ringbuf.c
+++ b/kernel/bpf/ringbuf.c
@@ -241,6 +241,20 @@ static void bpf_ringbuf_free(struct bpf_ringbuf *rb)
 	bpf_map_area_free(pages);
 }
 
+/*
+ * The consumer and producer position pages, then the data pages, each
+ * once: rb->pages has them so from RINGBUF_PGOFF, and only the kernel's
+ * mapping of them has the data pages twice.
+ */
+static int ringbuf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max)
+{
+	struct bpf_ringbuf *rb = container_of(map, struct bpf_ringbuf_map, map)->rb;
+	u32 n = rb->nr_pages - RINGBUF_PGOFF;
+
+	memcpy(pages, rb->pages + RINGBUF_PGOFF, min(n, max) * sizeof(*pages));
+	return n;
+}
+
 static void ringbuf_map_free(struct bpf_map *map)
 {
 	struct bpf_ringbuf_map *rb_map;
@@ -380,6 +394,7 @@ const struct bpf_map_ops ringbuf_map_ops = {
 	.map_alloc = ringbuf_map_alloc,
 	.map_free = ringbuf_map_free,
 	.map_mmap = ringbuf_map_mmap_kern,
+	.map_get_pages = ringbuf_map_get_pages,
 	.map_poll = ringbuf_map_poll_kern,
 	.map_lookup_elem = ringbuf_map_lookup_elem,
 	.map_update_elem = ringbuf_map_update_elem,
@@ -395,6 +410,7 @@ const struct bpf_map_ops user_ringbuf_map_ops = {
 	.map_alloc = ringbuf_map_alloc,
 	.map_free = ringbuf_map_free,
 	.map_mmap = ringbuf_map_mmap_user,
+	.map_get_pages = ringbuf_map_get_pages,
 	.map_poll = ringbuf_map_poll_user,
 	.map_lookup_elem = ringbuf_map_lookup_elem,
 	.map_update_elem = ringbuf_map_update_elem,
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 60c4d84b9aba..8ddeea8870a1 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -1725,6 +1725,18 @@ void bpf_map_inc_with_uref(struct bpf_map *map)
 }
 EXPORT_SYMBOL_GPL(bpf_map_inc_with_uref);
 
+/*
+ * For a consumer of a map's memory other than a mmap() of it, e.g. a
+ * hypervisor that reads it through the guest's physical memory: see
+ * map_get_pages in struct bpf_map_ops.
+ */
+int bpf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max)
+{
+	if (!map->ops->map_get_pages)
+		return -EOPNOTSUPP;
+	return map->ops->map_get_pages(map, pages, max);
+}
+
 struct bpf_map *bpf_map_get(u32 ufd)
 {
 	CLASS(fd, f)(ufd);
-- 
2.53.0

