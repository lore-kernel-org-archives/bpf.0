Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201126;
	b=aN67pns/5zQzwP3R7HOSZyJ8OmpF0BfDNU3K8dEy+RSBGMaR3Xdg9AMqSm0qkm16HvVE
	 g1s4dPeDnpBsWtw757Sbto9U0T6cK/i7OAoSaEXDw4v91gBqR9PciIYYhf5s5MknknYxa
	 gWLhlLySzN1KwbAwFp/Xsz3rJd6PXn7ryuSj6W6GY+wMac4NfpX2TBjLiJCwth6i58U2F
	 FOK6jXgZZCymJH4E/Thl2ab1ka8THJuxpWekuOezL7e1f22EsH/ckV4lWsT9aMFHXrsqO
	 sUFizbFOl2ass0QsYC5pEwdi+Wf1G5YrHS9uU/f/CaEqrktBharpTtTX8YQuib77Ixw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=09iDsJKJ5jB4Htxc/0ElPCjX8DAqwc4CCOD//uVLPoY=;
	b=FugGrUe3ja+bq6cYEvoInf3R+QMwuxqt1HidpaXsU4Xav1KL10Zhe4tzh04wuymL8+zB
	 izHmKMlDFYe6JtMwB0oDbCk2tSHhW8OEv52PxeBAOqYpf7cgpcYS/s5dTEDyqXvo2OQZ+
	 c7wq9aqhGVg5DTUt5ZauKOqrcn5LSBCqDjT0YIyUSgGbnAKCQ2H8K7Wm+AdSE9714nDbk
	 eTUPxs+n/w/saEIG+FkAFexIINMfhXhyVKznyEgO1SeSKqKjz8cs9b2oJPEA5J1p4RA9S
	 cBCbnfSZFyZq6gcOeNWYl6SxFeB1DQlzv2VQq2YGeKR+xNBqQhe9RbFbkfRnop9d9YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5xD1GJ0;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4158606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4158606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5xD1GJ0
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso1294309b3a.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201125; x=1797805925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=09iDsJKJ5jB4Htxc/0ElPCjX8DAqwc4CCOD//uVLPoY=;
        b=g5xD1GJ0iMBDvweMwJDFlXJ4sOjgST0AD0Qxi8Z0ypr7mU8tweSojGtUVT8EUQ93dy
         r0P5l6JTpijF8rtf08VbAZTHv+pHJlH0In0IaCorYNTXk9ggyVaw2922XXh5Ot31dssz
         azMwFAvYOyi/EfOf5+rbgRKsXXOWquY7YJXqJEkOd9aQrPWiw2YglW1cTABG1P1h32TV
         tr/U+9dWtTseEHUClQUjvyxEDuFqa3EBQpULxU51M3Bb+QBskHPDGZKntP3/USUA4+9S
         RdqwuyZ3jYanDO3XjwzHGh+Ze4AMHwON9H9q6igeE3X4whI8gbf43m811QLHtu4dm/te
         UcRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201125; x=1797805925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=09iDsJKJ5jB4Htxc/0ElPCjX8DAqwc4CCOD//uVLPoY=;
        b=Zxtlzf7p08hp8w6OjJAPryKrZqtZszE8EVFl7T/9C6nzy3vqlJsFlLGiZp3EP3B172
         eFrUwrxUU7ODV1NvCgVeLjeyPlpXMJ2XBq1ZceuA55tMuk5VgYKjtRMwJAJpk2SFGc8t
         dtjj/blWMSw9V+3LVcPFS3pNDbgfoaVMla3wlHuUjoLgF2U8CJyqKkz7u7/XBwngwUph
         5U4rq+BX+Qs5Z/EjGDTIMkIz7vz3uq5nW9yFObvZB27zANH17Jesw9ER3aG5BN1VVAnq
         4Z4Hbr2peSXDylV0qDeEa5g+ZD3wJ6yxGb3sTZaYipHx3tL4YdAfwwNhkEcFMVzPWhIl
         ksUw==
X-Gm-Message-State: AB4q+uF8cQvlICx9KOi/M7/5k5lr5//qkJnkq8TJy4Ncmug1nSzArlfM
	10hrff30oIobHBHlotX0ITXYq+OkxoO3WMQvNurt7cZfl8kDsvU8lGo3kEo1eQ==
X-Gm-Gg: AZFdTZdl4/1C7CyDQGiv5axDl8ioIeszzVFhSS3N7Xjgo6g2zhc44Gxs9DPXt0zqlAl
	/MmcvgjyRnQVzWhrFhsGEy2LlHnahAnQbyZNK9UhWQ/vA7LNz/YsQdQZHAAMRCjB6hT+c0rLXyA
	dUPiedYH8LxWDsPeaP7wffNRMt9qqF6panzrIMWgsFTNJ470i4f2rtQ4OTAoa4C96F09tR6Ceqr
	FNldqDasxxPqRgX/fcyJRsy93SbPm2wU1YmRQvmTQwWdTQqBEJCs8bOkkjTT8eFRj3e4KCKzxYc
	RE0FrnqGfue/4AmbC/2/2lkGLvnj3mEml571oW7OWWebl5W7e1Y0VD2joDu17u9+5GvXncqQWFQ
	N6nDuuA2oF93LGIP/wM8bzRGEnH6C4Ejnd20M/Z8xxRWOfilNOTohb8ARBsSNqVr+/ZDPj77cEL
	1WKqFSkpK2232WBhnKykQg5L6D7OZStDPP2+W1/07ZwSWHHnT4VmRddPWPlFPXMunivoeFijMX0
	VhqXeC9yPLyxFNhi9MKOmaPz+Q0kER9fvkO8r8fTzTBLL7ZntcBOwxtSI/Vl6d7vHTR2y1nh+PL
	lB2dxkrPNx1nLvLCG/njTp1YIOjFWPXbBiNA3emA5PVOrCgQE/FKKW4S/AGVMzQu5NWJ+4MFxRd
	+XZvXtGcUdNMKEqZq41NeOb3g3hzWPeMOE7Zda5N2paFYZiDLez5broql7WdbEJIMmgUZKxcFWQ
	==
X-Received: by 2002:a05:6a00:3694:b0:8e9:3cca:a3fa with SMTP id d2e1a72fcca58-8e98440dd22mr3453288b3a.45.1797201125178;
        Sun, 13 Dec 2026 14:32:05 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm1911199b3a.8.2026.12.13.14.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:32:04 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 05/22] resolve_btfids: Keep the tags of entry points
Date: Sun, 13 Dec 2026 22:31:09 +0000
Message-ID: <20261213223126.3689016-6-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

Entry points are the most useful fmod_ret targets. They are the syscalls
and the handlers of ioctls, socket options and netlink. The previous patch
can untag an entry point because of a distant caller:

  do_coredump()         <- ignores the result
    kernel_sendmsg()
      ...
        udp_sendmsg()   <- untagged, through INDIRECT_CALL()

A table is a variable, such as udp_prot, that is initialized with function
pointers. Entry points are in tables. For a function f() in a table:

  a()       <- if a() ignores the result, keep the tag of f()
    b()     <- if b() ignores the result, untag f()
      f()

The scan cannot tell an entry point from other callbacks. So this patch
and the next patches treat each function in a table as an entry point.

This restores 25 tags on x86-64 with clang.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret_calls.c |  9 +++++-
 tools/bpf/resolve_btfids/fmodret_scan.c  | 19 ++++++++++++
 tools/bpf/resolve_btfids/fmodret_scan.h  |  4 +++
 tools/bpf/resolve_btfids/image.c         | 37 +++++++++++++++++++++---
 tools/bpf/resolve_btfids/image.h         |  8 +++--
 5 files changed, 70 insertions(+), 7 deletions(-)

diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve_btfids/fmodret_calls.c
index 6ac855c36ace..c782220bb274 100644
--- a/tools/bpf/resolve_btfids/fmodret_calls.c
+++ b/tools/bpf/resolve_btfids/fmodret_calls.c
@@ -6,7 +6,8 @@
  *	unregister(obj);	The result is ignored: prune all errors.
  *	kfree(obj);
  *
- * What holds for a function holds for each callee whose error it returns.
+ * What holds for a function holds for each callee whose error it returns, unless the
+ * callee is in a table.
  *
  * This is a heuristic. It prunes a call which is a best effort as well. It does not
  * see a caller in another image, or one which tests the result and then goes on.
@@ -82,6 +83,12 @@ static void prune_callee(const struct prune_ctx *ctx, const struct call_site *ca
 {
 	u32 i;
 
+	/*
+	 * The entry points are in tables: syscalls, and the handlers of ioctls, socket
+	 * options and netlink. Do not give one up for a distant user in the kernel.
+	 */
+	if (f->fptr_mask && call != ctx->call)
+		return;
 	if (f->pruned)
 		return;
 	f->pruned = true;
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.c b/tools/bpf/resolve_btfids/fmodret_scan.c
index 73225c46c902..484f63b0db50 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.c
+++ b/tools/bpf/resolve_btfids/fmodret_scan.c
@@ -273,6 +273,24 @@ static void *scan_thread(void *arg)
 	return NULL;
 }
 
+/* A table is a variable which is initialized with pointers to functions */
+static void scan_func_ptrs(struct scan *s)
+{
+	uint64_t addr, size, off, ptr;
+	struct func *f;
+	size_t i;
+
+	for (i = 1; i < s->img->nr_symbols; i++) {
+		size = image_data_symbol(s->img, i, &addr);
+		for (off = 0; off + sizeof(ptr) <= size; off += sizeof(ptr)) {
+			ptr = image_read_ptr(s->img, addr + off);
+			f = ptr ? scan_func_at(s, ptr) : NULL;
+			if (f)
+				f->fptr_mask |= FPTR_BIT(off);
+		}
+	}
+}
+
 int scan_run(struct scan *s)
 {
 	pthread_t threads[MAX_THREADS];
@@ -282,6 +300,7 @@ int scan_run(struct scan *s)
 	cpu_set_t cpus;
 	struct func *f;
 
+	scan_func_ptrs(s);
 	/* The build waits for vmlinux, while make does the modules in parallel */
 	if (!s->img->relocatable && !sched_getaffinity(0, sizeof(cpus), &cpus))
 		nr_threads = CPU_COUNT(&cpus);
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.h b/tools/bpf/resolve_btfids/fmodret_scan.h
index f1a10a26fff6..a150a7edf3ff 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.h
+++ b/tools/bpf/resolve_btfids/fmodret_scan.h
@@ -9,6 +9,9 @@
 #include "image.h"
 #include "text_flow.h"
 
+/* The bit for the pointer at offset OFF of a struct */
+#define FPTR_BIT(off)	BIT_ULL((off) / 8 % 64)
+
 /* The function at an address, whatever its names are. Its instructions are not kept */
 struct func {
 	uint64_t addr;
@@ -16,6 +19,7 @@ struct func {
 	/* See scan_set_proto(). PROTO can be NULL, and is valid until BTF changes */
 	const struct btf_type *proto;
 	u32 pointers;	/* the registers */
+	u64 fptr_mask;	/* FPTR_BIT() of each table entry for it, see scan_func_ptrs() */
 	/* See scan_func() */
 	int64_t *values;
 	u32 nr_values;
diff --git a/tools/bpf/resolve_btfids/image.c b/tools/bpf/resolve_btfids/image.c
index a0752714be5f..8e0b7e7211bf 100644
--- a/tools/bpf/resolve_btfids/image.c
+++ b/tools/bpf/resolve_btfids/image.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /* The code of an ELF file, by address. See image.h */
 
+#include <endian.h>
 #include <errno.h>
 #include <stdlib.h>
 #include <string.h>
@@ -86,6 +87,30 @@ const struct image_reloc *image_reloc(const struct image *img, uint64_t addr, si
 	return lo < img->nr_relocs && img->relocs[lo].addr - addr < len ? &img->relocs[lo] : NULL;
 }
 
+uint64_t image_data_symbol(const struct image *img, size_t idx, uint64_t *addr)
+{
+	GElf_Sym sym;
+
+	if (!gelf_getsym(img->symbols, idx, &sym) || GELF_ST_TYPE(sym.st_info) != STT_OBJECT ||
+	    sym.st_shndx >= img->nr_sections || !img->sections[sym.st_shndx].size)
+		return 0;
+	*addr = symbol_address(img, idx, &sym);
+	return sym.st_size;
+}
+
+uint64_t image_read_ptr(const struct image *img, uint64_t addr)
+{
+	const struct image_reloc *reloc = image_reloc(img, addr, 1);
+	const unsigned char *bytes;
+	uint64_t ptr = 0;
+	size_t avail;
+
+	bytes = img->relocatable ? NULL : image_bytes(img, addr, &avail);
+	if (bytes && avail >= sizeof(ptr))
+		memcpy(&ptr, bytes, sizeof(ptr));
+	return reloc ? reloc->target : le64toh(ptr);
+}
+
 static int cmp_reloc(const void *va, const void *vb)
 {
 	const struct image_reloc *a = va, *b = vb;
@@ -114,7 +139,7 @@ static int read_relocs(struct image *img, Elf_Scn *scn, const GElf_Shdr *shdr)
 		    !gelf_getsym(img->symbols, GELF_R_SYM(rela.r_info), &sym))
 			return -EINVAL;
 		s = symbol_address(img, GELF_R_SYM(rela.r_info), &sym);
-		if (!s)
+		if (!s && img->relocatable)
 			continue;
 		relocs[img->nr_relocs].addr = image_address(img, shdr->sh_info, rela.r_offset);
 		relocs[img->nr_relocs++].target = s + rela.r_addend;
@@ -186,7 +211,7 @@ int image_open(struct image *img, Elf *elf)
 			img->nr_symbols = shdr.sh_size / shdr.sh_entsize;
 			img->strndx = shdr.sh_link;
 		}
-		if (!(shdr.sh_flags & SHF_EXECINSTR) || shdr.sh_type != SHT_PROGBITS)
+		if (!(shdr.sh_flags & SHF_ALLOC) || shdr.sh_type != SHT_PROGBITS)
 			continue;
 		data = elf_getdata(scn, NULL);
 		if (!data || data->d_size != shdr.sh_size)
@@ -201,11 +226,15 @@ int image_open(struct image *img, Elf *elf)
 	if (err)
 		return err;
 
-	for (i = 1; img->relocatable && i < img->nr_sections; i++) {
+	for (i = 1; i < img->nr_sections; i++) {
 		scn = elf_getscn(elf, i);
 		if (!gelf_getshdr(scn, &shdr))
 			return -EINVAL;
-		if (shdr.sh_type != SHT_RELA || !img->sections[shdr.sh_info].size)
+		if (shdr.sh_type != SHT_RELA || !shdr.sh_size)
+			continue;
+		/* The vmlinux of arm64 may have its pointers only in .rela.dyn */
+		if (!(shdr.sh_flags & SHF_ALLOC) &&
+		    !(img->relocatable && img->sections[shdr.sh_info].size))
 			continue;
 		err = read_relocs(img, scn, &shdr);
 		if (err)
diff --git a/tools/bpf/resolve_btfids/image.h b/tools/bpf/resolve_btfids/image.h
index 5ae25f6a362b..f9eea5f165bd 100644
--- a/tools/bpf/resolve_btfids/image.h
+++ b/tools/bpf/resolve_btfids/image.h
@@ -10,7 +10,7 @@
 /*
  * The code of an ELF file, by address.
  *
- * In a linked image (vmlinux) an address is the virtual address and all fields
+ * In a linked image (vmlinux) an address is the virtual address and code fields
  * hold their final values. A relocatable file (a module) has neither: there the
  * address of a byte is the index of its section in the upper 32 bits and its
  * offset in the lower ones, and what a field refers to is taken from its
@@ -18,7 +18,7 @@
  */
 struct image_section {
 	const char *name;
-	/* Of a section with code */
+	/* Of a section with code or data */
 	uint64_t addr, size;
 	const unsigned char *data;
 };
@@ -58,5 +58,9 @@ const struct image_func *image_func(const struct image *img, const char *name);
 const unsigned char *image_bytes(const struct image *img, uint64_t addr, size_t *avail);
 /* Return the relocation of a field in the LEN bytes at ADDR, or NULL */
 const struct image_reloc *image_reloc(const struct image *img, uint64_t addr, size_t len);
+/* If symbol IDX is an initialized variable, set ADDR and return its size. Else return 0 */
+uint64_t image_data_symbol(const struct image *img, size_t idx, uint64_t *addr);
+/* Return what the pointer at ADDR points to, or 0 */
+uint64_t image_read_ptr(const struct image *img, uint64_t addr);
 
 #endif
-- 
2.55.0

