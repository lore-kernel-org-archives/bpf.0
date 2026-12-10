Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910959;
	b=jTcy3yTnli1R9zqL+GWC137aCz0N6pJdL0HjYCgx5MhV1tCRe1HexAj1PhMqWVkBvGzW
	 GuYQRZOvgIvsyuVLwmfBg+uz3LE6hIAB8kljsxcjr2yGDDz163p+Lf1VHrye9bnGGPSPh
	 qsY7TteMV3uVm8DLVoJCyjK2I20r/mqlHglF8Spqf7aVJj3Irt1GMckhLYS8tVyi/am5g
	 rYbByJxIBTfoxjvOueAh1WqQR1S8q/1UCBtUFuPYruH1DyfX2gA9K5/12dZ6V774tL5v5
	 p6WKBZ0yI1oAEvtv8EtJikXCdrTTTqRusy+yVCjAi5ugufqmhv2UOmm4Acs012A3z1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H8CVb6go6Qz9Q9y4x22BtRAg+0bTFyo9JE5eJcig3bc=;
	b=FzPrJMnYMW7arIgBQPkbVPKfoldU6F8L5P/PSE0vMC6S6m9lvGIxisWGYJ/5UhSQVT6W
	 s61prINCEIBuWihIU1hA/o3tv+vYRtrJIznBipt8uRYHHBzgqigB7myW3G6p3lkzcbPnE
	 lVuYKW1ky2EKVYy1Qa9KDZmsb+wV5QQr55p7NSP61MCzG6m6tbK5S0y/r3uZrwzVgzC/t
	 8PKLBhcEUe7//Vef5MR4zz9V7tVAtbWDo68vBa4JmfUoC/Le9yKs+OPs7gOssQBw7YCIh
	 vKR5ZuRchP/4DeRFRlrwKESMlW7w4Mk9etNMdRiaWB7ylpa6zNKTU1QyR5xycDjGKmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWrfktGc;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88C2606A32D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 13:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88C2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWrfktGc
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1379790f8f.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910957; x=1797515757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8CVb6go6Qz9Q9y4x22BtRAg+0bTFyo9JE5eJcig3bc=;
        b=tWrfktGcjMhE3Ql6u2Ow6q0rySVPo569XgjjiHdYRBtAFb1c2mq/ccdVGBGjd0mbJS
         3qk/2SSleFXf78n0OzZdfY56TwzzZVJQ8Sg5qo1aOuUHm6S8X/YertYtkSRq9B+KRp+E
         uL+f2f6EJgBk5y4mUaOxp8b2bc9MPWhTPVYXGhuipr6kK4hDZKCFLXuwU+GGAl0ATejG
         xCDu15Exno42smuz7+cNP3P3BIK3Ys/N1ZdwUZdjxTZl/5KlqfWFQWMTFEaxjG2zfi0J
         yhz+kQMuz7tN9aBIAqW/fFd0WFDPBhYQCAomfRBl9mkPHs/DUvYmTT7WkjY/tAXe6DwI
         JPVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910957; x=1797515757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8CVb6go6Qz9Q9y4x22BtRAg+0bTFyo9JE5eJcig3bc=;
        b=r7gDD3lf/GxJ2WSi/NibpDom7rDm0qV/U9BRnLEE4ptP8iZrINHxIXb0bm3SP53u6W
         gaDzAyp+oeyVGys1YIRZ5aiAsNFGQQ98FqvQRGpfodcQwHkbl5GkdCyjwSaVJMKDpLnT
         Xi1E1aPEgvXp6hpcqX0LpmtmLHrsnviC+SucIIAchkANnfp94f4ajrng+GtjU36X3OPi
         8cWtY7IxC7jyf4JG8y/FwSqyWdix91wb3FIxcK1X0unzVIr+kSyBKWdtOkd4aa/rsAix
         hCN2i5g9f7ppiMNFTMJ4FjLj5WhqgHkK8Pvw3V2JpiDlgI3UVY4Ra3mEs/YYJ4KFUgD7
         qEew==
X-Forwarded-Encrypted: i=1; AL+hErHBAHR0CZ4JNWCu3ZmUaLqfFpI9yYz6qwTGoLYv5tsmByxyB0NK7YATFXLeTj9alCUhyWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ3QAPLXJ7IocpUEX0tsuxoQIvwckHubXDl/bYpptj2do67XG9
	wSXSpgGkAU6vTdh1kypO+H6AfHiTZHQXVUAYpREaiumhz8459PFB4+gu
X-Gm-Gg: AZFdTZeOC5jE+s91RdlYG1eCJ5fyKWZduQcO9JXyJbnTiNi63zNXqQkEDYS1h3p3WB8
	Ck4gSDX5x3sGRk8kO2vl5j2cyQwSUbhjIDN5MwJkNOhgNP6RBt8W3HwhfstXpI3su4heAnvxd3+
	/njhpXgiB4hQp61QejLicCPmwrEqOrJ3lPpDyAcrjJbM378GIPZtyHKsOsbbID7PmZnze7gpTAm
	9sdYg1TCU+J72/qwuoEx88CE3bn/cA93Kd2siJIRgVz8giCT2WZdcVg/JzDMbRpdsr6YrjOmnlQ
	a109GJQfwNS+2iFQNv+LVUDimMlZNBzGDxKJ+NkjcdpKggl83LOO6En7qaGGO2Rf0vqURcAzUnq
	joYnaqumr4W97yyjM26qY63i6qcJMEK09Irw+RkLLa5un0MJxHzgvz8ScZC6Rtbi9Yhb0KisdLP
	PJKsdE/Nees2HM4ii8GNHHV+tVHGvPxC5kPl7lzZ9y1Sj00+kufazcY3XIia6ZKTtvuBHGp9FN/
	3xov019ZMg9oumAtKYVmwLsBHlU2AfYX5Uwl1F4BlMr7ayYuKlJJn1K7VBPYUBtCjJjw3dH+7Mk
	y6WseEDiBuLUjl2A5qp6XU+3vlvsYcEn4HxOJ4kh26AvW20=
X-Received: by 2002:a05:6000:24c2:b0:4d3:3df1:64a1 with SMTP id ffacd0b85a97d-4e04737d5c3mr11136337f8f.43.1796910956791;
        Thu, 10 Dec 2026 05:55:56 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02df9eb39sm13307427f8f.36.2026.12.10.05.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:55:56 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: brauner@kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	bpf@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: [PATCH vfs.bpf 1/3] bpf: Let sleepable LSM programs read xattrs on more hooks
Date: Thu, 10 Dec 2026 14:07:30 +0000
Message-ID: <20261210140734.994655-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210140734.994655-1-a.s.protopopov@gmail.com>
References: <20261210140734.994655-1-a.s.protopopov@gmail.com>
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

The bpf_get_dentry_xattr() and bpf_get_file_xattr() kfuncs may sleep,
so only sleepable LSM programs can call them. The inode_mkdir,
inode_link, inode_set_acl, inode_remove_acl, inode_file_setattr and
inode_copy_up hooks are not in sleepable_lsm_hooks. So a program on
these hooks can't read an xattr, for example to check a label kept in
a security.bpf. xattr before a mkdir or an ACL change.

All of these hooks are called in process context and may sleep. The
vfs_mkdir() and vfs_link() functions call their hooks with the parent
directory locked. Cachefiles calls inode_mkdir with no lock held. The
vfs_set_acl(), vfs_remove_acl() and vfs_fileattr_set() functions call
their hooks with the target inode locked. Overlayfs calls
inode_copy_up under its own copy-up lock of the inode. And IMA may
call inode_copy_up, inode_mkdir and inode_link with iint->mutex held
when it copies up an overlay file. Add the hooks to the set.

Reading an xattr takes none of these locks. But the xattr setters
lock the inode or copy it up, the bpf_ima_inode_hash() and
bpf_ima_file_hash() helpers take iint->mutex and may read the file,
and bpf_real_data_inode() may take the overlayfs lock of the file. A
program which calls them on these hooks can deadlock. Add the hooks
to a new read_only_lsm_hooks set and don't allow the setters, the IMA
hash helpers and bpf_real_data_inode() there. Reading a label is
enough to check it before the operation.

File dynptrs and the bpf_get_stack() and bpf_get_task_stack() helpers
of sleepable programs may read a file, and some filesystems take the
inode lock to read a file. Don't allow them in sleepable programs on
the read-only hooks.

Co-developed-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/bpf_fs_kfuncs.c      | 13 ++++++++++++-
 include/linux/bpf_lsm.h |  6 ++++++
 kernel/bpf/bpf_lsm.c    | 36 +++++++++++++++++++++++++++++++++++-
 kernel/bpf/helpers.c    | 16 ++++++++++++++--
 4 files changed, 67 insertions(+), 4 deletions(-)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index 20f18899315b..eafe8a1477c4 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -544,6 +544,13 @@ BTF_SET_START(bpf_inode_init_xattr_hooks)
 BTF_ID(func, bpf_lsm_inode_init_security)
 BTF_SET_END(bpf_inode_init_xattr_hooks)
 
+/* Kfuncs which may take locks the callers of read-only hooks hold */
+BTF_SET_START(bpf_fs_kfunc_locking_ids)
+BTF_ID(func, bpf_set_dentry_xattr)
+BTF_ID(func, bpf_remove_dentry_xattr)
+BTF_ID(func, bpf_real_data_inode)
+BTF_SET_END(bpf_fs_kfunc_locking_ids)
+
 static int bpf_fs_kfuncs_filter(const struct bpf_prog *prog, u32 kfunc_id)
 {
 	if (!btf_id_set8_contains(&bpf_fs_kfunc_set_ids, kfunc_id))
@@ -556,8 +563,12 @@ static int bpf_fs_kfuncs_filter(const struct bpf_prog *prog, u32 kfunc_id)
 			return -EACCES;
 		return 0;
 	}
-	if (prog->type == BPF_PROG_TYPE_LSM)
+	if (prog->type == BPF_PROG_TYPE_LSM) {
+		if (btf_id_set_contains(&bpf_fs_kfunc_locking_ids, kfunc_id) &&
+		    bpf_lsm_is_read_only_hook(prog))
+			return -EACCES;
 		return 0;
+	}
 	if (prog->type != BPF_PROG_TYPE_STRUCT_OPS)
 		return -EACCES;
 	/* ->st_ops is unset during the cfg pass; enforced once it is set. */
diff --git a/include/linux/bpf_lsm.h b/include/linux/bpf_lsm.h
index eb4a38eef87e..f5b8f951ee98 100644
--- a/include/linux/bpf_lsm.h
+++ b/include/linux/bpf_lsm.h
@@ -38,6 +38,7 @@ int bpf_lsm_verify_prog(struct bpf_verifier_log *vlog,
 			struct bpf_prog *prog);
 
 bool bpf_lsm_is_sleepable_hook(u32 btf_id);
+bool bpf_lsm_is_read_only_hook(const struct bpf_prog *prog);
 bool bpf_lsm_is_trusted(const struct bpf_prog *prog);
 
 static inline struct bpf_storage_blob *bpf_inode(
@@ -72,6 +73,11 @@ static inline bool bpf_lsm_is_sleepable_hook(u32 btf_id)
 	return false;
 }
 
+static inline bool bpf_lsm_is_read_only_hook(const struct bpf_prog *prog)
+{
+	return false;
+}
+
 static inline bool bpf_lsm_is_trusted(const struct bpf_prog *prog)
 {
 	return false;
diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..0e03f4c9a8a8 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -193,7 +193,8 @@ BPF_CALL_3(bpf_ima_inode_hash, struct inode *, inode, void *, dst, u32, size)
 
 static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
 {
-	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id);
+	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
+	       !bpf_lsm_is_read_only_hook(prog);
 }
 
 BTF_ID_LIST_SINGLE(bpf_ima_inode_hash_btf_ids, struct, inode)
@@ -300,6 +301,11 @@ bpf_lsm_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 			return &bpf_unlocked_sk_getsockopt_proto;
 		return NULL;
 #endif
+	case BPF_FUNC_get_stack:
+	case BPF_FUNC_get_task_stack:
+		if (prog->sleepable && bpf_lsm_is_read_only_hook(prog))
+			return NULL;
+		fallthrough;
 	default:
 		return tracing_prog_func_proto(func_id, prog);
 	}
@@ -333,18 +339,24 @@ BTF_ID(func, bpf_lsm_file_open)
 BTF_ID(func, bpf_lsm_file_post_open)
 BTF_ID(func, bpf_lsm_file_receive)
 
+BTF_ID(func, bpf_lsm_inode_copy_up)
 BTF_ID(func, bpf_lsm_inode_create)
+BTF_ID(func, bpf_lsm_inode_file_setattr)
 BTF_ID(func, bpf_lsm_inode_free_security)
 BTF_ID(func, bpf_lsm_inode_getattr)
 BTF_ID(func, bpf_lsm_inode_getxattr)
+BTF_ID(func, bpf_lsm_inode_link)
+BTF_ID(func, bpf_lsm_inode_mkdir)
 BTF_ID(func, bpf_lsm_inode_mknod)
 BTF_ID(func, bpf_lsm_inode_need_killpriv)
 BTF_ID(func, bpf_lsm_inode_post_setxattr)
 BTF_ID(func, bpf_lsm_inode_post_removexattr)
 BTF_ID(func, bpf_lsm_inode_readlink)
+BTF_ID(func, bpf_lsm_inode_remove_acl)
 BTF_ID(func, bpf_lsm_inode_removexattr)
 BTF_ID(func, bpf_lsm_inode_rename)
 BTF_ID(func, bpf_lsm_inode_rmdir)
+BTF_ID(func, bpf_lsm_inode_set_acl)
 BTF_ID(func, bpf_lsm_inode_setattr)
 BTF_ID(func, bpf_lsm_inode_setxattr)
 BTF_ID(func, bpf_lsm_inode_symlink)
@@ -429,6 +441,28 @@ bool bpf_lsm_is_sleepable_hook(u32 btf_id)
 	return btf_id_set_contains(&sleepable_lsm_hooks, btf_id);
 }
 
+/*
+ * Sleepable hooks on which programs may only read filesystem metadata.
+ * Their callers hold locks which the xattr setters, the IMA hash
+ * helpers and bpf_real_data_inode() may take. Some filesystems take the
+ * inode lock to read a file, so sleepable programs can't use file
+ * dynptrs and the stack helpers there either.
+ */
+BTF_SET_START(read_only_lsm_hooks)
+BTF_ID(func, bpf_lsm_inode_copy_up)
+BTF_ID(func, bpf_lsm_inode_file_setattr)
+BTF_ID(func, bpf_lsm_inode_link)
+BTF_ID(func, bpf_lsm_inode_mkdir)
+BTF_ID(func, bpf_lsm_inode_remove_acl)
+BTF_ID(func, bpf_lsm_inode_set_acl)
+BTF_SET_END(read_only_lsm_hooks)
+
+bool bpf_lsm_is_read_only_hook(const struct bpf_prog *prog)
+{
+	return prog->type == BPF_PROG_TYPE_LSM &&
+	       btf_id_set_contains(&read_only_lsm_hooks, prog->aux->attach_btf_id);
+}
+
 bool bpf_lsm_is_trusted(const struct bpf_prog *prog)
 {
 	return !btf_id_set_contains(&untrusted_lsm_hooks, prog->aux->attach_btf_id);
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 6788489a2608..7a278dcd270a 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -12,6 +12,7 @@
 #include <linux/ktime.h>
 #include <linux/sched.h>
 #include <linux/uidgid.h>
+#include <linux/bpf_lsm.h>
 #include <linux/filter.h>
 #include <linux/ctype.h>
 #include <linux/jiffies.h>
@@ -5280,9 +5281,20 @@ BTF_ID_FLAGS(func, bpf_dynptr_file_discard, KF_RELEASE)
 BTF_ID_FLAGS(func, bpf_timer_cancel_async)
 BTF_KFUNCS_END(common_btf_ids)
 
+BTF_ID_LIST_SINGLE(bpf_dynptr_from_file_ids, func, bpf_dynptr_from_file)
+
+static int common_kfunc_filter(const struct bpf_prog *prog, u32 kfunc_id)
+{
+	if (kfunc_id == bpf_dynptr_from_file_ids[0] && prog->sleepable &&
+	    bpf_lsm_is_read_only_hook(prog))
+		return -EACCES;
+	return 0;
+}
+
 static const struct btf_kfunc_id_set common_kfunc_set = {
-	.owner = THIS_MODULE,
-	.set   = &common_btf_ids,
+	.owner  = THIS_MODULE,
+	.set    = &common_btf_ids,
+	.filter = common_kfunc_filter,
 };
 
 static int __init kfunc_init(void)
-- 
2.43.0

