Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470221;
	b=v2VU1DiwFvXuvYXXJzeACiX9pokF6i2NHYT5F3SjCWOXL9STYIZDTt0Pgq7ByPzMqpVC
	 q1QO0mPWL7yEPhtcfE9krTPU20i6p6oWDJqSivxOb7mI2jnGaSKZyYHhcBrcSec4wY4If
	 jUsdHAx+p6hCixeSnsqckmmwMjLaB2Cb7Y6nbmueiDnkm89CRHmhk8GTAUNm9gAdzT+HQ
	 PraWqneY3IGw2Z+P+vs2k4x6OawDMVd8vEKIBLkXfUtMyvwzSwC8J5H5hL4eYFv9/8Kd4
	 Grhw8/ZCpXrhboQ2zaRjizXCF8NvWlLZcDfkWudew0kZEQduzpF2xGIRBgFD6sYv/Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jTKe2O1Efxz8ih+l/14vG9c1PPMsoopAd7Q6NekZa3Q=;
	b=SXhWJ2eGoM5nO7HCiBd0sEv9Cqt9nI+2C6e84h3GjGbbGXby8PlEiwFchV1XmxLsj7E3
	 hwZCcYIit/oT7wG+eqbZEJadBr4IHgnXHwmOP3Z8DmBd2YQaJJm2yz0by7HNOK912hshK
	 ga9jXBXdzFfHqG4evnHINP9FeolPY+IYNIhCUYuid6c4gZm23y0dcrG4MeNAXg9JbHxOH
	 WC3eUiwJfweDfdIAwvcG13MPykxVPzjS5039cIDO6rQ5jcZFMCqsVqT3lLi7Sd9c5yZZ7
	 BBHPULamca0dfvTEr/V6OtabDmVME2kc2gX5+88OLKlgYoMji+aHUSv6O/2xN73Zr5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDAChVj3;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7FD606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDAChVj3
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so110154a91.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 17:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470220; x=1798075020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jTKe2O1Efxz8ih+l/14vG9c1PPMsoopAd7Q6NekZa3Q=;
        b=mDAChVj3DuZPL9XFN9+7jfAfY8Gwb2NiOajITrMplBljOOItho/VlRlbv+zYpMKmsQ
         acFjxeEU7tfwf4Jpw0R9Ap2TQcmc8T0h0S+WAu+lr13Gmd2vDwFSjdrOBQIe6C+neRxY
         D2woMU2z6/tPwYu+TQf4QLNiVnIP74aV5YzCD8QYmDOz+jGez26h1lPhPsrWAlzlxkji
         nmUyNiN8vzWA4UfZ8RGIjGHfWg6sGuQTjxPTW/AyDPIM4KvzyNfOj8hRr2m2XZVzm+I7
         Cx6i20Why/JL0sfxg3lnFD09fclJQfNHvypVbudVGIPgr5fryuTI8yEc1ijRJZwxj5TU
         h4Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470220; x=1798075020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jTKe2O1Efxz8ih+l/14vG9c1PPMsoopAd7Q6NekZa3Q=;
        b=CBt61X1T9fx11g0cvyNKbGLDZ6GUgnzjq0d0ACrJHPswFKlOgvzvP2uruLKCBKwK4w
         L/rO8RjJFbEQrhu+HP7mi7xNVLFhTPMTBVqbrZB4jcZwDb9TdVm+8k/dRQ4S7yUZUuEW
         D3/83EhRuB36F39XwmL/NL03DTxpSpvT9JjOhFoEmXEtOXwW+Ka1D+oz9jzdhLUEUEMm
         /sL4idh+e9I1hUoRwLkC3icaBWZXfFOHuQ7Av23iinWuCIF7zxIDyqKWbpLOmZ19WXZV
         nmrioWB5hnPSEcUMYvlSSayrB8441jHl0K0ldZe7qJA8UQrY5QzO96cgDGjhoR4OVYZP
         0coQ==
X-Gm-Message-State: AB4q+uGvGqroSseuEflkXsDLXfOKHyYZXlkWEImvXi9p8Uszv4Bv/m21
	/sFEcKQduJItUiiH2OmVrthc8eiouuYr8X3DO6apkvzgijhWTFTM6+PLiDlmXA==
X-Gm-Gg: AZFdTZcvm8WevceKb0FiqpcgMmtnxbG623tE0vBYoN7ITRibbPpXB9pa84ll65ih5h9
	l9Hwz/LSmIT2Y1aau5zwZ9XZ3oUU/imTe3lVpvkHYdM/7Vc0/8TcgYJKhlX+oX+FHxmTgSpAT10
	GaMk+u+AQ3nyPaXFA75xxYaS/8foZVOi9YvyJy9w2Fvve0Dm/Ev432jBVhXEA6sNI/dbRYa5wt3
	rtpDuerf+jStwrDvNR5uIZzQgdP0aBzJBXcF9rKVmiv67r4jGHzHPhPIhfqbeU2UR51ZJvOYF9/
	72eAckt1IqXlNewPwHmITWCCou+KevL4o1Or29cwktpa4MrrsdQIbwic3XGpLTHSSSgg3+gk85V
	jalQclekdl1gBJhEOwKd9owuQgk9o+xx7M1VRG2Y8INSSzSViwO0uMURCY0KGHy5KKHfMySKl0s
	wwG0w57unROonmRzKqLxGw4vPja9SSLzZfLxHq0zxRsrPIfvwycM8hS5L9zElve2msmbI3CRdiY
	ayNhKUKd4frZ9m1wObC115urPQINlcKuYDN++erdyta/jraZeKmc4LuolZGEN1OkcjnoG4GRx0U
	I1gNnyEKI0JdGtnjJuPgJ3Wk4fuFLSD25u7fzNvnXTmofJ2eS4NOIfgYBwnHZjyKdnIzK1EGntD
	1Hxxxjnh2nBwHXT4nF6UAB6d/mmIPT6Ej2AxjOeew6VzCiv7MlcTaeFUZLaZvTcJdQj3CGxQH+g
	0q09X7rMqUmF2Hps6YzGU=
X-Received: by 2002:a17:90b:4fd0:b0:3b9:48ed:e89e with SMTP id 98e67ed59e1d1-3b970259f56mr57798a91.43.1797470220097;
        Wed, 16 Dec 2026 17:17:00 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm13380185a91.9.2026.12.16.17.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:16:59 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: torvalds@linux-foundation.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next] bpf: Don't speculate past fd type checks
Date: Thu, 17 Dec 2026 01:16:54 +0000
Message-ID: <20261217011654.2863127-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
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

bpf takes an fd of any type from user space, checks file->f_op and uses
file->private_data as a map, prog, btf, link or token. When that branch
is mispredicted the cpu speculatively uses private_data of some other
file as a bpf object.

Do the check with ternary_nospec_eq(), like commit a81a4d7804b4 ("net:
use the new ternary_nospec_eq() helper in sock_from_file()") did for
sockets. IS_ERR() in the callers can still be mispredicted, but then
the pointer is ERR_PTR(-EINVAL) and not an object of the wrong type.

Do the same in bpffs, which checks inode->i_op of a user supplied path
before using inode->i_private, and in bpf_iter_get_info(), which is also
called for files that are not bpf iterators.

Where several types are tried in a row the fallback cannot be NULL.
After 'if (ptr)' gcc knows that ptr is zero and reuses it as NULL for
the next check, so the object of the previous type gets through when
that branch is mispredicted. IS_ERR() doesn't tell the compiler the
exact value.

bpf_task_fd_query() is left as-is, since it requires CAP_SYS_ADMIN.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 include/linux/bpf.h   | 21 ++++++++-------
 kernel/bpf/bpf_iter.c |  4 +--
 kernel/bpf/inode.c    | 62 +++++++++++++++++++++++--------------------
 kernel/bpf/syscall.c  | 55 +++++++++++++++++++-------------------
 kernel/bpf/token.c    | 12 +++------
 5 files changed, 77 insertions(+), 77 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 2b2d7df14575..9530379258f1 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -3147,6 +3147,15 @@ void __bpf_obj_drop_impl(void *p, const struct btf_record *rec, bool percpu);
 struct bpf_map *bpf_map_get(u32 ufd);
 struct bpf_map *bpf_map_get_with_uref(u32 ufd);
 
+/* A file of another type yields ERR_PTR(-EINVAL) under speculation too */
+static inline void *bpf_obj_of_fd(struct fd f, const struct file_operations *fops)
+{
+	if (fd_empty(f))
+		return ERR_PTR(-EBADF);
+	return ternary_nospec_eq(fd_file(f)->f_op, fops,
+				 fd_file(f)->private_data, ERR_PTR(-EINVAL));
+}
+
 /*
  * The __bpf_map_get() and __btf_get_by_fd() functions parse a file
  * descriptor and return a corresponding map or btf object.
@@ -3157,20 +3166,12 @@ struct bpf_map *bpf_map_get_with_uref(u32 ufd);
 
 static inline struct bpf_map *__bpf_map_get(struct fd f)
 {
-	if (fd_empty(f))
-		return ERR_PTR(-EBADF);
-	if (unlikely(fd_file(f)->f_op != &bpf_map_fops))
-		return ERR_PTR(-EINVAL);
-	return fd_file(f)->private_data;
+	return bpf_obj_of_fd(f, &bpf_map_fops);
 }
 
 static inline struct btf *__btf_get_by_fd(struct fd f)
 {
-	if (fd_empty(f))
-		return ERR_PTR(-EBADF);
-	if (unlikely(fd_file(f)->f_op != &btf_fops))
-		return ERR_PTR(-EINVAL);
-	return fd_file(f)->private_data;
+	return bpf_obj_of_fd(f, &btf_fops);
 }
 
 void bpf_map_inc(struct bpf_map *map);
diff --git a/kernel/bpf/bpf_iter.c b/kernel/bpf/bpf_iter.c
index 350082f66da5..49e3ffb2c1cc 100644
--- a/kernel/bpf/bpf_iter.c
+++ b/kernel/bpf/bpf_iter.c
@@ -702,10 +702,10 @@ struct bpf_prog *bpf_iter_get_info(struct bpf_iter_meta *meta, bool in_stop)
 	void *seq_priv;
 
 	seq = meta->seq;
-	if (seq->file->f_op != &bpf_iter_fops)
+	seq_priv = ternary_nospec_eq(seq->file->f_op, &bpf_iter_fops, seq->private, NULL);
+	if (!seq_priv)
 		return NULL;
 
-	seq_priv = seq->private;
 	iter_priv = container_of(seq_priv, struct bpf_iter_priv_data,
 				 target_private);
 
diff --git a/kernel/bpf/inode.c b/kernel/bpf/inode.c
index 42292b699070..8607c325abdd 100644
--- a/kernel/bpf/inode.c
+++ b/kernel/bpf/inode.c
@@ -50,26 +50,6 @@ static int bpf_fs_initxattrs(struct inode *inode,
 			     const struct xattr *xattr_array, void *fs_info);
 static ssize_t bpf_fs_listxattr(struct dentry *dentry, char *buf, size_t size);
 
-static void *bpf_any_get(void *raw, enum bpf_type type)
-{
-	switch (type) {
-	case BPF_TYPE_PROG:
-		bpf_prog_inc(raw);
-		break;
-	case BPF_TYPE_MAP:
-		bpf_map_inc_with_uref(raw);
-		break;
-	case BPF_TYPE_LINK:
-		bpf_link_inc(raw);
-		break;
-	default:
-		WARN_ON_ONCE(1);
-		break;
-	}
-
-	return raw;
-}
-
 static void bpf_any_put(void *raw, enum bpf_type type)
 {
 	switch (type) {
@@ -552,6 +532,35 @@ int bpf_obj_pin_user(u32 ufd, int path_fd, const char __user *pathname)
 	return ret;
 }
 
+static void *bpf_obj_of_inode(const struct inode *inode, const struct inode_operations *iops)
+{
+	return ternary_nospec_eq(inode->i_op, iops, inode->i_private, ERR_PTR(-EACCES));
+}
+
+static void *bpf_any_get(const struct inode *inode, enum bpf_type *type)
+{
+	void *raw;
+
+	raw = bpf_obj_of_inode(inode, &bpf_prog_iops);
+	if (!IS_ERR(raw)) {
+		*type = BPF_TYPE_PROG;
+		bpf_prog_inc(raw);
+		return raw;
+	}
+	raw = bpf_obj_of_inode(inode, &bpf_map_iops);
+	if (!IS_ERR(raw)) {
+		*type = BPF_TYPE_MAP;
+		bpf_map_inc_with_uref(raw);
+		return raw;
+	}
+	raw = bpf_obj_of_inode(inode, &bpf_link_iops);
+	if (!IS_ERR(raw)) {
+		*type = BPF_TYPE_LINK;
+		bpf_link_inc(raw);
+	}
+	return raw;
+}
+
 static void *bpf_obj_do_get(int path_fd, const char __user *pathname,
 			    enum bpf_type *type, int flags)
 {
@@ -569,11 +578,7 @@ static void *bpf_obj_do_get(int path_fd, const char __user *pathname,
 	if (ret)
 		goto out;
 
-	ret = bpf_inode_type(inode, type);
-	if (ret)
-		goto out;
-
-	raw = bpf_any_get(inode->i_private, *type);
+	raw = bpf_any_get(inode, type);
 	if (!IS_ERR(raw))
 		touch_atime(&path);
 
@@ -624,10 +629,9 @@ static struct bpf_prog *__get_prog_inode(struct inode *inode, enum bpf_prog_type
 		return ERR_PTR(-EINVAL);
 	if (inode->i_op == &bpf_link_iops)
 		return ERR_PTR(-EINVAL);
-	if (inode->i_op != &bpf_prog_iops)
-		return ERR_PTR(-EACCES);
-
-	prog = inode->i_private;
+	prog = bpf_obj_of_inode(inode, &bpf_prog_iops);
+	if (IS_ERR(prog))
+		return prog;
 
 	ret = security_bpf_prog(prog);
 	if (ret < 0)
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 596d85c3dd4b..62d2b0045f73 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -2712,11 +2712,7 @@ bool bpf_prog_get_ok(struct bpf_prog *prog,
 
 static struct bpf_prog *bpf_prog_of_fd(struct fd f)
 {
-	if (fd_empty(f))
-		return ERR_PTR(-EBADF);
-	if (fd_file(f)->f_op != &bpf_prog_fops)
-		return ERR_PTR(-EINVAL);
-	return fd_file(f)->private_data;
+	return bpf_obj_of_fd(f, &bpf_prog_fops);
 }
 
 static struct bpf_prog *__bpf_prog_get(u32 ufd, enum bpf_prog_type *attach_type,
@@ -3791,18 +3787,20 @@ int bpf_link_new_fd(struct bpf_link *link)
 				link, O_CLOEXEC);
 }
 
+static struct bpf_link *bpf_link_of_fd(struct fd f)
+{
+	struct bpf_link *link = bpf_obj_of_fd(f, &bpf_link_fops);
+
+	return IS_ERR(link) ? bpf_obj_of_fd(f, &bpf_link_fops_poll) : link;
+}
+
 struct bpf_link *bpf_link_get_from_fd(u32 ufd)
 {
 	CLASS(fd, f)(ufd);
-	struct bpf_link *link;
+	struct bpf_link *link = bpf_link_of_fd(f);
 
-	if (fd_empty(f))
-		return ERR_PTR(-EBADF);
-	if (fd_file(f)->f_op != &bpf_link_fops && fd_file(f)->f_op != &bpf_link_fops_poll)
-		return ERR_PTR(-EINVAL);
-
-	link = fd_file(f)->private_data;
-	bpf_link_inc(link);
+	if (!IS_ERR(link))
+		bpf_link_inc(link);
 	return link;
 }
 EXPORT_SYMBOL_NS(bpf_link_get_from_fd, "BPF_INTERNAL");
@@ -5895,6 +5893,8 @@ static int token_get_info_by_fd(struct file *file,
 static int bpf_obj_get_info_by_fd(const union bpf_attr *attr,
 				  union bpf_attr __user *uattr)
 {
+	void *obj;
+
 	if (CHECK_ATTR(BPF_OBJ_GET_INFO_BY_FD))
 		return -EINVAL;
 
@@ -5902,20 +5902,21 @@ static int bpf_obj_get_info_by_fd(const union bpf_attr *attr,
 	if (fd_empty(f))
 		return -EBADFD;
 
-	if (fd_file(f)->f_op == &bpf_prog_fops)
-		return bpf_prog_get_info_by_fd(fd_file(f), fd_file(f)->private_data, attr,
-					      uattr);
-	else if (fd_file(f)->f_op == &bpf_map_fops)
-		return bpf_map_get_info_by_fd(fd_file(f), fd_file(f)->private_data, attr,
-					     uattr);
-	else if (fd_file(f)->f_op == &btf_fops)
-		return bpf_btf_get_info_by_fd(fd_file(f), fd_file(f)->private_data, attr, uattr);
-	else if (fd_file(f)->f_op == &bpf_link_fops || fd_file(f)->f_op == &bpf_link_fops_poll)
-		return bpf_link_get_info_by_fd(fd_file(f), fd_file(f)->private_data,
-					      attr, uattr);
-	else if (fd_file(f)->f_op == &bpf_token_fops)
-		return token_get_info_by_fd(fd_file(f), fd_file(f)->private_data,
-					    attr, uattr);
+	obj = bpf_prog_of_fd(f);
+	if (!IS_ERR(obj))
+		return bpf_prog_get_info_by_fd(fd_file(f), obj, attr, uattr);
+	obj = __bpf_map_get(f);
+	if (!IS_ERR(obj))
+		return bpf_map_get_info_by_fd(fd_file(f), obj, attr, uattr);
+	obj = __btf_get_by_fd(f);
+	if (!IS_ERR(obj))
+		return bpf_btf_get_info_by_fd(fd_file(f), obj, attr, uattr);
+	obj = bpf_link_of_fd(f);
+	if (!IS_ERR(obj))
+		return bpf_link_get_info_by_fd(fd_file(f), obj, attr, uattr);
+	obj = bpf_obj_of_fd(f, &bpf_token_fops);
+	if (!IS_ERR(obj))
+		return token_get_info_by_fd(fd_file(f), obj, attr, uattr);
 	return -EINVAL;
 }
 
diff --git a/kernel/bpf/token.c b/kernel/bpf/token.c
index df4962a40e4a..0c6c3110cc1d 100644
--- a/kernel/bpf/token.c
+++ b/kernel/bpf/token.c
@@ -222,16 +222,10 @@ int bpf_token_get_info_by_fd(struct bpf_token *token,
 struct bpf_token *bpf_token_get_from_fd(u32 ufd)
 {
 	CLASS(fd, f)(ufd);
-	struct bpf_token *token;
-
-	if (fd_empty(f))
-		return ERR_PTR(-EBADF);
-	if (fd_file(f)->f_op != &bpf_token_fops)
-		return ERR_PTR(-EINVAL);
-
-	token = fd_file(f)->private_data;
-	bpf_token_inc(token);
+	struct bpf_token *token = bpf_obj_of_fd(f, &bpf_token_fops);
 
+	if (!IS_ERR(token))
+		bpf_token_inc(token);
 	return token;
 }
 

base-commit: c37bbddc046e38709f759f9f2fab4bf7c5c99be2
