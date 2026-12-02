Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170546;
	b=f6LceASqqwr89rnNV9FY7WBflP0FGC2BGcYslWIfPH6JcZ57NPY82HBZz3gwXbm2UXQE
	 hQlDrMBj1QhTLe2aXtB++E1mz7sNdgH91CeBPdH+3YqvISVD13jbG8t1QsoR6+uRs2DAI
	 7pXwj68p84IEznquTlGGX6IsBvi8YWy6a8fvyMi3uB2HilDTHTNSrbbGzwdnB/vMIFQTs
	 NFBbZzo3qQyqpkRj1mPuTCPwSfNAvBWb7TXKVBHbCxcqOBsjhzfpwI8eXVtIdquwv1NP3
	 crXwGoMz7+vk2Il9f+WtD5uH04ZnDMPIPOlRdYyaOGdaqwQeLt0IyjCvqXHI7l+SkYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1LdA1LhUGlD07tF3BgWzLrf9/codsyRCESkGjX3jbdk=;
	b=dhwj6sfYn6sCc+M5bsZEvGpHUQjRJR4pvZDSg0z2wVbwS9RZYtvKBAxKJ5WyfZwdFI2X
	 GtRQxb40zyZjUkm3alUIBKPca+9cD/LLozAG2BD16TrwOkTJ613kimnwbPi99H6AVEuU6
	 URv/sKUq3f4PCmL3YGMnmPAyr1LDhtK8stxt8SvMubvQd/Wu939MyTTExQeo3ianJDQ5l
	 H70G9UUEdtIP6PBKPUnx/WRm4QCh9cz8d5lPBDlwS7gIzGjWoSgvBaJkBLXif9vXwpoPa
	 VZSda3jnmaHcr/KsDEAQl71CdrO8EVwr/A6FZjv625uBWvPQ6mfdlXpq8Efpdipa03w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VBsjoWoC;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5CD606A32D
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5CD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VBsjoWoC
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b588e4bd7fso8151565c88.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170545; x=1796775345; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1LdA1LhUGlD07tF3BgWzLrf9/codsyRCESkGjX3jbdk=;
        b=VBsjoWoCPU80nHt52qtCFqr0ETNwsmyPdGgJFeiaGUQ9V/X3GjFdZPcn7VZB2aLK3E
         9VpTcst0D0Fd7bqtTEVn3WWVchVA8l10aSVcYsCK9m9NqpIF7E1E2dnS7eHFWMjHQn43
         MNxYAQ+YtudMKGrxnWtqhJmWUDNXf1Cs7A5oKEYnZynspY+fX2/BvSdKK4Omy/w17AUk
         o5vgcrntd6yW418Q3uIqjVNGjh2Eb2h5xRBKS7LzlrhM2F5MG9Ig14vutViXPEWecVZW
         1+ef9x7ctAII0Tv6jRv50Vwxc+0cd/wuq5qQRlp3ZrzQHzErM5n2RYxyP14Mjk5rlU7P
         2NRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170545; x=1796775345;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1LdA1LhUGlD07tF3BgWzLrf9/codsyRCESkGjX3jbdk=;
        b=UY0l1H8WT2LJ8rt6rDyp3cAdA6EfSpmuB2oqbs316nnv/Xia73kdwlJAMrhJOaKjIJ
         GbKv6ZmQX5mSodq9JAiZBhKbVyIUB+fHzOP/fzAEmG8HYQfOipfomR26S/kPMjX1milS
         C21iL/xwR64AVGyhUaltpUFoKdgeP54KtebyPvGY8haHP38xOuNHoDQir8pZfASnsakc
         XuG1dc1omWj7vcfoLqa73j2TdhpUgW6a83wjNoheBM/QydJbw+CZOXH+9U8NyF5s3MGw
         jkOokfSTE/NTqUD4TMmd6DCAkvU1Oh6VjsWvKaZ2FJCxj55HJ43Fa2SniaIKlZL/h+Wy
         3z3w==
X-Forwarded-Encrypted: i=1; AL+hErH+RUu5/dEnOq3HKgeqn7ZlhvX2Cr/IywOr793aWlKFVL8GJSyrSNjIccCDTjzaQDtsXPM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MG5w+T6v4JqAMprCpP904xajnHAmbzkrIMx4oBY/dGI7lgjje
	Eq8OGWX0R5TqHUOPWQ5llOIheqXZJ54tjM+h2c1O5d/vtDjpeXqDMUJzDsIEzzJf7Xz4YFMAaPA
	yaXtqie39YKUCaA==
X-Received: from dlgj1-n1.prod.google.com ([2002:a05:7023:e41:10b0:1a7:2bf1:46cc])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:f516:b0:14c:8461:b3ef with SMTP id a92af1059eb24-1b5568fbf43mr32215679c88.24.1796170544759;
 Tue, 01 Dec 2026 16:15:44 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:46 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-17-wusamuel@google.com>
Subject: [PATCH bpf-next v4 05/10] kallsyms: Add KALLSYMS_QUERY_BY_ADDR ioctl
 to /proc/kallsyms
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Symbolizers such as Perfetto read all of /proc/kallsyms and keep a
sorted copy in memory to resolve addresses.

Add the KALLSYMS_QUERY_BY_ADDR ioctl. It returns the symbol that covers
an address, from the same sources and in the same order as %pS. BPF JIT
symbols are hidden when /proc/kallsyms hides them. query_flags must be
0; it is reserved for other modes.

The command uses 'f' 0x31; register 0x31 in ioctl-number.rst.

Suggested-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 .../userspace-api/ioctl/ioctl-number.rst      |  2 +-
 include/uapi/linux/fs.h                       | 13 +++++
 kernel/kallsyms.c                             | 57 +++++++++++++++++++
 3 files changed, 71 insertions(+), 1 deletion(-)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index f5dbb597257a..d9b66e7a29b7 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -250,7 +250,7 @@ Code  Seq#    Include File                                             Comments
 'f'   00-0F  fs/ocfs2/ocfs2_fs.h                                       conflict!
 'f'   10-11  linux/fs.h                                                conflict! procfs ioctls (PROCFS_IOCTL_MAGIC)
 'f'   13-27  linux/fscrypt.h
-'f'   30     linux/fs.h                                                procfs kallsyms ioctls (PROCFS_IOCTL_MAGIC)
+'f'   30-31  linux/fs.h                                                procfs kallsyms ioctls (PROCFS_IOCTL_MAGIC)
 'f'   81-8F  linux/fsverity.h
 'g'   00-0F  linux/usb/gadgetfs.h
 'g'   20-2F  linux/usb/g_printer.h
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 19978ee7950b..27e43689d206 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -676,6 +676,7 @@ struct procmap_query {
 
 /* /proc/kallsyms ioctls. -EPERM if the opener cannot see kernel addresses. */
 #define KALLSYMS_QUERY_BY_NAME	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 48, 0)
+#define KALLSYMS_QUERY_BY_ADDR	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 49, 0)
 
 enum kallsyms_query_flags {
 	/* Match query_name as a prefix. */
@@ -719,6 +720,18 @@ struct kallsyms_query_by_name {
 	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
 };
 
+/*
+ * Find the /proc/kallsyms entry that covers query_addr, or return -ENOENT.
+ * ftrace trampolines and kprobe pages are not resolved yet.
+ */
+struct kallsyms_query_by_addr {
+	__u64 size;		/* in - sizeof(struct kallsyms_query_by_addr) */
+	__u64 query_flags;	/* in - must be 0 */
+	__u64 query_addr;	/* in - kernel address */
+	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
+	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
+};
+
 /*
  * Shutdown the filesystem.
  */
diff --git a/kernel/kallsyms.c b/kernel/kallsyms.c
index a47ffcc73d1f..c5cf75dda3cd 100644
--- a/kernel/kallsyms.c
+++ b/kernel/kallsyms.c
@@ -1204,6 +1204,61 @@ static int do_kallsyms_query_by_name(struct kallsyms_query_by_name __user *uarg)
 	return kallsyms_copy_sym_to_user(karg.sym, karg.sym_len, &ksym, &bufs->m);
 }
 
+/*
+ * Look up symbol from addr. Copy the module name under RCU, and hide BPF JIT
+ * symbols as /proc/kallsyms hides them.
+ */
+static int kallsyms_query_addr(unsigned long addr, struct kallsyms_sym_match *m)
+{
+	unsigned long offset;
+	char *modname;
+
+	guard(rcu)();
+	if (!kallsyms_lookup_buildid(addr, &m->size, &offset, &modname, NULL, m->name))
+		return -ENOENT;
+
+	/* Outside vmlinux, only BPF JIT symbols have no module name. */
+	if (!modname && !is_ksym_addr(addr)) {
+		if (!bpf_jit_kallsyms_enabled())
+			return -ENOENT;
+		modname = "bpf";
+	}
+
+	m->addr = addr - offset;
+	strscpy(m->modname, modname ?: "", MODULE_NAME_LEN);
+	return 0;
+}
+
+static int do_kallsyms_query_by_addr(struct kallsyms_query_by_addr __user *uarg)
+{
+	struct kallsyms_query_by_addr karg;
+	struct kallsyms_query_sym ksym;
+	struct kallsyms_sym_match m;
+	int err;
+
+	err = kallsyms_copy_query_from_user(&karg, sizeof(karg),
+					    offsetofend(struct kallsyms_query_by_addr, sym_len),
+					    uarg);
+	if (err)
+		return err;
+
+	if (karg.query_flags)
+		return -EINVAL;
+
+	err = kallsyms_copy_sym_from_user(&ksym, karg.sym, karg.sym_len);
+	if (err)
+		return err;
+
+	if (karg.query_addr > ULONG_MAX)
+		return -ENOENT;
+
+	err = kallsyms_query_addr(karg.query_addr, &m);
+	if (err)
+		return err;
+
+	return kallsyms_copy_sym_to_user(karg.sym, karg.sym_len, &ksym, &m);
+}
+
 static long kallsyms_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct seq_file *m = file->private_data;
@@ -1213,6 +1268,8 @@ static long kallsyms_ioctl(struct file *file, unsigned int cmd, unsigned long ar
 	switch (cmd) {
 	case KALLSYMS_QUERY_BY_NAME:
 		return iter->show_value ? do_kallsyms_query_by_name(uarg) : -EPERM;
+	case KALLSYMS_QUERY_BY_ADDR:
+		return iter->show_value ? do_kallsyms_query_by_addr(uarg) : -EPERM;
 	default:
 		return -ENOIOCTLCMD;
 	}
-- 
2.56.1.911.g883d8bcb20-goog

