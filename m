Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527237;
	b=b9IqoyqDvonAQbR04IFv5nih/s77o5l+nOBnQN7ugIG4ugarq7WFywSwqAdASN/Q+UfY
	 8OynJt5OfQaZptF9oAp49WdJ/5E4QbgmoaG/mVE4Gubt3716kuN2iwwK/IqD52aCK1Fk9
	 JXVguodd1FNMeein5NaRFQNd7ScFeQMOyuLDWeyweRLC9JlSX4X0S5kySlqCOkT2XQE7N
	 eZulEcoFJLSapzdCB6209ZJuSwNDREUhXuLqdU3r1FneGCcU6w7+x0n+PQr3GsqG2CZwf
	 cKyy75y0ZZpmFF4s7blhp5e/OeoOac4YvW3HL6FzTE7dpgPDUGMjVcOAPsNxhLZzPMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=BJgupJtx9Flzp1gfO3dq6h4lx0HPfkj8IP/oF4HfwHA=;
	b=IJhpp4GC8ppTTwGtULorjHGawmR1zulj/2/JLqC8NehppRPkHVjdMQXkKL3KJqkDUhXR
	 cVmBLNRaW7D/C2zJmIOmVVYBvkq4j7hZrgp9lwIDzvKxnO4UCqmNfZpBI5ZN9KjT9D6VR
	 X542WgNz7YDdaZIkN4H8nDGGUxYh14SQQopP5zLWkdmK3CZE1M448jZIZnM8dxu8QGcdG
	 KinvESx6CpeH1FAy8pNBHCY452AAtKXL22zC85abDJgq+D2PMIrtV9xtO6ksZ2MjfLJCF
	 vCzGOebxZogPy78+5iH0j2XivtKfKLTl0A0x2rhvJsrpxRlCRllKZeBgqhhWlz6C+xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVlzpHuq;
	arc=none smtp.remote-ip=74.125.230.203
Received: from mail-qk2-f11.google.com (mail-qk2-f11.google.com [74.125.230.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59225606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59225606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVlzpHuq
Received: by mail-qk2-f11.google.com with SMTP id af79cd13be357-93f1c16a058so69181885a.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527236; x=1798132036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJgupJtx9Flzp1gfO3dq6h4lx0HPfkj8IP/oF4HfwHA=;
        b=OVlzpHuqaAHrzeW3knhtIoHyHC5RvPwM8a8ZsQTLnxcY1dV9be7vZQ2fxQrMxp22Rl
         1lVRLMnZ+wlcwFutVq8zIyz8BCDuSTdTkt+CYW6cdDvut4REexJt49QzIofGSOzfG0uR
         j7tGzlK0QKXH/OBfCVy4fq5fhauVwADUuai2nk5612MAzX8ohrxOBtUzDVLyrUJqMc2M
         qiJv2rnoHwddP0xWIfDP3bKwzouZ3PT5ScZ1mAR397qHOgb94ht5JdKAtpzcu9DEL7wr
         9XmZs82uGxjJ3OuN7u4zhKWpGtBo80GjyfwYmhe5qvHqKO+XSm/FvEuT8HHeyAAp26U3
         Tzrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527236; x=1798132036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJgupJtx9Flzp1gfO3dq6h4lx0HPfkj8IP/oF4HfwHA=;
        b=AR8FrwnD/64iWZWuLncvRR1z1Q8D3+RPIrguANJmmoDjlE63yZH5/XOJH7ygvQ7OOl
         jYqF2bpvUve30/97OQRPXhH8Vuxt6RNKbSpCcVUtItuEoa3INTxY1ukrE7w2M0Caqsp+
         4X7/AivLyLseL+OcGX7yuiT4nn/quA7yX9e+ZnUv2J3xeaSv51OsH3m9z51aFHu+o9hx
         1e6EDrkdr2Anv8TIXjJxif9ZmrD+GO8o/1cLUtRjCHGF9EDxXYI0dY9LHamNLF5z+GLV
         BVdVoUe/hhSEj/tPrWO1HTR7o7l17NSEENTu4wm9Bo0I2A6BBcQ6LTEGq2WGWq628DuS
         BxsQ==
X-Gm-Message-State: AB4q+uErxxCHTOqazP8Lj2ISf3Wt8jTlVwTwmxcVjAjv8BbLPMUBVPVd
	vjWo6GwejSsMGz5u+c6W9H5eFQ6ikQSOwCMdBkcLjeFyL30iegTkPduqMEZMPojiHCI=
X-Gm-Gg: AZFdTZeYZBtPuZ/lCazC1KMuwtOPI2i8/+wN5pzC4lN0WbdBkIn2799snw98VFSugDX
	XaJcsw7q75ZcpSCPljEIcCtAKFsaRarbOHXXF0wE5slASGdEINy6k1zG1NznXcRBdXggAhjYBzy
	8wRz1OrJ05VDdsplGHxBtHJYBvxBJd5O1sYkgZZIeIn73dmhbL4xh9LThM2nkFjacZ18PcImW4V
	tbGthNbUb7hwjRwOpf1Bj03X4FJjysG1Emen8NNbseXTlYc30c8lu9DlJ9JOhUeXDt1Hr8iq651
	/+9xX5QBw+oq6/GrkYlwC5KDU3oWxbZc2t4tbGWpu5XCH+umjUihQDrRw0rmU9w3/CuBVSkQ/Ne
	ErnOJfHOjqddp9B86wViXdOGal1xfPWTDgdn0eao2FFwzgI+XnNyTF2vBZrVR50LNhZb1nniBkx
	/sdwQLfgNUenpqRLn7YTr1XbHaznRXrUClDbVW0DM/hbUGla7/hZLTJ8/zRxewPboDTQvt2ZG9S
	HXzCsZrvUxJuELbh1zTfz3AQ1WPfbgPcIUzxQdOekpEhdjNGD8LASK7V3SORiGHp7e4t0BFI9Zp
	K/FiXMpjfYFAUrT/4JihMVsxBSZ/mnhEvFHPTOaEgQ1LWeJzIiSlm7KzIRjBflkYY5gGy7W2jqz
	vgwBLLocLR70Azood+JvJTmkyy7DxC+IAZtrBBKmv55vCyTSzo1gpo/nlYA==
X-Received: by 2002:a05:6214:2f13:b0:91f:288:b3dc with SMTP id 6a1803df08f44-9245338d460mr50036786d6.11.1797527235980;
        Thu, 17 Dec 2026 09:07:15 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e326sm48811526d6.29.2026.12.17.09.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:15 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 18/36] bpf: Add struct bpf_typed_arena and describe its layout
Date: Thu, 17 Dec 2026 18:06:20 +0100
Message-ID: <d96cf21745450d5d40c6f321b448e116f497585c.1797527075.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6023; h=from:subject:message-id; bh=olwAHk6Sa2gJY1gi59synErmwptJpSzhlBW3b2u/kkc=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTI13keUhnikuQacONklOntAsxhmhNGsJtxTDPxWhz1Ep F607SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMBHZ9Qz/DL0f21ctfs86QeJg4F1B6Q vLpX/ILNmnFa8s7e63aIf9O4b/CXEXOHbMWunz7rPwkk8rDiWUbzr22mXLrIc8FiUM+Rvv8QEA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A program can keep kptrs and other special fields in a map value because
the verifier knows the layout of the value and checks every access
against it. The arena that user space maps, the raw arena, has no layout
the kernel can rely on: programs and user space can write any value at
any address. A typed arena holds objects of one struct type from a
program's BTF, so that accesses to them can be checked like accesses to
a map value.

Each typed arena is a separate 4 GiB region of kernel address space that
belongs to an arena map and that user space does not map. It is an
array of slots, each the size of the struct rounded up to a power of
two. Pages are allocated in chunks of the larger of a slot and a page,
so that a slot is either fully backed or not at all. The region is
aligned to 4 GiB, so the low 32 bits of an address in it are the offset
from its start. If base is the start of the region and slot the slot
size, base + ((u32)value & ~(slot - 1)) is then the address of a slot
for any value. This is what lets a program turn a scalar or a raw arena
pointer into a pointer to an object of the type.

Add struct bpf_typed_arena, with the struct's BTF ID, the slot and chunk
sizes and the base of the region, and helpers for the sizes and for the
mask in that formula; it is what the verifier and the JITs see. Add
struct typed_region, private to arena.c, which pairs it with the kernel
range of the region, a struct arena_base, and describe the layout in a
comment above it.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf.h | 35 +++++++++++++++++++++++++++++++++++
 kernel/bpf/arena.c  | 42 +++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 6464d9c43e2a..2d909fe59d63 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -47,6 +47,7 @@ struct bpf_prog;
 struct bpf_prog_aux;
 struct bpf_map;
 struct bpf_arena;
+struct bpf_typed_arena;
 struct sock;
 struct seq_file;
 struct btf;
@@ -274,6 +275,40 @@ struct btf_record {
 	struct btf_field fields[];
 };
 
+/*
+ * A typed arena holds objects of one struct type (btf_id in btf), one per slot,
+ * in a 4 GiB kernel-only region of an arena map. kernel/bpf/arena.c describes
+ * the layout.
+ */
+struct bpf_typed_arena {
+	struct btf *btf;
+	u32 btf_id;
+	u8 slot_shift;		/* log2 of the struct size, rounded up */
+	u8 chunk_shift;		/* log2 of the larger of a slot and a page */
+	void *base;		/* start of the region, aligned to its size */
+};
+
+static inline u64 bpf_typed_arena_size(const struct bpf_typed_arena *ta)
+{
+	return SZ_4G;
+}
+
+static inline u32 bpf_typed_arena_slot(const struct bpf_typed_arena *ta)
+{
+	return 1u << ta->slot_shift;
+}
+
+static inline u32 bpf_typed_arena_chunk(const struct bpf_typed_arena *ta)
+{
+	return 1u << ta->chunk_shift;
+}
+
+/* base + ((u32)value & mask) is the start of a slot for any value. */
+static inline u32 bpf_typed_arena_mask(const struct bpf_typed_arena *ta)
+{
+	return -bpf_typed_arena_slot(ta);
+}
+
 /* Non-opaque version of bpf_rb_node in uapi/linux/bpf.h */
 struct bpf_rb_node_kern {
 	struct rb_node rb_node;
diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index c9bb45127947..28a576148d9e 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -59,7 +59,8 @@ static void arena_free_pages(struct bpf_arena *arena, long uaddr, long page_cnt,
  * The kernel range of an arena: the kernel addresses that programs access it
  * at, the range tree of its free pages, and the work that frees pages.
  * bpf_arena.raw is the kernel range described at the top of this file, which
- * user space maps too; it is called the raw arena below.
+ * user space maps too; it is called the raw arena below. Each typed arena has
+ * a kernel range of its own, see struct typed_region.
  */
 struct arena_base {
 	struct bpf_arena *arena;
@@ -261,6 +262,45 @@ static long compute_pgoff(struct bpf_arena *arena, long uaddr)
 	return (u32)(uaddr - (u32)arena->user_vm_start) >> PAGE_SHIFT;
 }
 
+/*
+ * Typed arenas
+ *
+ * A typed arena holds objects of one struct type from a program's BTF, so that
+ * the verifier can check accesses to them against the struct's special fields,
+ * such as kptrs, as it does for a map value. Programs and user space can write
+ * any value at any address of the raw arena, so these fields cannot live there.
+ * A typed arena is a separate 4 GiB region of kernel address space, which user
+ * space does not map.
+ *
+ * The region is an array of slots, each the size of the struct rounded up to a
+ * power of two. Pages are allocated and freed in chunks, each the larger of a
+ * slot and a page. With 4 KiB pages:
+ *
+ *   struct of 500 bytes: slot of 512 bytes, chunk of 4 KiB
+ *
+ *   base
+ *   | slot 0 | slot 1 | ... | slot 7 | slot 8 | ...
+ *   | chunk 0                        | chunk 1 ...
+ *
+ *   struct of 10000 bytes: slot and chunk of 16 KiB
+ *
+ *   base
+ *   | page 0 | page 1 | page 2 | page 3 | page 0 | ...
+ *   | chunk 0 = slot 0                  | chunk 1 = slot 1 ...
+ *
+ * The start of the region, base (ta.base), is aligned to 4 GiB, so the low 32
+ * bits of an address in the region are its offset from base. For any value,
+ * base + ((u32)value & ~(slot - 1)) is thus the start of a slot, and the start
+ * of a slot maps to itself. So a program can turn a scalar or a raw arena
+ * pointer into a pointer to an object, see bpf_typed_arena_mask(). Whatever
+ * the value, the result points to the start of a slot, so each access through
+ * it lands on the field that the verifier checked it against.
+ */
+struct typed_region {
+	struct arena_base base;
+	struct bpf_typed_arena ta;	/* what the verifier and the JITs use */
+};
+
 struct apply_range_data {
 	struct arena_base *base;
 	struct llist_head *pages;
-- 
2.53.1-Meta

