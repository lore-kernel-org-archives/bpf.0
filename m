Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910962;
	b=oKM+pjfXy1HvfNlC8zXu850wvTsKgAdyRZnzqDTFMZS3AUAvVDPIyseGH9rkdf4cIVCq
	 CpZ21K5A9yBU9MyQOZ3iztj34wgp8R0NWoMboObZXFFU5Qbya7yv5Wh6JHYAAtn2H8Au4
	 rjL7Z/nDK7bnyL4lXiT0ZWxYUnaXTuaI72AbG0BdPBY4mk+jm/Ngk2WspSTq1FkNA/fwh
	 nOBwI90mFw9eq5pVqwRzUmbo66yCxv3NleAQEqjU2wpt/hyfMO46rjiNFJYJzqWHdtPKS
	 9o0WwU+riKH8SfgLnJXC13yXHaVe/AdmpcRmSsCRZZpMOo5vG7eEk+nAb+pLG8jR7wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kgyZDCdGTt6vmPBp3h2GsjPdRPsoNgNkwnGgdSYj8Fg=;
	b=suJaJ2SNZ9TSAVf5v/pCRVG8O8S0mGQmZK+lMi8VT7IFSEnHMzi+i2f56GH/tRj08tR1
	 oMjNSnSHGei0TPqEkwNO2oSUmEgX6QTEKrSerMuo43ak+oXDmYIAlkhF9qAnA0A9dtAng
	 eljMiTRoPVKxpIz+7rluQYd4hd1PyAc0N+dGljTggt7b9xWdHRuhwGzpjxCV6l79lTz19
	 f4XAmQX3tKoJLrs1hEu47zjt3O6DjXsMre6SBQi4qG0dnPOYD+th0nwvARe8l256Em44N
	 2ODVp6bHni4bdRLvG73CSxNFmJa08IsvrKCBHxYiNd8yUhHhyOm/HnXIeIgqZp6WUxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTOYyJpt;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A0A606A32D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 13:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A0A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTOYyJpt
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1532622f8f.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910961; x=1797515761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kgyZDCdGTt6vmPBp3h2GsjPdRPsoNgNkwnGgdSYj8Fg=;
        b=FTOYyJptov2Seh8rlv0gIRzRcY9nABBFnlP2HafO+95Uj8GVQZyiVh1NTc95VpGd4t
         6LdgNWw9yZjWAx9CcovlRZX49Gxliny631rXF+9t7oJIkdQ7HZ/azNitL1LpSa1Ck/JN
         RhlBUj/bvPCJeW8vxIbwgF6Cxz1tCzhCkf1htaXCw0r2rdRiWGHhA9yk2LYUEqijNAtr
         p5PTRj/0C3Pi2NrudLl3tExaXgWm2dqajLhY9B50sUy41Hdz7zVvzPo2noPAodMZlDC7
         nABNzeOERdOsAgPy8pQE0yvcUCzIkOlodC3PtQG4/rWjo+lKgg5jXSPy/Azbj4tlgGMc
         31IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910961; x=1797515761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kgyZDCdGTt6vmPBp3h2GsjPdRPsoNgNkwnGgdSYj8Fg=;
        b=LRNzbulCSZoyS+V8p8uHZqxjCDSpYjRwy/HPh8zAkHYw4yC5CcsrtfoAgPuv/GubkK
         EjsM/sH62TGR6VTz1Kei44vlgxP1QjjtIOhrA4MmR21vjxSfYiaxo28T8YOi3NChSXpa
         TjY98ADaT40+XgoP48YZRQ+0kQMRp/uEv+zTmVTMGeKbaICCc6Snc1R6y/Lf00ZH6QoT
         +Oy6vga+2KzcnLCxtCXU6C9mTKZPRgBV4wm78sEhdCGKORpf7lSrbAOnGeFYId0rAmWi
         pkSH7ZCJOHsrgOVzlkkpupUQObmMvNDdDSXqyg/MhMTLG+6FPEZOVMRDRtkn3T3/SYhT
         1dBg==
X-Forwarded-Encrypted: i=1; AL+hErGXzRNp5GBaeT39/JP/HVqtiEmOvDvhTnQcznBM+PnTkoCS0YAZaPeSj+XDU4wfYViQl30=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOCsooUeWY3fABzSfkMKENHCz2Bs8CXlc/fDjvX9KqGZIhDila
	/x8eueZC1nuobP5SSYmqnBoHGcwUP5pFYyxlMsVgg8I3IUoQB6B+bWuR
X-Gm-Gg: AZFdTZfaYln1Lake9wAkd9NNUSS1cDg5PJUQmzz5zDzuHjK7egW4v/QReqlmpwggPqH
	8zulfosCTh4Xvp27oHWJ7yF42DQ/hzUY9dpCeF/0QY0LVtbapMjGaFLjsl8o4jVzn66MILuhJNc
	FRASw1hW+Oc/eFEWPdRMOIDMom1m3oiDXuaQvOGcx2aaiYfRUOFgSwCrM+EgqzbpY8mG53fMnJd
	4KYKb3gREwLA+1jlGuqDwHQzcrcHAHWh9jqwJk/g1yJBQAQL4NUG7XOIT81oJBzrqsaeWSqIRKQ
	pQErTr5QEDH9bYz2fqivceuTAKATIVuGuDcz+etKcCdrUfuGbABFoODgeI3f446dI/jxkHJJ5M1
	+rxTmlDee3VHU0dTwL26ZISGv7fpfdB4Vx2pJrFgAZQjeUcec5H0s7ZKxgxbsilrYu6zGjlYUwq
	0HuSV4Y5aPZsAAoS0/g3AEcF172oToMJMfEweiCUw02HywFbu9HsWXz8De3fJXcIx43yqAL1d4x
	v0QVbpdiyw2zJ412mL6Tc/pYU6e2sfKtoQIMFlhSjBwIX2CQa56Zx0wV4ihXuyYYYUA9Lo8387h
	mqVEKKmUKaqWBPhpdhcWuNR/n6CdZU7GYexeHJIinpqUbk0=
X-Received: by 2002:adf:e011:0:10b0:4ce:a021:2b5e with SMTP id ffacd0b85a97d-4e04a07f78fmr8137497f8f.38.1796910960849;
        Thu, 10 Dec 2026 05:56:00 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02df9eb39sm13307427f8f.36.2026.12.10.05.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:56:00 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: brauner@kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	bpf@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: [PATCH vfs.bpf 2/3] bpf: Add a bpf_get_inode_xattr kfunc
Date: Thu, 10 Dec 2026 14:07:31 +0000
Message-ID: <20261210140734.994655-3-a.s.protopopov@gmail.com>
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

The inode_create, inode_mkdir, inode_mknod, inode_symlink, inode_link
and inode_rename hooks get the parent directory as an inode and the
new entry as a dentry. To check a label of the directory, a program
needs to read its xattr, but bpf_get_dentry_xattr() takes a dentry.
The only dentry of the directory at hand is dentry->d_parent, and
the verifier doesn't trust it.

Making d_parent trusted would be wrong. It would be trusted on every
hook, and many hooks don't hold the lock of the parent directory. For
example, inode_getxattr and inode_readlink hold no lock at all. A
concurrent rename can then move the dentry to another directory, and
the old parent can be freed while a sleepable program still uses it.

Add the bpf_get_inode_xattr() kfunc which reads an xattr of an inode
through one of its dentries. Xattrs belong to the inode, but some
filesystems like cifs build a path from the dentry. So take a hashed
dentry with d_find_alias() if there is one. An unlinked file which is
still open has none, so take any with d_find_any_alias() then, as
inode_doinit_with_dentry() in SELinux does. The kfunc doesn't change
xattrs, so the setters still get only the dentries passed to the
hook, and d_inode_locked_hooks stays correct for them.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/bpf_fs_kfuncs.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index eafe8a1477c4..0d357d999236 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -169,6 +169,38 @@ __bpf_kfunc int bpf_get_file_xattr(struct file *file, const char *name__str,
 	return bpf_get_dentry_xattr(dentry, name__str, value_p);
 }
 
+/**
+ * bpf_get_inode_xattr - get xattr of an inode
+ * @inode: inode to get xattr from
+ * @name__str: name of the xattr
+ * @value_p: output buffer of the xattr value
+ *
+ * Get xattr *name__str* of *inode* and store the output in *value_ptr*.
+ * The xattr is read through a hashed dentry of *inode* if it has one and
+ * through any dentry otherwise.
+ *
+ * For security reasons, only *name__str* with prefixes "user." or
+ * "security.bpf." are allowed.
+ *
+ * Return: length of the xattr value on success, -ENOENT if *inode* has
+ * no dentry, another negative value on error.
+ */
+__bpf_kfunc int bpf_get_inode_xattr(struct inode *inode, const char *name__str,
+				    struct bpf_dynptr *value_p)
+{
+	struct dentry *dentry;
+	int ret;
+
+	dentry = d_find_alias(inode);
+	if (!dentry)
+		dentry = d_find_any_alias(inode);
+	if (!dentry)
+		return -ENOENT;
+	ret = bpf_get_dentry_xattr(dentry, name__str, value_p);
+	dput(dentry);
+	return ret;
+}
+
 __bpf_kfunc_end_defs();
 
 static int bpf_xattr_write_permission(const char *name, struct inode *inode)
@@ -523,6 +555,7 @@ BTF_ID_FLAGS(func, bpf_put_file, KF_RELEASE)
 BTF_ID_FLAGS(func, bpf_path_d_path)
 BTF_ID_FLAGS(func, bpf_get_dentry_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_get_file_xattr, KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_get_inode_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_set_dentry_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_remove_dentry_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_real_data_inode, KF_SLEEPABLE | KF_RET_NULL)
-- 
2.43.0

