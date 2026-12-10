Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873631;
	b=PCF1OaP88wJB3jht9R6y4NUEz8tvtbUHti/z6OeK0sKY60sJ+2Xn/C5j3q/rsh0e/JE5
	 AKROnOBoKEGdcV6z1rFZO2SNXHzGQKiIhPZHMERltRn3AchfQwY+yTQxgsEOv190LwQPP
	 y2qxa8LgYKn4i5aoDZOQPLnJIlNTa1VhGp4GeKBVeU22jGvg2cBQQTGqLMdG0Qs4FJq/x
	 epEReL/v7Y16PTOa0Am7PSLO0zteJtw7wD1RR+bFQ4vSsNnV6WxfD3uqhVwwEEdPIaVm/
	 emZ9oc6/F0fRwWW9DOCa09eEOH6pYwqq32+oHYMSuIr+YFbwMpSwPTrbKDNozUl3gNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H1WCyec5SjdQf0Q11z5mQEQh+W9mQM/EGO2EWQThoL8=;
	b=GsN+CgAv2M/N78jHULX7eNfEzDpmn1p5uFYrVldjl0Oqox1G6NEwD2a+Zwc6J9jNXkeq
	 kaqBD8CqyRu+9hy3MVatQvOp5hD+vzoWVUN7NMZepBVTavMpY08goEF4R+CMo6Yz9feyi
	 ZKth6/HogkL+7tMIs0yImt2k98l5/zU7sdHHDqgwk38RdBaycI4wUEoeqa0g7bsxU3AJ9
	 pwrjZzc3TmId09MNRo/u+bhzjcf6henCwggN2VDGPUm7nm2qcEZcI6GpAD9VgZjVkVZnG
	 4qyHrXrtffrerzYpoG7I8VcJ9acwDLHhiHYguQJR2i3jhFQ5S5P8qaIBf0wFDOQMqsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muKPsBnj;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7F9606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muKPsBnj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so451826eec.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 19:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873630; x=1797478430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H1WCyec5SjdQf0Q11z5mQEQh+W9mQM/EGO2EWQThoL8=;
        b=muKPsBnjf3AS/4HAWyi8actDD5wcZGYKDDy482UQSmFRh8U2ym8BAVVYZG4sor8Jy4
         85VzkmBNwA9AGcVuzv3X62XYy8h+sKYG2HFlxGlYWDHBp+oKl8SVzbM7kvbpu4zdi7nk
         qiUxTvnSHZiRfWbfysslkjmRm1KJS9N/FWWUtGC92QszwH9BffuItOOkUEG6Jh/d1q69
         wz1Ki709BxZgOB9w2WGvmpF2rBNsUBV6qcDH4sdpooM+gbW1ggOG7GabwhqoZI9TsR0D
         RLpBAJLA/UELRddQAqHhKxmLKkAZPK9CPZA25mz78N5JqeUCdYCMDWoeTWpdjgfEB6tO
         pxkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873630; x=1797478430;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H1WCyec5SjdQf0Q11z5mQEQh+W9mQM/EGO2EWQThoL8=;
        b=245b7hj5b5SYUpa3yIGzCXuojV2ujAMFyYVrU/9Hf4+lyPjy7Z6OD5ZbPGHeSm5n2J
         vWiMowPExYA8/dCGrV9jGmbDe33GEnzT/BKPvbxqsaLmRQ0pUFEsTwltAY3Ppxlzsmb2
         emfp5ya2p5ZNrMZhv+3iHjsjVZAoKdkDap2rm8F1icUTm6uZqw7QAc0u6LT+eZWvU6Qm
         dTkAEd/XGKMSRyoFUNyPi0iak33de+cwH0lJHbKXArJz/TrTbmFDtjtR+ENEwkBbFb8P
         JxafHoY1PKjB5R2zPt4H6JOHCCCRsGJUTjCKXxiMNbBc/wCp6pF17orENoXmCsPt+Jm+
         pIqw==
X-Forwarded-Encrypted: i=1; AL+hErE/rLaWrEkoulo+ZKrvHS8lxdqBNL1lX0hWIe2SwsESaK192GGYvHsVg9UzLTNtlaRyjtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeJuNH5p1cOgVee9qyBwxWZ2HclD9zV+gtlA7XsQbXYszdYYuj
	z18dxiJlrWtgaMcm4Ek078tLwFGwk3+ppBgRtsAXqBdeAiugnK4CNlUr
X-Gm-Gg: AZFdTZeikUwe7RI0LTtpDw8ifSK21/1DQ1/3f6YdfvqXOBOHGpo+v32Hgd1/SCFwcGi
	2Nf06MMksrvVjEw0MVEcgGWiXZUMo71Q4Vh3mVs89MW1l1ek07R38iXjc11aUUL0Ow1pBGyJnpq
	6cU8nlkLUFO5IYmpNVkhtCp/aKNrvCuNYai8Ph9C7mrsQ8QQcqqOOPlEFiR005AMh+waiKi+5kD
	s5jHAyhvlzC83GiWYZa9/JsNIu6dvrd3VxYo/xq9G1+LwZVDRwazBIDQk92ZPT7ni4jqDXHgWfb
	oAj01wmM/RgURFysgs3HetmECzdDjYsp/Qj3LWpvaeHY7tiQ81YnXzJvFbvsnY14ML9yUT+vWBA
	u/EVq6Ktl0TfPaHur2djZtVgOB5zM6JUn/2Kl08D7PVpshczXHiq18HWTQoqLi0Tq+AHBkHpC+/
	pCp4CYphzt9RpKDfJKWEv9vbk/Y0B6ki5ZKkqUfyDH67Ul9YDaE4eUoOIh3FZfipyFlE8pyMgM0
	slnIGjgyiHtT9qI+B/1m6UEI6zSpF8z6pDCCVQGmHT3o+jY7JiMQo93Q9vHcvZL4GRzcGFfFg5F
	TlpsQrfR58rOQBD0qn6LljPZEBJ9gexEVVHLGqLdEP3O2HZ9Ulai1FcZRUXfxPLOveeiAOmENSP
	BYBxRQz6TYX5j+M67F5J1Vg==
X-Received: by 2002:a05:693c:8951:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-389bc36b2cdmr4518573eec.24.1796873629935;
        Wed, 09 Dec 2026 19:33:49 -0800 (PST)
Received: from kali ([14.178.148.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm14769133eec.7.2026.12.09.19.33.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:33:49 -0800 (PST)
From: Tuan Phong <phongforwork06@gmail.com>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org,
	bpf@vger.kernel.org,
	Tuan Phong <phongforwork06@gmail.com>
Subject: [PATCH liburing] test: add io_uring struct_ops BPF_F_LINK link ownership test
Date: Wed,  9 Dec 2026 22:30:10 -0500
Message-ID: <20261210033010.11201-1-phongforwork06@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A BPF_F_LINK io_uring struct_ops map stores a numeric ring_fd that the
kernel re-resolves with fget() on every registration. A ring installed
through one link can be destroyed, the same fd number reused for a second
ring installed through a second link on the same map, and then closing the
first, now stale, link tore down the second ring's registration, because
the kernel unregister path ejected whatever the map pointed at rather than
the registration the detached link had made.

The test drives that sequence and fails if closing the stale link frees
the live ring: a second map is used as a probe that must stay -EBUSY while
the live ring is installed. It uses raw bpf() and vmlinux BTF for the
struct_ops side, since liburing has no bpf wrappers, and the normal
liburing API for the two rings. It needs CAP_BPF/CAP_PERFMON and a kernel
built with CONFIG_IO_URING_BPF_OPS and CONFIG_DEBUG_INFO_BTF, and returns
T_EXIT_SKIP otherwise, so it is a no-op on kernels without the feature.

Builds clean with make -C test bpf-ops-link.t and skips on a kernel
without the feature. On a kernel with it, the test returns 1 before the
kernel change that records the owning link in struct io_uring_bpf_ops and
0 after it.

Assisted-by: Claude Code:claude-opus-4-8
Signed-off-by: Tuan Phong <phongforwork06@gmail.com>
---
 test/Makefile       |   1 +
 test/bpf-ops-link.c | 449 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 450 insertions(+)
 create mode 100644 test/bpf-ops-link.c

diff --git a/test/Makefile b/test/Makefile
index 86a04c6..1cfc79e 100644
--- a/test/Makefile
+++ b/test/Makefile
@@ -74,6 +74,7 @@ test_srcs := \
 	b19062a56726.c \
 	b5837bd5311d.c \
 	bind-listen.c \
+	bpf-ops-link.c \
 	buf-ring.c \
 	buf-ring-nommap.c \
 	buf-ring-mshot.c \
diff --git a/test/bpf-ops-link.c b/test/bpf-ops-link.c
new file mode 100644
index 0000000..ebfcfe9
--- /dev/null
+++ b/test/bpf-ops-link.c
@@ -0,0 +1,449 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Description: regression test for io_uring struct_ops (BPF_F_LINK) link
+ * ownership.  bpf_io_unreg() must only tear down the registration made by the
+ * link being detached, never whatever ops->priv currently points at.
+ *
+ * A BPF_F_LINK struct_ops map stores a numeric ring_fd, re-resolved with
+ * fget() on every .reg.  If ring A is installed via link L1, then ring A is
+ * destroyed and the same fd number is reused for ring B and installed via a
+ * second link L2 on the same (still READY) map, closing the stale link L1 used
+ * to eject ring B's registration -- a registration L1 never owned.
+ *
+ * Fixed by recording the installing link in struct io_uring_bpf_ops and only
+ * ejecting when ops->link == link.
+ *
+ * The test needs CAP_BPF/CAP_PERFMON and a kernel built with
+ * CONFIG_IO_URING_BPF_OPS=y + CONFIG_DEBUG_INFO_BTF=y; it returns
+ * T_EXIT_SKIP whenever those preconditions are not met.
+ */
+#include <errno.h>
+#include <fcntl.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+
+#include <linux/bpf.h>
+#include <linux/btf.h>
+
+#include "liburing.h"
+#include "helpers.h"
+
+#ifndef BTF_KIND_DECL_TAG
+#define BTF_KIND_DECL_TAG 17
+#endif
+#ifndef BTF_KIND_ENUM64
+#define BTF_KIND_ENUM64 19
+#endif
+
+static int sys_bpf(int cmd, union bpf_attr *attr)
+{
+	return syscall(__NR_bpf, cmd, attr, sizeof(*attr));
+}
+
+/* ---------------- minimal BTF parser ---------------- */
+
+struct btf_blob {
+	const char *base;
+	size_t len;
+	const char *types;
+	uint32_t type_len;
+	const char *strs;
+};
+
+static void *read_file(const char *path, size_t *out_len)
+{
+	int fd = open(path, O_RDONLY);
+	struct stat st;
+	void *buf;
+	size_t off = 0;
+
+	if (fd < 0)
+		return NULL;
+	if (fstat(fd, &st) < 0 || st.st_size <= 0) {
+		close(fd);
+		return NULL;
+	}
+	buf = malloc(st.st_size);
+	if (!buf) {
+		close(fd);
+		return NULL;
+	}
+	while (off < (size_t)st.st_size) {
+		ssize_t r = read(fd, (char *)buf + off, st.st_size - off);
+
+		if (r <= 0) {
+			free(buf);
+			close(fd);
+			return NULL;
+		}
+		off += r;
+	}
+	close(fd);
+	*out_len = st.st_size;
+	return buf;
+}
+
+static uint32_t tk(const struct btf_type *t) { return (t->info >> 24) & 0x1f; }
+static uint32_t tv(const struct btf_type *t) { return t->info & 0xffff; }
+
+static size_t btf_type_bytes(const struct btf_type *t)
+{
+	uint32_t kind = tk(t), vlen = tv(t);
+
+	switch (kind) {
+	case BTF_KIND_INT:		return sizeof(*t) + 4;
+	case BTF_KIND_ARRAY:		return sizeof(*t) + sizeof(struct btf_array);
+	case BTF_KIND_STRUCT:
+	case BTF_KIND_UNION:		return sizeof(*t) + vlen * sizeof(struct btf_member);
+	case BTF_KIND_ENUM:		return sizeof(*t) + vlen * sizeof(struct btf_enum);
+	case BTF_KIND_FUNC_PROTO:	return sizeof(*t) + vlen * sizeof(struct btf_param);
+	case BTF_KIND_VAR:		return sizeof(*t) + sizeof(struct btf_var);
+	case BTF_KIND_DATASEC:		return sizeof(*t) + vlen * sizeof(struct btf_var_secinfo);
+	case BTF_KIND_DECL_TAG:		return sizeof(*t) + sizeof(struct btf_decl_tag);
+	case BTF_KIND_ENUM64:		return sizeof(*t) + vlen * 12;
+	default:			return sizeof(*t);
+	}
+}
+
+static int btf_init(struct btf_blob *b, const char *path)
+{
+	const struct btf_header *h;
+
+	memset(b, 0, sizeof(*b));
+	b->base = read_file(path, &b->len);
+	if (!b->base)
+		return -1;
+	h = (const struct btf_header *)b->base;
+	if (h->magic != 0xeb9f || h->hdr_len + h->type_len > b->len)
+		return -1;
+	b->types = b->base + h->hdr_len + h->type_off;
+	b->type_len = h->type_len;
+	b->strs = b->base + h->hdr_len + h->str_off;
+	return 0;
+}
+
+static const struct btf_type *btf_find_struct(struct btf_blob *b,
+					      const char *name, uint32_t *out_id)
+{
+	const char *p = b->types, *end = b->types + b->type_len;
+	uint32_t id = 1;
+
+	while (p + sizeof(struct btf_type) <= end) {
+		const struct btf_type *t = (const struct btf_type *)p;
+
+		if (tk(t) == BTF_KIND_STRUCT && !strcmp(b->strs + t->name_off, name)) {
+			if (out_id)
+				*out_id = id;
+			return t;
+		}
+		p += btf_type_bytes(t);
+		id++;
+	}
+	return NULL;
+}
+
+static int btf_member_off(struct btf_blob *b, const struct btf_type *t,
+			  const char *name, uint32_t *type_id)
+{
+	const struct btf_member *m = (const struct btf_member *)(t + 1);
+	uint32_t i;
+
+	for (i = 0; i < tv(t); i++) {
+		if (!strcmp(b->strs + m[i].name_off, name)) {
+			if (type_id)
+				*type_id = m[i].type;
+			return m[i].offset / 8;
+		}
+	}
+	return -1;
+}
+
+/* ---------------- bpf helpers ---------------- */
+
+static int load_loop_prog(uint32_t attach_btf_id)
+{
+	struct bpf_insn insns[2];
+	static char logbuf[1 << 16];
+	union bpf_attr a;
+
+	memset(insns, 0, sizeof(insns));
+	insns[0].code = 0xb7;	/* BPF_ALU64 | BPF_MOV | BPF_K */
+	insns[0].dst_reg = 0;
+	insns[0].imm = 0;
+	insns[1].code = 0x95;	/* BPF_EXIT */
+	memset(logbuf, 0, sizeof(logbuf));
+
+	memset(&a, 0, sizeof(a));
+	a.prog_type = BPF_PROG_TYPE_STRUCT_OPS;
+	a.insn_cnt = 2;
+	a.insns = (uint64_t)(unsigned long)insns;
+	a.license = (uint64_t)(unsigned long)"GPL";
+	a.attach_btf_id = attach_btf_id;
+	a.expected_attach_type = 0;	/* member index of loop_step */
+	a.log_level = 1;
+	a.log_buf = (uint64_t)(unsigned long)logbuf;
+	a.log_size = sizeof(logbuf);
+	return sys_bpf(BPF_PROG_LOAD, &a);
+}
+
+/*
+ * The kernel requires a non-kernel BTF fd when btf_vmlinux_value_type_id is
+ * used (map_create -> btf_get_by_fd(attr->btf_fd)).  Any loaded BTF works; it
+ * is not used to resolve the struct_ops value type.
+ */
+static int load_dummy_btf(void)
+{
+	struct {
+		struct btf_header hdr;
+		struct { uint32_t name_off, info, size, int_data; } int_type;
+		char strs[5];
+	} __attribute__((packed)) blob;
+	static char logbuf[4096];
+	union bpf_attr a;
+
+	memset(&blob, 0, sizeof(blob));
+	blob.hdr.magic = 0xeb9f;
+	blob.hdr.version = 1;
+	blob.hdr.hdr_len = sizeof(struct btf_header);
+	blob.hdr.type_off = 0;
+	blob.hdr.type_len = sizeof(blob.int_type);
+	blob.hdr.str_off = sizeof(blob.int_type);
+	blob.hdr.str_len = sizeof(blob.strs);
+	blob.int_type.name_off = 1;			/* "int" */
+	blob.int_type.info = (1u << 24);		/* BTF_KIND_INT, vlen 0 */
+	blob.int_type.size = 4;
+	blob.int_type.int_data = (1u << 24) | 32;	/* signed, 32 bits */
+	memcpy(blob.strs, "\0int", 4);
+
+	memset(&a, 0, sizeof(a));
+	a.btf = (uint64_t)(unsigned long)&blob;
+	a.btf_size = sizeof(blob);
+	a.btf_log_buf = (uint64_t)(unsigned long)logbuf;
+	a.btf_log_size = sizeof(logbuf);
+	a.btf_log_level = 1;
+	return sys_bpf(BPF_BTF_LOAD, &a);
+}
+
+static int create_struct_ops_map(uint32_t value_type_id, uint32_t value_size,
+				 int btf_fd)
+{
+	union bpf_attr a;
+
+	memset(&a, 0, sizeof(a));
+	a.map_type = BPF_MAP_TYPE_STRUCT_OPS;
+	a.key_size = 4;
+	a.value_size = value_size;
+	a.max_entries = 1;
+	a.map_flags = BPF_F_LINK;
+	a.btf_fd = btf_fd;
+	a.btf_vmlinux_value_type_id = value_type_id;
+	return sys_bpf(BPF_MAP_CREATE, &a);
+}
+
+static int update_struct_ops_map(int map_fd, int prog_fd, uint32_t ring_fd,
+				 uint32_t value_size, int data_off,
+				 int ring_fd_off)
+{
+	uint8_t *val = calloc(1, value_size);
+	union bpf_attr a;
+	uint32_t key = 0;
+	int ret;
+
+	if (!val)
+		return -1;
+	*(uint64_t *)(val + data_off) = (uint64_t)(uint32_t)prog_fd;
+	*(uint32_t *)(val + data_off + ring_fd_off) = ring_fd;
+
+	memset(&a, 0, sizeof(a));
+	a.map_fd = map_fd;
+	a.key = (uint64_t)(unsigned long)&key;
+	a.value = (uint64_t)(unsigned long)val;
+	a.flags = BPF_ANY;
+	ret = sys_bpf(BPF_MAP_UPDATE_ELEM, &a);
+	free(val);
+	return ret;
+}
+
+static int create_struct_ops_link(int map_fd)
+{
+	union bpf_attr a;
+
+	memset(&a, 0, sizeof(a));
+	a.link_create.map_fd = map_fd;
+	a.link_create.attach_type = BPF_STRUCT_OPS;
+	return sys_bpf(BPF_LINK_CREATE, &a);
+}
+
+static int retry_link(int map_fd, int ms)
+{
+	int i;
+
+	for (i = 0; i < ms; i++) {
+		int fd = create_struct_ops_link(map_fd);
+
+		if (fd >= 0)
+			return fd;
+		if (errno != EBUSY && errno != EBADF)
+			return fd;
+		usleep(1000);
+	}
+	return create_struct_ops_link(map_fd);
+}
+
+/* create a DEFER_TASKRUN ring and move it onto fd number @want */
+static int ring_at_fd(struct io_uring *ring, int want)
+{
+	struct io_uring_params p = { };
+	int ret;
+
+	p.flags = IORING_SETUP_DEFER_TASKRUN | IORING_SETUP_SINGLE_ISSUER;
+	ret = io_uring_queue_init_params(8, ring, &p);
+	if (ret < 0)
+		return ret;
+	if (ring->ring_fd != want) {
+		if (dup2(ring->ring_fd, want) != want)
+			return -errno;
+	}
+	return 0;
+}
+
+int main(int argc, char *argv[])
+{
+	struct btf_blob btf;
+	uint32_t id_ops = 0, id_value = 0, value_size, data_type = 0;
+	const struct btf_type *t_ops, *t_value;
+	int data_off, loop_off, ring_off;
+	int btf_fd, prog1, prog2, map1, map2;
+	int nfd, l1, l2, m2_busy, m2_after, busy_ok, ret;
+	struct io_uring ringa, ringb;
+
+	if (argc > 1)
+		return T_EXIT_SKIP;
+
+	/* struct_ops load + map create need privilege */
+	if (geteuid() != 0)
+		return T_EXIT_SKIP;
+
+	if (btf_init(&btf, "/sys/kernel/btf/vmlinux"))
+		return T_EXIT_SKIP;
+
+	t_ops = btf_find_struct(&btf, "io_uring_bpf_ops", &id_ops);
+	t_value = btf_find_struct(&btf, "bpf_struct_ops_io_uring_bpf_ops", &id_value);
+	if (!t_ops || !t_value)
+		return T_EXIT_SKIP;	/* CONFIG_IO_URING_BPF_OPS not built */
+
+	value_size = t_value->size;
+	data_off = btf_member_off(&btf, t_value, "data", &data_type);
+	loop_off = btf_member_off(&btf, t_ops, "loop_step", NULL);
+	ring_off = btf_member_off(&btf, t_ops, "ring_fd", NULL);
+	if (data_off < 0 || loop_off < 0 || ring_off < 0 || data_type != id_ops) {
+		fprintf(stderr, "unexpected BTF layout\n");
+		return T_EXIT_SKIP;
+	}
+
+	btf_fd = load_dummy_btf();
+	if (btf_fd < 0)
+		return T_EXIT_SKIP;	/* no CAP_BPF */
+
+	prog1 = load_loop_prog(id_ops);
+	prog2 = load_loop_prog(id_ops);
+	if (prog1 < 0 || prog2 < 0)
+		return T_EXIT_SKIP;
+
+	map1 = create_struct_ops_map(id_value, value_size, btf_fd);
+	map2 = create_struct_ops_map(id_value, value_size, btf_fd);
+	if (map1 < 0 || map2 < 0)
+		return T_EXIT_SKIP;
+
+	/* an fd number we can reuse across two rings */
+	nfd = 200;
+	while (fcntl(nfd, F_GETFD) != -1)
+		nfd++;
+
+	/* ring A at fd nfd */
+	ret = ring_at_fd(&ringa, nfd);
+	if (ret < 0) {
+		fprintf(stderr, "ring A setup: %s\n", strerror(-ret));
+		return T_EXIT_SKIP;
+	}
+
+	if (update_struct_ops_map(map1, prog1, nfd, value_size, data_off, ring_off) ||
+	    update_struct_ops_map(map2, prog2, nfd, value_size, data_off, ring_off)) {
+		fprintf(stderr, "map update failed\n");
+		return T_EXIT_FAIL;
+	}
+
+	l1 = create_struct_ops_link(map1);
+	if (l1 < 0) {
+		/* feature compiled but registration unsupported on this ring */
+		if (errno == EOPNOTSUPP)
+			return T_EXIT_SKIP;
+		fprintf(stderr, "link L1 failed: %s\n", strerror(errno));
+		return T_EXIT_FAIL;
+	}
+
+	/* a second ring cannot be installed while map2's ring_fd is busy */
+	errno = 0;
+	m2_busy = create_struct_ops_link(map2);
+	if (m2_busy >= 0)
+		close(m2_busy);
+
+	/* destroy ring A; its ctx is freed asynchronously */
+	io_uring_queue_exit(&ringa);
+	close(nfd);
+	usleep(50000);
+
+	/* ring B takes the same fd number */
+	ret = ring_at_fd(&ringb, nfd);
+	if (ret < 0) {
+		fprintf(stderr, "ring B setup: %s\n", strerror(-ret));
+		return T_EXIT_SKIP;
+	}
+
+	/* retry until ring A's io_unregister_bpf_ops() cleared ops->priv */
+	l2 = retry_link(map1, 5000);
+	if (l2 < 0) {
+		fprintf(stderr, "link L2 on ring B failed: %s\n", strerror(errno));
+		return T_EXIT_FAIL;
+	}
+
+	errno = 0;
+	m2_busy = create_struct_ops_link(map2);
+	busy_ok = (m2_busy < 0 && errno == EBUSY);
+	if (m2_busy >= 0)
+		close(m2_busy);
+
+	/* the bug: L1 does not own ring B, but buggy .unreg ignores @link */
+	close(l1);
+
+	m2_after = retry_link(map2, 3000);
+
+	ret = T_EXIT_PASS;
+	if (!busy_ok) {
+		/* could not establish the precondition -> inconclusive */
+		fprintf(stderr, "precondition failed (ring B not busy as expected)\n");
+		ret = T_EXIT_SKIP;
+	} else if (m2_after >= 0) {
+		fprintf(stderr,
+			"FAIL: closing stale link L1 ejected ring B's registration "
+			"(link_create succeeded after close)\n");
+		ret = T_EXIT_FAIL;
+	}
+
+	if (m2_after >= 0)
+		close(m2_after);
+	close(l2);
+	io_uring_queue_exit(&ringb);
+	close(nfd);
+	close(map1);
+	close(map2);
+	close(prog1);
+	close(prog2);
+	close(btf_fd);
+	return ret;
+}
-- 
2.53.0

