Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201173;
	b=DxztdfD8wXKWFzqA+aRusjufTna+rjQPAMZ0R6t9jIsSlecEZSDA8VmSrY0EzcUT5A0P
	 uBLAIKfCDvC3tJSqiGq91uF8SCxvdg7gq5qee9GshO015kIuUdG8rsxrKykz2Y9zv3GA+
	 yWL9BcwBYX3XY4jTzbYGZ2y+346a9A5q1DmFo4afpOJdXjHrYv/EaoGf/gRUOrAjqxcR3
	 edoBzGt5W85X8OtYDOZIwWbYZc/Bqx06kniqXwezkOk21miqpK7jnn81J7g+ZULKtF+ih
	 C3Gk/I/AoBEXe9oGkt+Hg530tJRq9fWSE7A5jp8sqTD92vGI8gZs7/HaXxCqhSfpvgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QWWLsnyN4mcAz/kL/D29ZMIy2QqCD2goyRgXtpegXEU=;
	b=kzukYQI4JZfPs7F/Rlj6aCTs6pHJVVliII1uU25g//LCV2QU8Erk+2FMRBIj04XyYUNL
	 e6a7eGzGy798XDXL9qLZhgJhqgfgLD8cynry2AV8hi6htwCankUBsX9BAcpdDO3n/Wzpq
	 m84vF95J8vqVcUU43YSWmPVjGkZt9QDOMSk+fYja8FPSmCYamG5lae8+UOg/ieFjOoCIt
	 0/mD0OrJtjBDXAbf9vfsLrUBfxflWocKOCvt3vbFVw8vPLz4JahZFEA2+gs9FEqoZ5Zwc
	 iWZo164eYOU/TlokxuCekNxlTGKI7NMysjUQDmAW4jUuP+yDUfRxg+RwWXg5xa36QmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YYaBBq39;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82E5606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YYaBBq39
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1142415a91.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201172; x=1797805972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QWWLsnyN4mcAz/kL/D29ZMIy2QqCD2goyRgXtpegXEU=;
        b=YYaBBq39//IqWEqjiQXFm/jVb+SMoMhB4YNEjy3cHPCu3clx1VNKZsoUYZNRYlj59Y
         vugHTEKqgHlWrWQziAWFiTBxsTZE/tl9RaFR98/739Bqkmm68n3nBEvlpX/x9se9IZos
         obRGbBv7UCW3Xu/PlRh4AjR4bREn/pwcocIxQ8eobUfkClSyYAFbRYzarHe9mpPhqvF1
         3K8N9Q52Twpx0DBbXlrqkj2y8CrVw8lnfQH1YLoDNdIJiYjcK2F/B6sHWodgwGKdS7R5
         XPKsIHPMQEeyzBrfDQnJxaqMiKldLvJkIl3FxOLLg+OE2NBV/ETbmWFDi2/7Zd4HISqn
         toFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201172; x=1797805972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QWWLsnyN4mcAz/kL/D29ZMIy2QqCD2goyRgXtpegXEU=;
        b=E40HQtNEHXAvQPLx6LEcjCR+QytXtK/598ux+32sF60YmqOwhPoAGQLGfdibculCOO
         H83fenF3BN9miMkQr/APrSYKfNCFzUvYZmDUJI+n9FOoqS2UsUQE2+GPF/gJq4zB4txf
         3tt+ucGqGOaCJgvV0+HdGQY3xCpvdim9oDGN7+MBINSHEImC/JtLYckBRhEYvKrpwX6B
         HR5jfkn6sG+OSkDzELeJqMXOr+Z/tT2lFLWLoLK8POlav7AEgcWiEjMACwYns1UpkYqG
         1H/z0i4HcRmJuc4f375/kifYeKS6W0J03tXxPp8CqP+H9K8TXVajrR6t0SEq2r59Uz2/
         y+Lw==
X-Gm-Message-State: AB4q+uHc93S+91rpiOfhvakO7SehQ01RF6QrG80OTyPOyZZ2ihhhtTbe
	eHAx4kPT/q5zYYG5NvI4ZLKMx2Awv0G/PRhQ8sMXpTAiVDSMqWcwvWkwbmYhVg==
X-Gm-Gg: AZFdTZdODGQQdCUCyxlFVsCvY8BSpozNh17UF+Yfom7FHoaMJN1no30bfvuXYkUZWGB
	RF7TVdySBYGHtUv1eK0eB90X6NC7jgsQsZhNpl7iMn+eRuOOPTQozHkq9TqVonH9LKOclhsWqV6
	PdRsHt6+Prb5J2DSYM4U8j52UKW9LsUr7JbY1iUyjIAQOuehXrUr8JanPoYNeXF+50skiSyV0SI
	bXC6iCknH7Y9JHWcQXLJiY7mfOiw+ha/oFKCDaWOU+avgyTz1Mn0K+bGgJr8pIqlNuYSPrV7bYD
	VVh8CFtiDXSQct5sXpEIs+McD0Pzn5YGEbcMUWXbeXRZL12mIzNlsE2j8O/tlFKhx6qhbxKnvcp
	vNRwib4c77dGRa47NxSxtriaBJPU8F+nqGiQtN/0sCYcDL/rHGt8GDyaopZYJqRlwVmDqQkGoPS
	SPYOfr/uBsk74yDEoHRChAqOT54sjp/Rq1LByHNGR6IDjVAES2cAf9KnSt1bgLYdB/LA+COglLc
	BgrvjwKjC4HoQtgxp6C0xApHSy5KiDSHgNIsm/QER5PmV3K+MO+/8G3ZyFOxsAdl7tqSy6k0R6d
	w1cMG0emcHhyK6nE2W30PrSqrNP+elqyJlf637DLhGF8DzZCSetnUU36te3tnoldri+Td1jRZNa
	mCIgSsoy2Hh9b/9bwEvyxw3AWqnI8G/k2fqUnYhHl7OcsqyGDiqRlHxqk4Ft5WGWlbYtuRahNvP
	w=
X-Received: by 2002:a17:90b:1dd1:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b8e06c60d1mr3338623a91.34.1797201171775;
        Sun, 13 Dec 2026 14:32:51 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm13406911a91.1.2026.12.13.14.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:32:51 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 13/22] resolve_btfids: Move the excluded names to a deny list file
Date: Sun, 13 Dec 2026 22:31:17 +0000
Message-ID: <20261213223126.3689016-14-alexei.starovoitov@gmail.com>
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

The scan cannot find all unsafe skips:

  skip __iomap_dio_read_simple()
    -> nothing calls inode_dio_end()
    -> inode_dio_wait() hangs

  skip dm_io()
    -> BUG_ON() in dm-raid1, which can be a different module

Move the names from excluded_by_name() to fmodret_deny.list:

 - A listed function gets no tag. If it returns the errno of a callee,
   untag that callee too, unless the callee is an entry point.
 - The list is built into resolve_btfids, so it also applies to modules.
 - A name that matches no function has no effect.

Add 63 functions. In a VM, a skip of each function caused a crash, a hang,
a WARN or other damage. The other rules untag some of these functions, but
not in all tested builds.

The list only removes tags. An ALLOW_ERROR_INJECTION() function, such as
btrfs_check_leaf(), does not need a tag. A program can still attach to it
with CONFIG_FUNCTION_ERROR_INJECTION.

This removes 64 of 17031 tags on x86-64 with clang.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/.gitignore        |   1 +
 tools/bpf/resolve_btfids/Build             |   5 +
 tools/bpf/resolve_btfids/Makefile          |   1 +
 tools/bpf/resolve_btfids/fmodret.c         |  29 ----
 tools/bpf/resolve_btfids/fmodret_calls.c   |  22 ++++
 tools/bpf/resolve_btfids/fmodret_deny.list | 146 +++++++++++++++++++++
 6 files changed, 175 insertions(+), 29 deletions(-)
 create mode 100644 tools/bpf/resolve_btfids/fmodret_deny.list

diff --git a/tools/bpf/resolve_btfids/.gitignore b/tools/bpf/resolve_btfids/.gitignore
index 52d5e9721d92..33f98532a18e 100644
--- a/tools/bpf/resolve_btfids/.gitignore
+++ b/tools/bpf/resolve_btfids/.gitignore
@@ -1,4 +1,5 @@
 /fixdep
+/fmodret_deny.h
 /resolve_btfids
 /libbpf/
 /libsubcmd/
diff --git a/tools/bpf/resolve_btfids/Build b/tools/bpf/resolve_btfids/Build
index 3f45cac5f036..732acec23218 100644
--- a/tools/bpf/resolve_btfids/Build
+++ b/tools/bpf/resolve_btfids/Build
@@ -22,6 +22,11 @@ HOSTCFLAGS_fmodret_scan.o += -O2
 HOSTCFLAGS_text_flow.o += -O2
 HOSTCFLAGS_text_retval.o += -O2
 
+HOSTCFLAGS_fmodret_calls.o += -I$(OUTPUT)
+$(OUTPUT)fmodret_calls.o: $(OUTPUT)fmodret_deny.h
+$(OUTPUT)fmodret_deny.h: fmodret_deny.list
+	$(Q)$(call echo-cmd,gen)sed 's/#.*//; s/[[:alnum:]_]\{1,\}/"&",/' $< > $@
+
 # LLVM's C++ API may have moved on, see Makefile
 $(OUTPUT)text_mc.o: cmd_cxx_o_c += $(or_llvm_mc_help)
 
diff --git a/tools/bpf/resolve_btfids/Makefile b/tools/bpf/resolve_btfids/Makefile
index 3d8e46f62451..7fe8041463c4 100644
--- a/tools/bpf/resolve_btfids/Makefile
+++ b/tools/bpf/resolve_btfids/Makefile
@@ -113,6 +113,7 @@ $(BINARY): $(BPFOBJ) $(SUBCMDOBJ) $(BINARY_IN)
 clean_objects := $(wildcard $(OUTPUT)/*.o                \
                             $(OUTPUT)/.*.o.cmd           \
                             $(OUTPUT)/.*.o.d             \
+                            $(OUTPUT)/fmodret_deny.h     \
                             $(LIBBPF_OUT)                \
                             $(LIBBPF_DESTDIR)            \
                             $(SUBCMD_OUT)                \
diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btfids/fmodret.c
index 1a2130d2cd59..17c74a65e12c 100644
--- a/tools/bpf/resolve_btfids/fmodret.c
+++ b/tools/bpf/resolve_btfids/fmodret.c
@@ -122,33 +122,6 @@ static bool is_seq_op(const struct btf *btf, const struct btf_type *func)
 	return false;
 }
 
-static bool excluded_by_name(const char *name)
-{
-	static const char *const names[] = {
-		"copy_from_kernel_nofault",
-		"copy_to_kernel_nofault",
-		"aarch64_insn_read",
-		"aarch64_insn_write",
-		"aarch64_insn_patch_text_nosync",
-		"tracepoint_probe_unregister",
-		/* The error is right, but a skip breaks the caller */
-		"vfs_mkdir",
-		"lock_two_directories",
-		"btrfs_lookup_csum",
-		"ipc_obtain_object_idr",
-		"idle_thread_get",
-		"pidfd_pid",
-		"ksm_get_folio",
-		"__d_obtain_alias",
-	};
-	unsigned int i;
-
-	for (i = 0; i < sizeof(names) / sizeof(names[0]); i++)
-		if (!strcmp(name, names[i]))
-			return true;
-	return false;
-}
-
 /* bpf_*() and __bpf_*() */
 static bool excluded_by_prefix(const char *name, bool vmlinux)
 {
@@ -407,8 +380,6 @@ int fmodret_tag(Elf *elf, struct btf *btf, const char *deny_path, int verbose)
 		func = image_func(&img, name);
 		if (!func || !strcmp(func->section, ".init.text"))
 			continue;
-		if (excluded_by_name(name))
-			continue;
 		if (excluded_by_prefix(name, !base))
 			continue;
 		/* Skip the code of kernel/bpf and of the JIT */
diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve_btfids/fmodret_calls.c
index cd21cf37a3f0..14ea20af0e70 100644
--- a/tools/bpf/resolve_btfids/fmodret_calls.c
+++ b/tools/bpf/resolve_btfids/fmodret_calls.c
@@ -302,6 +302,27 @@ static void find_callbacks(const struct scan *s)
 	}
 }
 
+/* Prune the errors of the functions in fmodret_deny.list, and those which they pass on */
+static void apply_deny_list(const struct scan *s, bool verbose)
+{
+	static const char *const names[] = {
+#include <fmodret_deny.h>
+	};
+	struct call_site self_call = {};
+	struct prune_ctx ctx = { .call = &self_call, .reason = "deny_list", .verbose = verbose };
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(names); i++) {
+		const struct image_func *sym = image_func(s->img, names[i]);
+
+		if (!sym)
+			continue;
+		self_call.callee = scan_func_at(s, sym->addr);
+		ctx.caller = self_call.callee;
+		prune_call_targets(&ctx, &self_call);
+	}
+}
+
 static void check_call_site(const struct func *caller, const struct call_site *call, bool verbose)
 {
 	struct prune_ctx ctx = { .caller = caller, .call = call, .verbose = verbose };
@@ -330,4 +351,5 @@ void prune_errnos(const struct scan *s, bool verbose)
 	for_each_func(s, f)
 		for (i = 0; i < f->nr_calls; i++)
 			check_call_site(f, &f->calls[i], verbose);
+	apply_deny_list(s, verbose);
 }
diff --git a/tools/bpf/resolve_btfids/fmodret_deny.list b/tools/bpf/resolve_btfids/fmodret_deny.list
new file mode 100644
index 000000000000..c5245b13650d
--- /dev/null
+++ b/tools/bpf/resolve_btfids/fmodret_deny.list
@@ -0,0 +1,146 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Functions which get no fmod_ret tag: a skip does harm, and the scan may not
+# see that. One name on each line. It holds for vmlinux and for each module,
+# and is ignored where there is no such function. If the scan sees that a listed
+# function returns the error of a callee, and the callee is in no table, it gets
+# no tag either.
+
+# arch/arm64/kernel
+aarch64_insn_patch_text_nosync
+aarch64_insn_read
+aarch64_insn_write
+
+# crypto
+crypto_skcipher_setkey
+
+# drivers/infiniband/core
+cma_netdev_callback
+ib_del_sub_device_and_put
+ib_device_set_netns_put
+
+# drivers/md
+dm_io
+
+# drivers/net
+__veth_napi_enable_range
+geneve_fill_info
+
+# drivers/net/ipvlan
+ipvlan_nl_fillinfo
+
+# drivers/net/netdevsim
+nsim_vlan_rx_kill_vid
+
+# fs
+__d_obtain_alias
+block_page_mkwrite
+get_anon_bdev
+insert_inode_locked4
+lock_two_directories
+path_umount
+pidfd_pid
+vfs_mkdir
+
+# fs/btrfs
+add_inode_ref
+alloc_workspace
+btrfs_check_leaf
+btrfs_check_node
+btrfs_compress_filemap_get_folio
+btrfs_create_io_em
+btrfs_dio_iomap_next
+btrfs_lookup_csum
+btrfs_lookup_data_extent
+btrfs_verify_level_key
+lzo_alloc_workspace
+read_extent_buffer_to_user_nofault
+replay_one_extent
+setup_cluster_no_bitmap
+zlib_alloc_workspace
+zstd_alloc_workspace
+
+# fs/ext4
+ext4_sync_fs
+
+# fs/f2fs
+f2fs_move_inline_dirents
+
+# fs/iomap
+__iomap_dio_read_simple
+
+# fs/jbd2
+jbd2__journal_start
+jbd2_journal_invalidate_folio
+
+# fs/netfs
+netfs_wait_for_in_progress
+
+# fs/xfs
+xfs_iflush_cluster
+
+# io_uring
+io_recvmsg_prep
+io_send_zc_prep
+io_sendmsg_prep
+
+# ipc
+ipc_obtain_object_check
+ipc_obtain_object_idr
+
+# kernel
+idle_thread_get
+tracepoint_probe_unregister
+
+# lib/crypto
+__aes_preparekey
+aes_xts_preparekey
+
+# lib/lzo
+lzo1x_decompress_safe
+
+# lib/zlib_deflate
+zlib_deflate
+
+# mm
+__filemap_get_folio_mpol
+copy_from_kernel_nofault
+copy_to_kernel_nofault
+filemap_read_folio
+ksm_get_folio
+sysfs_slab_add
+
+# net/core
+dev_xdp_install
+page_pool_create_percpu
+rtnetlink_put_metrics
+sk_msg_clone
+
+# net/devlink
+devlink_compat_phys_port_name_get
+
+# net/ipv4
+__inet_inherit_port
+fib4_rule_fill
+
+# net/ipv6
+__ip6_del_rt
+fib6_ifdown
+fib6_rule_fill
+
+# net/mpls
+mpls_ifdown
+
+# net/netfilter
+nfnetlink_unicast
+
+# net/sched
+clsact_init
+ingress_init
+
+# net/sunrpc
+rpc_malloc
+unx_lookup_cred
+
+# security/keys
+call_sbin_request_key
-- 
2.55.0

