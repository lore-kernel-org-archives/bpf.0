Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677192;
	b=BXAufANuFHPJEKyqbxdMI6Uesz2pXt6acxaIQTyuMKFMXTgVG8l4PTlizGoB1Rhgf4ZH
	 cGIlBImPy6rdbHfXQLeewJu4ER7XNTwJUXMEUeonOpXJXYFys5UDj04x7/J5lN32R+pP1
	 mbZ9i9aHktBAkG6u2bqfuijJ2oqNcGAt0InemGpTCfHeCzG/VAhDnirdZ6BEPkQHuexkm
	 C2tWAak5EtxjNrBizCsr35TGNGYlR5vlLRPiX3MoF4JfOCgRuXvqhL5GExEDyPW6wAU1g
	 U4lKqE6VLvKwjNAmop4xnvWLl7JeL5dhZPOg1l2+n5SAL4qnF3G1E2htk1SCz6aRiqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IceUhU2jf5mCLsmieHDIGjonasczz2oIBM6AdqyjwSY=;
	b=5S13x48C5ISdq1lIFBexitSttsv8sbrwiRDmyVNS2HTWdhME2WRSoDnT06OBPd0ZOxty
	 nuU1qh3oekTfuvjrh5fUbZZWKhNIFKU9VYfTDzHC5LYWGZ0qURFYuXlkMIMsLkROeXR13
	 l23gLnYgg7qicKrgXd37L4FnVIGcVB7vakXA1ZnZrLxnCpi/Qc5JgJInzvfBT0KrChikR
	 XQ8UQ9azLhPhXM54cEVBy+fXcETH9+HLZL3plya8i3azpttbdAkPrTnmajOrR/vAZ420X
	 Hqdv3rDOjpVVNi7nPFtdXnwq/qS0s1IQgOB5nigV5c8xwLDCAyasol3yUwTCwuQ5KaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmB5hdzA;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1EC606A33B
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1EC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmB5hdzA
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1649461a12.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 12:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677191; x=1797281991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IceUhU2jf5mCLsmieHDIGjonasczz2oIBM6AdqyjwSY=;
        b=qmB5hdzAXKmQXbUSxFmkC8LLAJjiw0zOSoL87dwW57A9fslzXlZHZx6ikioAKSubFf
         0H/woJRr39Z+wiDyfEnsQn3B5b+UBo4qcgCh45r042Qx1FGZQ+nodcmaEYE2ksb+fxnA
         J/VmEqiLpkHACdEQ5xewKn5OFuJI2jZ6Bf77+FnzuqqaN68cK+wpPcLToO1D9oNVCMF6
         W/eObFpfACQytG4W8ysClqHYlCy3En/J4bPWMrefyU8L5xJu0W6ubNKndi4JwbfTUWBZ
         hhgbEY3UW6/YRB7Tm5qmBHXzCCycC2n0vaGAG8Dpgu98cNXUMjDE0dSxkuCULq9j2NkG
         Eo0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677191; x=1797281991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IceUhU2jf5mCLsmieHDIGjonasczz2oIBM6AdqyjwSY=;
        b=GWwg4/zrjAoO5uG5JJja25cQalMC2A99WUtRuRe/RZfWnvHGWWr42YE5t6+kn947oj
         qKmNxQ7zBYiUjvESn2owYmDnOdRw9a5svTotw+zsX6Za1Tw7/OgxI3Os4+3UWWauEXkG
         nobGWtOrLsWjPVO8vAlUqr/40Z3Yu36a32b63w8MArCo3hQfHivOB7GdmGVXi8MYXqDp
         DjX2+TqYOOi9vaJpUVDPs5xGsjK7X7v6hV/ufcMT/z8vvS6ZsnK9lJO57OFaetPjxTkp
         A7/2oC7R6sp18mEnw6K2rEqCbsBvU1/cxjPcn6f3DphV/VFV0gjUrEo6SMTLeQnb9jSk
         Hebg==
X-Gm-Message-State: APuU4Z/KCMWpuKbtYX3ZJ1DEX6wNQ5ISOMKcqOf4nxVIt0SXBvKQQq2I
	gmgryK9e+p4Kk5qL9yDinlENT7oBug/NODWI/Vc7zEpVi+W0xfN7TLoAXG+4EQ==
X-Gm-Gg: AZFdTZco5Ht/ERHMdnKC9eFcoojirvdN91MZJfgEDqGsg67QOw9pK3SvDP8Go24+SVp
	pEdx7m8825c708qZ19XHPAIQqoLvSfaPLjo/ivrumbVOSNnLkjyrfJiYRQblMV8TC65BXHGXcjo
	CKbIOYa5Nc33l0BydPfZXl1cjtTKZK9rdY46Q9H2v0EwrJgibfzgaXQ+3prTuQ+wcEdfmkmT8OC
	plpEeTZhOOdqg/fcFLI/djRhsZ6sNAtNLslcVas+N4EOYA4bFUCyGmaOW+X/fUHCLtWUPxqZP4N
	EOpdvVk+rJK+k+po5efKpstyV3YZO+3kwhOMvG0PeNc4UGgb3N4aZ+PtvPTNSr2ZOnE7JJOWVmy
	5JPWOF07pV8pGZZXJoAMFxuKj69yu4EZRUrxkGl5F4ELilU5651ZUJrjlbqIclUw7bt4EECioOr
	ol6oDAlX8CdGKhY4oNj4FsJ5/J0MaEvXMNbCMpq1eHs3scVzS8W0V9SE+IL7CGGsKCTJPnh9I6O
	TVp1P3M0Yp2+lil3ax3S09fBqo5yxDF2Jcpa0sx1UDdKn1PwL2f2bAXP/sJP4xXTsGZwYCpSqWk
	18v6Kd5HH3o8PM2vGajY3rkgp9Wq4wNx/FF5NT6/zqQYN9aXQBCHWxmiRC+qPsuzjwLLompo8hk
	lw9kbWCIb/w9Ru77qhrkIBNE3gS+DbyPK022llFBnpxX6NRx80phYK6HGgdqT4N3JI0+yMXP/6D
	4=
X-Received: by 2002:a05:6a21:3e0a:b0:3fa:db87:fc3f with SMTP id adf61e73a8af0-41562d18516mr9138351637.84.1796677190992;
        Mon, 07 Dec 2026 12:59:50 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237b964dsm5779391a12.19.2026.12.07.12.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:59:50 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	torvalds@linux-foundation.org,
	gregkh@linuxfoundation.org,
	kuba@kernel.org,
	bhelgaas@google.com,
	robin.murphy@arm.com,
	saeedm@nvidia.com,
	leonro@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com
Subject: [PATCH bpf-next 06/12] net: bpf_nic: Add the loader and what drivers share
Date: Mon,  7 Dec 2026 20:58:52 +0000
Message-ID: <20261207205900.4033348-7-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

Every driver needs the types, the kfuncs, memory for its rings, and
buffers for its frames. Put them into driver.h.

Each rx buffer has a spare. A frame larger than 1024 bytes is lent to the
stack if the spare is free. The spare then takes the place of the buffer:

  rx ring      spare         bpf_nic_rx()
  -------      -----         ------------
  buffer A     B is free     lends the frame in A, then the driver posts B
  buffer B     A is busy     copies the frame, the driver posts B again
  buffer B     A is free     lends the frame in B, then the driver posts A

So a slow reader never stops a queue.

load.c and the light skeleton of a driver make one binary. It needs only
libc:

  bpf_nic_igb 0000:01:00.0        # take the card, or update its driver
  bpf_nic_igb 0000:01:00.0 off    # give it back to the driver in C

The loader takes the card only if the driver lists it and passes the
verifier. If the attach then fails, the driver in C gets the card back.

A driver works with any page size. The loader sets max_entries of the
arena, which is in pages.

The build of the kernel does not need clang. Build the drivers with
"make -C drivers/net/bpf_nic/progs".

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 drivers/net/bpf_nic/progs/Makefile |  42 +++++
 drivers/net/bpf_nic/progs/driver.h | 238 +++++++++++++++++++++++++++++
 drivers/net/bpf_nic/progs/load.c   | 181 ++++++++++++++++++++++
 3 files changed, 461 insertions(+)
 create mode 100644 drivers/net/bpf_nic/progs/Makefile
 create mode 100644 drivers/net/bpf_nic/progs/driver.h
 create mode 100644 drivers/net/bpf_nic/progs/load.c

diff --git a/drivers/net/bpf_nic/progs/Makefile b/drivers/net/bpf_nic/progs/Makefile
new file mode 100644
index 000000000000..56a021fb88f7
--- /dev/null
+++ b/drivers/net/bpf_nic/progs/Makefile
@@ -0,0 +1,42 @@
+# SPDX-License-Identifier: GPL-2.0
+# Build each NIC driver in BPF into a binary that loads it:
+#
+#   igb.bpf.c --> igb.bpf.o --> igb.bpf.o.skel --+--> bpf_nic_igb
+#                                       load.c --+
+#
+# make -C drivers/net/bpf_nic/progs [OUTPUT=dir] [CLANG=clang] [CROSS_COMPILE=]
+srctree := $(abspath ../../../..)
+out := $(abspath $(or $(OUTPUT),.))
+tools := $(out)/bpftool/bootstrap
+
+CC := $(CROSS_COMPILE)gcc
+CLANG ?= clang
+
+INCLUDES := -I$(tools)/libbpf/include -I$(srctree)/tools/include/uapi
+BPF_CFLAGS := --target=bpfel -mcpu=v4 -O2 -g -Wall -Werror -Wno-gnu \
+	-fno-builtin -fno-jump-tables -fno-strict-aliasing $(INCLUDES) \
+	-iquote $(srctree)/drivers/net -iquote $(srctree)/include \
+	-idirafter /usr/include/$(shell uname -m)-linux-gnu
+
+all: $(patsubst %.bpf.c,$(out)/bpf_nic_%,$(wildcard *.bpf.c))
+
+$(out)/%.bpf.o: %.bpf.c $(wildcard *.[ch]) ../ops.h | $(tools)/bpftool
+	$(CLANG) $(BPF_CFLAGS) -c $< -o $@
+
+$(out)/bpf_nic_%: $(out)/%.bpf.o load.c
+	$(tools)/bpftool gen skeleton -L $< name drv > $<.skel
+	$(CC) $(CFLAGS) -O2 -Wall -I$(srctree)/tools/include $(INCLUDES) \
+		-DSKEL='"$<.skel"' load.c $(LDFLAGS) -o $@
+
+# bpftool runs on the host. Keep the flags of the target away from it.
+MAKEOVERRIDES :=
+$(tools)/bpftool:
+	mkdir -p $(@D)
+	CFLAGS= LDFLAGS= $(MAKE) -C $(srctree)/tools/bpf/bpftool \
+		OUTPUT=$(out)/bpftool/ SKIP_CRYPTO=1 bootstrap
+
+clean:
+	rm -rf $(out)/*.bpf.o* $(out)/bpf_nic_* $(out)/bpftool
+
+.PHONY: all clean
+.SECONDARY:
diff --git a/drivers/net/bpf_nic/progs/driver.h b/drivers/net/bpf_nic/progs/driver.h
new file mode 100644
index 000000000000..bebb7b7770ce
--- /dev/null
+++ b/drivers/net/bpf_nic/progs/driver.h
@@ -0,0 +1,238 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Common code of the NIC drivers in BPF: types, kfuncs, the heap in the arena,
+ * and the tx and rx buffers. Each driver includes this file.
+ */
+#ifndef _BPF_NIC_DRIVER_H
+#define _BPF_NIC_DRIVER_H
+
+#include <stdbool.h>
+#include <linux/bpf.h>
+#include <linux/errno.h>
+#include <linux/if_ether.h>
+#include <bpf/bpf_core_read.h>
+#include <bpf/bpf_endian.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+
+/*
+ * Do not include vmlinux.h. If the C driver of a card is built in, vmlinux.h
+ * has its types too. They clash with the register headers of that C driver,
+ * which the BPF driver includes.
+ */
+typedef __u8 u8;
+typedef __u16 u16;
+typedef __u32 u32;
+typedef __u64 u64;
+typedef __s32 s32;
+
+#define __arena		__attribute__((address_space(1), btf_type_tag("arena")))
+#define __cacheline	__attribute__((aligned(64)))
+
+#define BIT(n)			(1UL << (n))
+#define DIV_ROUND_UP(x, d)	(((x) + (d) - 1) / (d))
+#define ALIGN(x, a)		(DIV_ROUND_UP(x, a) * (a))
+#define READ_ONCE(x)		(*(volatile typeof(x) *)&(x))
+#define WRITE_ONCE(x, val)	(*(volatile typeof(x) *)&(x) = (val))
+#define smp_load_acquire(p)	__atomic_load_n(p, __ATOMIC_ACQUIRE)
+#define smp_store_release(p, v)	__atomic_store_n(p, v, __ATOMIC_RELEASE)
+
+static inline u32 min(u32 a, u32 b)
+{
+	return a < b ? a : b;
+}
+
+#pragma clang attribute push(__attribute__((preserve_access_index)), \
+			     apply_to = record)
+#include "../ops.h"
+#pragma clang attribute pop
+
+/* Opaque. libbpf does not match a forward declaration with a struct. */
+struct bpf_nic {};
+
+/* For the ops that can sleep */
+u32 bpf_nic_read32(struct bpf_nic *nic, u32 offset) __ksym;
+int bpf_nic_sleep(struct bpf_nic *nic, u32 usecs) __ksym;
+int bpf_nic_dma_map(struct bpf_nic *nic, void __arena *mem, u32 size) __ksym;
+int bpf_nic_set_info(struct bpf_nic *nic, u64 addr, u32 queues,
+		     u32 max_mtu) __ksym;
+void bpf_nic_set_link(struct bpf_nic *nic, bool up, u32 speed) __ksym;
+
+/* For all ops */
+void bpf_nic_write32(struct bpf_nic *nic, u32 offset, u32 val) __ksym;
+void bpf_nic_write64(struct bpf_nic *nic, u32 offset, u64 val) __ksym;
+void bpf_nic_dma_rmb(void) __ksym;
+void bpf_nic_dma_wmb(void) __ksym;
+void bpf_nic_rx_missed(struct bpf_nic *nic, u32 frames) __ksym;
+
+/* For xmit() and poll() */
+int bpf_nic_tx_copy(struct bpf_nic_tx *tx, void __arena *buf) __ksym;
+void bpf_nic_tx_done(struct bpf_nic_poll *poll, u32 frames) __ksym;
+void bpf_nic_rx(struct bpf_nic_poll *poll, void __arena *data, u32 len,
+		u32 hash, u32 flags) __ksym;
+bool bpf_nic_rx_busy(struct bpf_nic_poll *poll, void __arena *buf,
+		     u32 size) __ksym;
+
+void __arena *bpf_arena_alloc_pages(void *map, void __arena *addr, u32 pages,
+				    int node, u64 flags) __ksym;
+void bpf_arena_free_pages(void *map, void __arena *addr, u32 pages) __ksym;
+
+enum page_size_enum___l { __PAGE_SIZE___l };
+#define PAGE_SIZE bpf_core_enum_value(enum page_size_enum___l, __PAGE_SIZE___l)
+
+#define HEAP_START	BIT(24)		/* no pages below, so NULL faults */
+#ifndef HEAP_END
+#define HEAP_END	BIT(28)		/* the most that a leak can take */
+#endif
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE | BPF_F_NO_USER_CONV);
+	__uint(max_entries, HEAP_END / 65536);	/* for pages of 64K */
+	__ulong(map_extra, BIT(32));
+} arena SEC(".maps");
+
+/* The loader knows the size of a page, and sets max_entries from this */
+const u64 arena_size = HEAP_END;
+
+static struct {
+	u64 next;
+	u64 dma_base;
+	int node;
+} heap;
+
+/* For probe(). Frees all pages that the driver had before the reset. */
+static inline void heap_init(const struct bpf_nic_hw *hw)
+{
+	bpf_arena_free_pages(&arena, (void __arena *)HEAP_START,
+			     (HEAP_END - HEAP_START) / PAGE_SIZE);
+	heap.next = HEAP_START;
+	heap.dma_base = hw->dma_base;
+	heap.node = hw->node;
+}
+
+/* Returns zeroed pages. A hole follows them, so an overrun faults. */
+static inline void __arena *heap_alloc(u32 size)
+{
+	void __arena *addr = (void __arena *)heap.next;
+	u32 pages = DIV_ROUND_UP(size, PAGE_SIZE);
+
+	heap.next += (pages + 1) * PAGE_SIZE;
+	return bpf_arena_alloc_pages(&arena, addr, pages, heap.node, 0);
+}
+
+/* Like heap_alloc(), and maps the pages for DMA until the next reset */
+static inline void __arena *dma_alloc(struct bpf_nic *nic, u32 size)
+{
+	void __arena *mem = heap_alloc(size);
+
+	if (!mem || bpf_nic_dma_map(nic, mem, ALIGN(size, PAGE_SIZE)))
+		return NULL;
+	return mem;
+}
+
+/* The low 32 bits of an arena pointer are the offset in the arena */
+static inline u64 dma_addr(const void __arena *mem)
+{
+	return heap.dma_base + (u32)(unsigned long)mem;
+}
+
+/*
+ * xmit() copies frames into a ring of bytes. A frame that does not fit before
+ * the end goes to the start, and leaves a gap:
+ *
+ *	| frame | pad | free ... | frame | pad | frame | pad | gap |
+ *	              ^ next                                       ^ TX_BUF_SIZE
+ *
+ * The ring cannot overflow. It has room for the gap, and for all frames that
+ * the kernel lets be in flight, each padded to 64 bytes.
+ */
+#define TX_BUF_SIZE	(BPF_NIC_TX_BYTES + 64 * BPF_NIC_TX_FRAMES + \
+			 2 * BPF_NIC_TX_MAX_LEN)
+
+struct tx_buf {
+	u8 __arena *mem;	/* dma_alloc(nic, TX_BUF_SIZE) */
+	u32 next;
+};
+
+/* For xmit(). Returns the copy of the frame, or NULL. */
+static inline u8 __arena *tx_buf_copy(struct tx_buf __arena *buf,
+				      struct bpf_nic_tx *tx)
+{
+	u8 __arena *data;
+
+	if (buf->next + tx->len > TX_BUF_SIZE)
+		buf->next = 0;
+	data = buf->mem + buf->next;
+	buf->next += ALIGN(tx->len, 64);
+	return bpf_nic_tx_copy(tx, data) ? NULL : data;
+}
+
+/*
+ * Each rx buffer has a spare. So there is always memory to post, even if
+ * sockets keep their frames for a long time:
+ *
+ *	device --DMA--> mem --+--> spare is free: lend the frame to the stack,
+ *	                      |                   swap mem and spare, post mem
+ *	                      |
+ *	                      +--> spare is busy: copy the frame, post mem again
+ *
+ * A small frame is always copied.
+ */
+#define RX_COPYBREAK	1024	/* frames up to this length are copied */
+
+struct rx_buf {
+	u8 __arena *mem;	/* the device writes frames here */
+	u8 __arena *spare;	/* busy while the stack has frames in it */
+	u32 size;
+	bool asked;		/* bpf_nic_rx_busy() was called for spare */
+	bool lent;		/* spare is free, so large frames are lent */
+};
+
+static inline int rx_bufs_alloc(struct bpf_nic *nic, struct rx_buf __arena *buf,
+				u32 count, u32 size)
+{
+	u8 __arena *mem = dma_alloc(nic, 2 * count * size);
+
+	if (!mem)
+		return -ENOMEM;
+
+	for (u32 i = 0; i < count; i++) {
+		buf[i].mem = mem + i * size;
+		buf[i].spare = mem + (count + i) * size;
+		buf[i].size = size;
+	}
+	return 0;
+}
+
+/* For open() and poll(). Returns the memory that the device gets next. */
+static __always_inline u8 __arena *rx_buf_post(struct rx_buf __arena *buf)
+{
+	u8 __arena *mem = buf->mem;
+
+	if (buf->lent) {
+		buf->mem = buf->spare;
+		buf->spare = mem;
+	}
+	buf->asked = false;
+	buf->lent = false;
+	return buf->mem;
+}
+
+/* For poll(). Passes the frame at @offset to the stack, lent or copied. */
+static __always_inline void rx_buf_pass(struct rx_buf __arena *buf,
+					struct bpf_nic_poll *poll, u32 offset,
+					u32 len, u32 hash, u32 flags)
+{
+	if (len > RX_COPYBREAK && !buf->asked) {
+		buf->asked = true;
+		buf->lent = !bpf_nic_rx_busy(poll, buf->spare, buf->size);
+	}
+	if (len > RX_COPYBREAK && buf->lent)
+		flags |= BPF_NIC_RX_LEND;
+	bpf_nic_rx(poll, buf->mem + offset, len, hash, flags);
+}
+
+char _license[] SEC("license") = "GPL";
+
+#endif /* _BPF_NIC_DRIVER_H */
diff --git a/drivers/net/bpf_nic/progs/load.c b/drivers/net/bpf_nic/progs/load.c
new file mode 100644
index 000000000000..552691900287
--- /dev/null
+++ b/drivers/net/bpf_nic/progs/load.c
@@ -0,0 +1,181 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * The loader of the NIC drivers in BPF. It attaches a driver to a PCI function,
+ * or updates the BPF driver that the function already has.
+ *
+ * This file is built once for each driver. SKEL is the file with the light
+ * skeleton of that driver, struct drv.
+ */
+#include <err.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <libgen.h>
+#include <stdio.h>
+#include <string.h>
+#include <linux/kernel.h>
+
+#include SKEL
+#include "../ops.h"
+
+static char pin[PATH_MAX];
+static const char *dev;
+
+/* Paths are relative to the directory of the function in sysfs */
+static unsigned int sysfs_read(const char *path)
+{
+	int fd = open(path, O_RDONLY);
+	char val[16] = {};
+
+	if (fd < 0 || read(fd, val, sizeof(val) - 1) < 0)
+		err(1, "%s", path);
+	close(fd);
+	return strtoul(val, NULL, 0);
+}
+
+static int sysfs_write(const char *path, const char *val)
+{
+	int fd = open(path, O_WRONLY), ret;
+
+	if (fd < 0)
+		return fd;
+	ret = write(fd, val, strlen(val));
+	close(fd);
+	return ret;
+}
+
+static bool is_supported(const struct drv *skel)
+{
+	for (int i = 0; i < ARRAY_SIZE(skel->rodata->pci_devices); i++)
+		if (sysfs_read("device") == skel->rodata->pci_devices[i])
+			return sysfs_read("vendor") == skel->rodata->pci_vendor;
+	return false;
+}
+
+/*
+ * Unbind the old driver, set the type of the IOMMU group, bind the new driver.
+ * Ignore errors of these steps, since some of them may not be needed. The
+ * caller finds out whether the new driver has the card.
+ */
+static void rebind(const char *unbind, const char *driver, const char *iommu)
+{
+	if (sysfs_write("driver_override", driver) < 0)
+		err(1, "driver_override");
+	sysfs_write(unbind, dev);
+	sysfs_write("iommu_group/type", iommu);
+	sysfs_write("subsystem/drivers_probe", dev);
+}
+
+static void take_card(void)
+{
+	if (!access("virtfn0", F_OK))
+		errx(1, "%s has VFs, and would lose them", dev);
+	rebind("driver/unbind", "bpf_nic", "DMA");
+}
+
+static void give_card_back(void)
+{
+	rebind("subsystem/drivers/bpf_nic/unbind", "\n", "auto");
+	unlink(pin);
+	if (access("driver", F_OK))
+		errx(1, "no other driver has taken %s", dev);
+}
+
+static int pin_cmd(enum bpf_cmd cmd, int fd)
+{
+	union bpf_attr attr = { .pathname = (long)pin, .bpf_fd = fd };
+
+	return skel_sys_bpf(cmd, &attr, offsetofend(union bpf_attr, bpf_fd));
+}
+
+static void load_driver(struct drv *skel)
+{
+	struct bpf_nic_ops ops = {};
+	static char log[1 << 24];
+
+	/* The skeleton fills in the rest of the ops */
+	snprintf(ops.device, sizeof(ops.device), "%s", dev);
+	skel->maps.driver.initial_value = (long)&ops;
+	skel->maps.arena.max_entries = skel->rodata->arena_size / getpagesize();
+	if (!drv__load(skel))
+		return;
+	if (errno == ENOENT)
+		errx(1, "the kernel lacks CONFIG_BPF_NIC or a kfunc");
+
+	/* The load failed. Try again, to get the log of the verifier. */
+	skel->ctx.log_level = 1;
+	skel->ctx.log_buf = (long)log;
+	skel->ctx.log_size = sizeof(log);
+	if (drv__load(skel))
+		err(1, "%sload", log);
+}
+
+static void update_driver(const struct drv *skel)
+{
+	union bpf_attr attr = {
+		.link_update.link_fd = pin_cmd(BPF_OBJ_GET, 0),
+		.link_update.new_map_fd = skel->maps.driver.map_fd,
+	};
+
+	if ((int)attr.link_update.link_fd < 0)
+		err(1, "open %s", pin);
+	if (skel_sys_bpf(BPF_LINK_UPDATE, &attr, sizeof(attr.link_update)))
+		err(1, "update %s (see dmesg)", dev);
+}
+
+/*
+ * The first attach shows which driver has the card:
+ *
+ *	0	bpf_nic without a BPF driver: pin the link
+ *	EBUSY	bpf_nic with a BPF driver: update the link that is pinned
+ *	ENODEV	not bpf_nic: take the card, attach again, pin the link
+ */
+static void attach_driver(struct drv *skel)
+{
+	int link = drv__driver__attach(skel);
+
+	if (link < 0 && errno == EBUSY)
+		return update_driver(skel);
+	if (link < 0 && errno != ENODEV)
+		err(1, "attach to %s, left as it was (see dmesg)", dev);
+	if (link < 0) {
+		take_card();
+		link = drv__driver__attach(skel);
+	}
+	if (link < 0) {
+		warn("attach to %s (see dmesg)", dev);
+	} else {
+		unlink(pin);	/* left by a link whose device was unbound */
+		if (!pin_cmd(BPF_OBJ_PIN, link))
+			return;
+		warn("pin %s (needs bpffs)", pin);
+	}
+	give_card_back();
+	exit(1);
+}
+
+int main(int argc, char **argv)
+{
+	bool off = argc == 3 && !strcmp(argv[2], "off");
+	struct drv *skel = drv__open();
+
+	if (argc != 2 && !off)
+		errx(2, "usage: %s 0000:01:00.0 [off]", argv[0]);
+	if (!skel || chdir("/sys/bus/pci/devices") || chdir(argv[1]))
+		err(1, "%s", argv[1]);
+	dev = basename(getcwd(NULL, 0));
+	if (!is_supported(skel))
+		errx(1, "%s is not a card of this driver", dev);
+
+	/* bpffs takes no dots */
+	snprintf(pin, sizeof(pin), "/sys/fs/bpf/nic-%s", dev);
+	*strchr(pin, '.') = '_';
+
+	if (off) {
+		give_card_back();
+		return 0;
+	}
+
+	load_driver(skel);
+	attach_driver(skel);
+	return 0;
+}
