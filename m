Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398983;
	b=K50RxT3PhOcGYcJ6l1oyVS/Ihbio+GMHsUhYq6Fie3vl+iSW9rfh9+xu0pdLqoMAQqbN
	 JJNEDMzmGeZv8ETw4v7JIMe2ptMkqf3xWRd5jKDYXDLRwPqIPvLRMTZiv4IIFZn3BE37e
	 wqkAStn2M4b0W+eRQaa71QiOdhWVVgACEeq3Dpqtu5Am2tlub4OvU7LbxlDlXUsG7N3KV
	 yMpWlJamra+XzTGjCcyPfP59xwE2bYUGpF5OQykdNE97OYz/BYwoVurOQ16iCriy8UFdi
	 uSIV5irh/m3eOUtoH/Orop8lLNZvY0TISIvywrvjl8weLiZPpWq0hkrB4kynsn6p9JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
	b=SQmFZNfhZXGcZ0xmAklz4rNGjKWWCpBeNKBjpdJdbzLqHl+m0IBpfXGOQwXlUXY2R1jA
	 q3ykTiHB+sJPTafW5vUIw2lJj8STp6WvlufHtjsDQZAcMKb7QPkoSz2/1kGfKYZsDpX49
	 lXRUN8bxsalnDBXfAmJx/hkJX24xLMAJP7OO5TkSAjlca6jX0LPRpFyqhvTIC60EPZ+/2
	 +QmSCRDQBpMGjQIzOxHUqtD74SGHM4Mv4BKwPxoVVEyUwPsST+sYcP3je8ytPntNn37QX
	 q6afl522TIHR1NoN+Of5LVbjohgfIvV1fNpFsYx8lfO0VnqT+aFIVNvnxT10h9TdjUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jf27eJh4;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A57606A33B
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 15:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A57606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jf27eJh4
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so877777f8f.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 07:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398981; x=1797003781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
        b=jf27eJh411hxuE4kSVL/DuMW4NRjLzwj+24fYyiQZqEWbYyWoENrm62p24seBRZbsS
         ETxz5XupRd9fYRuaAZN8Lh1Hp2iU+JXDH6jS1c6jPpVPS80x2ZEjFINdYgxBMNRSwGNV
         VOeThCxtROQxgx5/sMetjgDGbnHOu4At8WeM/OclyFeqf3jNkkFDR4FaJ81w4Grxs57h
         jOwnOXzdXXd2Yr4Dp/BEa9Y+MqFJjnLOhUd0AFS78X4okSkPIQplzMfJPlfcrTUA73BW
         sVwT2vM9QT5K9VcetUpIZzMxGfHLT4N0c8SthqJ0UW+zNgPjhYjADZ0OYW9MXY/d5pPf
         el5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398981; x=1797003781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
        b=EF2iMEI3tYn14DqQAJh3pTa0QjZP9mgk0Em8JrghQBrR908wuSs5okwitFUd8SCpzL
         ZRtsXyfle8Kr7eDX2XBtNGLjmHNdQ/+EkbrJlKFl/SaC+yBkYGfvrakf8+gOwsP5qg2Q
         XNuzTRjCNAlkQP707It9yPnoVI9o9Rz3AvBl9hahsI5jXrsjZ1v02pZJp8HaxW118dyO
         TH7A6ROW6ohsA7uHJFVLn3L/XQMqZ7IjVmyTwKG/4RSswHRsNGQ+5UHpaQP7QRHrgFRv
         9G2rP4Yy0685GCvDPbjxp6/jmg83HLCSPJIVcYovPy3qsk7DbbyaiisbqiziwrhDpzUr
         1hAw==
X-Forwarded-Encrypted: i=1; AL+hErH2YTi6N86RGM4f83cdPSGT3cGogshWWpnb8RVIsG802DgDFTxpsXic4FqkiFnmy7TRxa8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dPe3VlhwOO8WLqccvyvLjM1WzS8hLEc9chPh3vYiIE5bVOcVN
	BeXDJLgma5Cc4CYoQ71eAE4h421GfyZgJszblsr4+poNXvsmC4KhM6Hj
X-Gm-Gg: AZFdTZcQ/z4VReDPiJuNYTpEXNpByrvR2U+IFrxnDTz0kW5h8+xOBwg2+iE2dlRzCRj
	g+8sKrJGQT3AgqCx8grO+aWNMR0tavugBLhhYUQnh1SPZILxqZhJBwz45l0l8mQvl7IrHJepp7A
	MftQnaiGhBOaBaD1JVqGoOeCBTW8hEJEBp9S1XVxPZYCDJlv4t4nNCJY/MWmDL7kCXS7m2DPhfI
	TZOlY/cxVJTrveUzhyqqqFQXm7bNi6Is1MCyMZTijtMnZbUPajmKH+6wg02XLVAVercZlZbPL85
	Ylc7U/UnvarfvB9XOCsO6E6wXRu/RPNgErKauWE1yWgvqxXGHMORHVvdvfCiMIaghARDzscZFEt
	iEybMFCIuzqaezdqMmUhGwfVoPAF5aK+czgWqHnPdIxnLHdTaSj2xEXXu92RUNP6VsIB1PZXxt8
	XbabA/jJtspRY9Nf6KAEePCdkm7GH6WHvnL1wO/l4ekC0DyHaBmRWa0WtZ++k9ZK0TaJpOyFTjf
	4wlHEo3ZIGv6pLCs5lSF+IbIPCgkdtIdJmsIRE0FvVU2oBuEp43SKaItVx6pDbJg8pMfLc1nW9i
	FfIClm1gEMVCyT691nO7OYQ7NoS8VUvO8z0Y20+xNB6y8iw=
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bbeb8bf30amr44886045e9.26.1796398981033;
        Fri, 04 Dec 2026 07:43:01 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:00 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	bpf@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 bpf-next 1/6] bpf: Add path_chmod and path_chown to d_inode_locked_hooks
Date: Fri,  4 Dec 2026 15:54:31 +0000
Message-ID: <20261204155438.1413411-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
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

The chmod_common() and chown_common() functions call the path_chmod
and path_chown hooks with the inode locked. Both hooks are sleepable
but not in d_inode_locked_hooks. A program can't call the xattr
setters there now because path->dentry is not a trusted pointer. But
the list names the hooks called with the inode locked, and the
verifier would pick the wrong setters if path->dentry became trusted.
Add the two hooks.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/bpf_fs_kfuncs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index 35ccd98a4de6..a512d449b54d 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -571,6 +571,10 @@ BTF_ID(func, bpf_lsm_inode_rmdir)
 BTF_ID(func, bpf_lsm_inode_setattr)
 BTF_ID(func, bpf_lsm_inode_setxattr)
 BTF_ID(func, bpf_lsm_inode_unlink)
+#ifdef CONFIG_SECURITY_PATH
+BTF_ID(func, bpf_lsm_path_chmod)
+BTF_ID(func, bpf_lsm_path_chown)
+#endif
 BTF_SET_END(d_inode_locked_hooks)
 
 bool bpf_lsm_has_d_inode_locked(const struct bpf_prog *prog)
-- 
2.43.0

