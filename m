Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910969;
	b=stK0WvXliuoqcFR4fBvfidPoitbqYYHZLvRBux07ZYfc6u/hu41mE9VZMw0ADNxkP4+/
	 b95nzUOP/lMUZe6+18lbMuz4pY9G0sErWl3c6+Vfjb6yDgaoq2gtQkz6l/ijbUDDmQlRT
	 kd7uR1m8gx9IYJa6Fvt8rEvFqOZyp1ULlIjCXGdnYcX8byh9osjI0/LpiudYptsCi+5m0
	 SZPX+IdtCQHEP4431Wct841I5VMOo4EFTKc/duGChVDYb56oxrjoYVkIs9O51qXB1xi7M
	 zK/YOL8godfVUOQfmisogtfdY2u3oSOmj0CAon/UUS6tsc86ohXsoHk7vkVOWQBzetA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hyxyl423voi5XVyy3Or7Efc+T5CtCp5hcxToWHUFQ5I=;
	b=E6rhTUvErHo19F0NHb0edVwUs197ATpm14jucBR+Okf/G9Li4OGy4c66Elbq0Q+WSu0P
	 281xzzALIerRRtXfxaa/eLmL/XnfM514YpJlC6+Oi3T7O/SAbs9nGPxDKDCO5EfRwvnmw
	 Kd1GCSJf2QfD/sZIBbVwNPSyZtUOnk4RbNzv+xO0rMvK/UyuINht6/msbB5VF71re2Pe4
	 ZU+uzH3VRoB9lmmNCzCjHND7QbibhxiBbZsfqR8mWOlz+TWmpFb98mtkix5rPp9W2YY+K
	 UYeidaj2NvQmFYwGRgJCJpr/8kZebm34dfUVGOcvpdPAT0rulwOxA4Xodfkzk5OohVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eJ/uB2y4";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB23606A32D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 13:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB23606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJ/uB2y4
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491846221ffso2028285f8f.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910966; x=1797515766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hyxyl423voi5XVyy3Or7Efc+T5CtCp5hcxToWHUFQ5I=;
        b=eJ/uB2y4RTOi+lDGeLThLzf4CyE7YaxMF1iO/azyQxf0qV+jSNDmUZDuhx8mQEJdav
         Ap75NymfXg5fHFuh4wOP/wv32E8vLybsp7J/aq4oyMYICmKTz76TXcUPGmF17aSEqdUt
         TLEPWdey1yY6CKFK1+8+D5jFZor+I6q7R/SIbexYsiLMtsPxoXvfj2UUdz/Ts53Y/RCU
         ac4qXOCOu3vtRi/EQKzZrP9K9c0MSzRT0fY1ULyvFKNVzQuO2uHCocgjYcloCdwYtfr7
         KqxCQ7NTJEsJCtm3e5sMwGmHPJASfa8W/bQ8l1pruAv3ahIX/TLFqoBMJLcm4voWtl+9
         NOuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910966; x=1797515766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hyxyl423voi5XVyy3Or7Efc+T5CtCp5hcxToWHUFQ5I=;
        b=oO7ha70DHwYieIle+B9YBlzejzTU/pAGk8WbuMhXzX/NMVDcqunP2ocSyuBsCZJB9r
         /4uuCM/yHJzWyiQFAEKjG3z1o9UMnOSW8RXFtEeQtIrjGjKo3uAcJd+uhkjJO5ShvRuO
         lQD8D0ml1eci/HSJkP1ZqYxXP1B2FVSPEsv9XOOzggCmirEU7mi2i2EMipVYotCz+gI/
         5tkMFElJgtn8FIRH8Hh1lBT6Nh7fGLBG1P5d/YcD+yB7oXeEZ/jD34UaXN8DRl1yeF1/
         XTJ3oJbf2EY3FaxTmQlRlCcUZMY8E6EL2TApamHH8QTQrSM+twdvMF0WEeSGs+4pN52F
         cR2g==
X-Forwarded-Encrypted: i=1; AL+hErGDSZNR8voFtotR+WOfghUs/2MMHElZmLuLSGv7mZh4HYcNJoRm9Eb11IlgPX6jVC6EuoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyO9xAo98RQOoY4SFYxaUDV24lVQM2W89+Q9LMJbolu7JzLF8V
	oXIGKgPXvDTke3GNRkIUp52GglN3v6o5E7x5o94XAQzSQJN0LFkzvbjsvNEHAiLL
X-Gm-Gg: AZFdTZeU9WcG+AMyPNB01qLFgNiunEpFsfOCB7Kes1Us94Kj5rpZ9nmEZys0XmnjWq0
	lLdBetH3lHq3ruWy0irJbpRaNqcYVlyqRlcsVnINO75JfVwLB5rpD7xFbwFLgmhJmzzNrTT2GiM
	2pEh8DFZ0XsWclgPcbUFwHn+9nbhkxRO9vBEVy97K0IGT8ktuAIG+xFR0FUqL2NKSYf5NXpKWQT
	SBCTLTCqfFQjPdMZi28FZykU2PmmK5Q8eJCgq4U4icSc9Z612wu4+fb7y1r3gZkdYW4YkwRSuhQ
	E53kP5t1xaEdoILDc5dSIONr3LJoADPvuVDdZ2DYilw8qWNL0mMPygqetZf8wthTh68WwYMN44o
	oecZacFX+UfovbiXfD+5xowV4k//9YhFaJrxqYtfXjWV5q5h4/07qBdfjzPr+mnVzvWAs7dDiO2
	gyZqTlMcGFAsnI2TNwEE+entMn3bcjlcyanBV5uFntS0J752kZoDVL9QYrT2k2FqFyPffVEe8id
	FONvXCBzRIRY/Dg9mYZAFG5sRKX7gmvDZ17TR20K3fOqutf8Z6rh/qOblb+kVYztBgeuEgQjTFI
	lVLQq872bJ2+04EY8K4ql3nONuEYEEyHSqWroYn49RdRbMM=
X-Received: by 2002:adf:e014:0:10b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4e0427bda51mr8518621f8f.2.1796910966235;
        Thu, 10 Dec 2026 05:56:06 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02df9eb39sm13307427f8f.36.2026.12.10.05.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:56:05 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: brauner@kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	bpf@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: [PATCH vfs.bpf 3/3] selftests/bpf: Test xattr kfuncs on new hooks
Date: Thu, 10 Dec 2026 14:07:32 +0000
Message-ID: <20261210140734.994655-4-a.s.protopopov@gmail.com>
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

Add the inode_xattr subtest to fs_kfuncs. Programs on inode_mkdir and
inode_link read an xattr of the parent directory with the new
bpf_get_inode_xattr(). Programs on inode_set_acl, inode_remove_acl
and inode_file_setattr read an xattr of the file with
bpf_get_dentry_xattr(). The test clears the buffer of the read value
before each operation and checks it after.

Add to verifier_vfs_accept a program on inode_copy_up which reads an
xattr, and to verifier_vfs_reject two programs which try to set and
remove one there.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 tools/testing/selftests/bpf/bpf_kfuncs.h      |  11 ++
 .../selftests/bpf/prog_tests/fs_kfuncs.c      | 103 ++++++++++++++++++
 .../selftests/bpf/progs/test_inode_xattr.c    |  87 +++++++++++++++
 .../selftests/bpf/progs/verifier_vfs_accept.c |  13 +++
 .../selftests/bpf/progs/verifier_vfs_reject.c |  22 ++++
 5 files changed, 236 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/test_inode_xattr.c

diff --git a/tools/testing/selftests/bpf/bpf_kfuncs.h b/tools/testing/selftests/bpf/bpf_kfuncs.h
index 1b408fe9e0fb..71601eafae6f 100644
--- a/tools/testing/selftests/bpf/bpf_kfuncs.h
+++ b/tools/testing/selftests/bpf/bpf_kfuncs.h
@@ -91,6 +91,17 @@ extern int bpf_set_dentry_xattr(struct dentry *dentry, const char *name__str,
 				const struct bpf_dynptr *value_p, int flags) __ksym __weak;
 extern int bpf_remove_dentry_xattr(struct dentry *dentry, const char *name__str) __ksym __weak;
 
+/*
+ * Description
+ *  Returns xattr of an inode, read through a dentry of the inode
+ * Returns
+ *  Length of the xattr value, -ENOENT if the inode has no dentry or
+ *  another negative error code
+ */
+struct inode;
+extern int bpf_get_inode_xattr(struct inode *inode, const char *name__str,
+			       struct bpf_dynptr *value_p) __ksym __weak;
+
 /*
  * Description
  *  Attach a xattr to an inode that is being created, from a program on the
diff --git a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c b/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
index 43a26ec69a8e..bc9af940bcd4 100644
--- a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
+++ b/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
@@ -1,17 +1,25 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Copyright (c) 2023 Meta Platforms, Inc. and affiliates. */
 
+#include <endian.h>
 #include <stdlib.h>
+#include <sys/ioctl.h>
+#include <sys/stat.h>
 #include <sys/types.h>
 #include <sys/xattr.h>
+#include <linux/fs.h>
 #include <linux/fsverity.h>
+#include <linux/posix_acl.h>
+#include <linux/posix_acl_xattr.h>
 #include <unistd.h>
 #include <test_progs.h>
 #include "test_get_xattr.skel.h"
 #include "test_set_remove_xattr.skel.h"
+#include "test_inode_xattr.skel.h"
 #include "test_fsverity.skel.h"
 
 static const char testfile[] = "/tmp/test_progs_fs_kfuncs";
+static const char testdir[] = "/tmp/test_progs_fs_kfuncs_dir";
 
 static void test_get_xattr(const char *name, const char *value, bool allow_access)
 {
@@ -194,6 +202,98 @@ static void test_set_remove_xattr(void)
 	remove(testfile);
 }
 
+static void test_inode_xattr(void)
+{
+	/* An ACL with a named user, so that it is not folded into the mode */
+	const struct {
+		struct posix_acl_xattr_header header;
+		struct posix_acl_xattr_entry entries[5];
+	} acl = {
+		.header = { htole32(POSIX_ACL_XATTR_VERSION) },
+		.entries = {
+			{ htole16(ACL_USER_OBJ), htole16(ACL_READ | ACL_WRITE),
+			  htole32(ACL_UNDEFINED_ID) },
+			{ htole16(ACL_USER), htole16(ACL_READ), htole32(1) },
+			{ htole16(ACL_GROUP_OBJ), htole16(ACL_READ), htole32(ACL_UNDEFINED_ID) },
+			{ htole16(ACL_MASK), htole16(ACL_READ), htole32(ACL_UNDEFINED_ID) },
+			{ htole16(ACL_OTHER), htole16(ACL_READ), htole32(ACL_UNDEFINED_ID) },
+		},
+	};
+	char child[64], file[64], link_path[64];
+	struct test_inode_xattr *skel = NULL;
+	int fd, flags = 0, err;
+
+	snprintf(child, sizeof(child), "%s/child", testdir);
+	snprintf(file, sizeof(file), "%s/file", testdir);
+	snprintf(link_path, sizeof(link_path), "%s/link", testdir);
+
+	if (!ASSERT_OK(mkdir(testdir, 0755), "mkdir testdir"))
+		return;
+	fd = open(file, O_CREAT | O_RDONLY, 0644);
+	if (!ASSERT_GE(fd, 0, "create_file"))
+		goto out;
+
+	skel = test_inode_xattr__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "test_inode_xattr__open_and_load"))
+		goto out;
+
+	err = setxattr(testdir, skel->rodata->xattr_foo, value_foo, sizeof(value_foo), 0);
+	if (err && errno == EOPNOTSUPP) {
+		printf("%s:SKIP:local fs doesn't support xattr (%d)\n"
+		       "To run this test, make sure /tmp filesystem supports xattr.\n",
+		       __func__, errno);
+		test__skip();
+		goto out;
+	}
+	if (!ASSERT_OK(err, "setxattr testdir"))
+		goto out;
+	err = setxattr(file, skel->rodata->xattr_foo, value_foo, sizeof(value_foo), 0);
+	if (!ASSERT_OK(err, "setxattr file"))
+		goto out;
+
+	skel->bss->monitored_pid = getpid();
+	if (!ASSERT_OK(test_inode_xattr__attach(skel), "test_inode_xattr__attach"))
+		goto out;
+
+	/* inode_mkdir and inode_link read the label of the directory */
+	ASSERT_OK(mkdir(child, 0755), "mkdir child");
+	ASSERT_EQ(skel->data->mkdir_ret, sizeof(value_foo), "mkdir_ret");
+	ASSERT_STREQ(skel->bss->mkdir_value, value_foo, "mkdir_value");
+
+	ASSERT_OK(link(file, link_path), "link");
+	ASSERT_EQ(skel->data->link_ret, sizeof(value_foo), "link_ret");
+	ASSERT_STREQ(skel->bss->link_value, value_foo, "link_value");
+
+	/* The ACL and file_setattr hooks read the label of the file */
+	memset(skel->bss->read_value, 0, sizeof(skel->bss->read_value));
+	err = setxattr(file, "system.posix_acl_access", &acl, sizeof(acl), 0);
+	if (ASSERT_OK(err, "set acl")) {
+		ASSERT_EQ(skel->data->set_acl_ret, sizeof(value_foo), "set_acl_ret");
+		ASSERT_STREQ(skel->bss->read_value, value_foo, "set_acl_value");
+
+		memset(skel->bss->read_value, 0, sizeof(skel->bss->read_value));
+		ASSERT_OK(removexattr(file, "system.posix_acl_access"), "remove acl");
+		ASSERT_EQ(skel->data->remove_acl_ret, sizeof(value_foo), "remove_acl_ret");
+		ASSERT_STREQ(skel->bss->read_value, value_foo, "remove_acl_value");
+	}
+
+	memset(skel->bss->read_value, 0, sizeof(skel->bss->read_value));
+	if (ASSERT_OK(ioctl(fd, FS_IOC_GETFLAGS, &flags), "FS_IOC_GETFLAGS") &&
+	    ASSERT_OK(ioctl(fd, FS_IOC_SETFLAGS, &flags), "FS_IOC_SETFLAGS")) {
+		ASSERT_EQ(skel->data->file_setattr_ret, sizeof(value_foo), "file_setattr_ret");
+		ASSERT_STREQ(skel->bss->read_value, value_foo, "file_setattr_value");
+	}
+
+out:
+	if (fd >= 0)
+		close(fd);
+	test_inode_xattr__destroy(skel);
+	remove(link_path);
+	remove(file);
+	rmdir(child);
+	rmdir(testdir);
+}
+
 #ifndef SHA256_DIGEST_SIZE
 #define SHA256_DIGEST_SIZE      32
 #endif
@@ -286,6 +386,9 @@ void test_fs_kfuncs(void)
 	if (test__start_subtest("set_remove_xattr"))
 		test_set_remove_xattr();
 
+	if (test__start_subtest("inode_xattr"))
+		test_inode_xattr();
+
 	if (test__start_subtest("fsverity"))
 		test_fsverity();
 }
diff --git a/tools/testing/selftests/bpf/progs/test_inode_xattr.c b/tools/testing/selftests/bpf/progs/test_inode_xattr.c
new file mode 100644
index 000000000000..174a951ce73e
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_inode_xattr.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <errno.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_kfuncs.h"
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+__u32 monitored_pid;
+
+const char xattr_foo[] = "security.bpf.foo";
+
+char mkdir_value[32];
+char link_value[32];
+char read_value[32];
+int mkdir_ret = -1;
+int link_ret = -1;
+int set_acl_ret = -1;
+int remove_acl_ret = -1;
+int file_setattr_ret = -1;
+
+static bool monitored(void)
+{
+	return bpf_get_current_pid_tgid() >> 32 == monitored_pid;
+}
+
+static int read_dir_foo(struct inode *dir, char *value, __u32 size)
+{
+	struct bpf_dynptr value_ptr;
+
+	bpf_dynptr_from_mem(value, size, 0, &value_ptr);
+	return bpf_get_inode_xattr(dir, xattr_foo, &value_ptr);
+}
+
+static int read_foo(struct dentry *dentry)
+{
+	struct bpf_dynptr value_ptr;
+
+	bpf_dynptr_from_mem(read_value, sizeof(read_value), 0, &value_ptr);
+	return bpf_get_dentry_xattr(dentry, xattr_foo, &value_ptr);
+}
+
+SEC("lsm.s/inode_mkdir")
+int BPF_PROG(test_inode_mkdir, struct mnt_idmap *idmap, struct inode *dir,
+	     struct dentry *dentry, umode_t mode)
+{
+	if (monitored())
+		mkdir_ret = read_dir_foo(dir, mkdir_value, sizeof(mkdir_value));
+	return 0;
+}
+
+SEC("lsm.s/inode_link")
+int BPF_PROG(test_inode_link, struct mnt_idmap *idmap, struct dentry *old_dentry,
+	     struct inode *dir, struct dentry *new_dentry)
+{
+	if (monitored())
+		link_ret = read_dir_foo(dir, link_value, sizeof(link_value));
+	return 0;
+}
+
+SEC("lsm.s/inode_set_acl")
+int BPF_PROG(test_inode_set_acl, struct mnt_idmap *idmap, struct dentry *dentry,
+	     const char *acl_name, struct posix_acl *kacl)
+{
+	if (monitored())
+		set_acl_ret = read_foo(dentry);
+	return 0;
+}
+
+SEC("lsm.s/inode_remove_acl")
+int BPF_PROG(test_inode_remove_acl, struct mnt_idmap *idmap, struct dentry *dentry,
+	     const char *acl_name)
+{
+	if (monitored())
+		remove_acl_ret = read_foo(dentry);
+	return 0;
+}
+
+SEC("lsm.s/inode_file_setattr")
+int BPF_PROG(test_inode_file_setattr, struct dentry *dentry, struct file_kattr *fa)
+{
+	if (monitored())
+		file_setattr_ret = read_foo(dentry);
+	return 0;
+}
diff --git a/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c b/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c
index 25f37a3dd7cf..38edcf1b34e8 100644
--- a/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c
+++ b/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c
@@ -8,8 +8,10 @@
 
 #include "bpf_misc.h"
 #include "bpf_experimental.h"
+#include "bpf_kfuncs.h"
 
 static char buf[64];
+static const char xattr_name[] = "security.bpf.foo";
 
 SEC("lsm.s/file_open")
 __success
@@ -117,4 +119,15 @@ int BPF_PROG(inode_rename, struct inode *old_dir, struct dentry *old_dentry,
 	return 0;
 }
 
+SEC("lsm.s/inode_copy_up")
+__success
+int BPF_PROG(inode_copy_up_get_xattr, struct dentry *src, struct cred **new)
+{
+	struct bpf_dynptr value_ptr;
+
+	bpf_dynptr_from_mem(buf, sizeof(buf), 0, &value_ptr);
+	bpf_get_dentry_xattr(src, xattr_name, &value_ptr);
+	return 0;
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c b/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c
index ed2bd2faebf3..96ad9d895af9 100644
--- a/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c
+++ b/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c
@@ -9,8 +9,10 @@
 
 #include "bpf_misc.h"
 #include "bpf_experimental.h"
+#include "bpf_kfuncs.h"
 
 static char buf[PATH_MAX];
+static const char xattr_name[] = "security.bpf.foo";
 
 SEC("lsm.s/file_open")
 __failure __msg("invalid mem access 'scalar'")
@@ -192,4 +194,24 @@ int BPF_PROG(inode_rename, struct inode *old_dir, struct dentry *old_dentry,
 		return -EACCES;
 	return 0;
 }
+
+SEC("lsm.s/inode_copy_up")
+__failure __msg("calling kernel function bpf_set_dentry_xattr is not allowed")
+int BPF_PROG(inode_copy_up_set_xattr, struct dentry *src, struct cred **new)
+{
+	struct bpf_dynptr value_ptr;
+
+	bpf_dynptr_from_mem(buf, 8, 0, &value_ptr);
+	bpf_set_dentry_xattr(src, xattr_name, &value_ptr, 0);
+	return 0;
+}
+
+SEC("lsm.s/inode_copy_up")
+__failure __msg("calling kernel function bpf_remove_dentry_xattr is not allowed")
+int BPF_PROG(inode_copy_up_remove_xattr, struct dentry *src, struct cred **new)
+{
+	bpf_remove_dentry_xattr(src, xattr_name);
+	return 0;
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.43.0

