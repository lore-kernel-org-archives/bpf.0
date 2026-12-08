Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753102;
	b=guUzUnYDmG3rVgHk/1EB82Jvrnpl3drNBxAY6dg9JBbwKscSuJ4dJuxHfKoUFK/+jGgM
	 7xiQiJ+VKB1KtJdRmomXQ2ZHw9EFKSbWDuU9rH0kOxzNwNmmciLvK/pfayhfAu063xfmS
	 EY/tpDTTxGyPsGCrNQjausPs1WljEXJCX2uASmxiVOFn2K6nZjzl62UNijck2V+wXbjz3
	 8ycZW5tIey04RGpEPk/Utf9KIZMj5/UzYWZkN00ewPcXtN+EUDx46JD7otoQY0/qyzpsD
	 GBDg2sptazTgMfaF+DFPk37Ha1kayPHuxesdO+7KV4p5PEKDXP2XW65cgAtf3+5DZvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753102;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=lKG3jbgxvLok3cyeTPaL6kyzkUXxeVFyQFZ20HEKS6Y=;
	b=lOeodmgGV77cZB3PLuDB6mRTZJAwsO4q2hG3kElzGnCefsIQ4Ty4z5orfDuK534X0/x2
	 Tw7P8FOdeEhv4xn+AG8n1kCqu2NXU1BlwbKAceSkJS30SlSQgpNRY6QRsfSmVJntkQpvP
	 628Xo4S/Hney+vPkZxVcUivXUDHtyZ2pD/xJGTgLYPGsu5z0K7r+QXoz1G3b7ahQZo7NU
	 8Qd3G6E6MuOM7WkXaAylub7YSiXsrGsf+WTcphox0j+R1s3QF4MdvllIo3mxgPxJ2NjSG
	 NPIH/jHnyi+t/jwXs5NMFEj5bMtldrZyT/8KRKnT9Sa84INSakyuCDyUYtTn20n12tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=Gb2DZ8da;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD913606A32F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 18:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD913606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=Gb2DZ8da
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796753099; bh=UbUYy5+7YXfifniTEOx+SBBo+3cfHcdlNl3Oeseab/w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Gb2DZ8dahSQCTleebMc7TqF62bhqNV8rIpGiQ5NnjLXfrFdUywZcR90XpZGb7RsaL
	 DVjH8d8gmIcsouO0qFHlV+SPtXi5YG2Bfl9fp5Pyb915jzvmoIdXd+hmsn2d4WXrdz
	 dyBvIJHxedbm85JWRCggLNiRX+Zp1AvKszAmGgHtY6vgqQ81n4JLI72Fy6xvwq8Kzb
	 XXxNqMGT35lFKOwkJOF1B1291w50pb8Mx55Q/orsZ/xq77vSENP0B1Dz9ivVvMb0ar
	 9BCy7RP2bz218dZOkwpRaQoNL0lu5P3ycu4+bXpvJuJ40cFRYWc3fDfqVP+7ZVM2sk
	 bbR8zSt8zjwnQ==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Tue, 08 Dec 2026 19:04:56 +0100
Subject: [PATCH bpf-next v7 1/6] bpf: Allow BPF_*_GET_NEXT_ID permission
 checks to pass with bpf_token
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-bpf-relax-get-next-id-v7-1-92919eb64f08@toke.dk>
References: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
In-Reply-To: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 John Fastabend <john.fastabend@gmail.com>
Cc: bpf@vger.kernel.org, 
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>

The BPF_*_GET_NEXT_ID commands are currently restricted to system-wide
CAP_SYS_ADMIN, but iterating the objects themselves is not actually an
administrator-only operation, so this seems overly restrictive.

In particular, being able to walk the BTF IDs is necessary for libbpf to
attach to functions in modules. So the CAP_SYS_ADMIN restriction
prevents some BPF applications from working with permissions delegated
by a bpf_token.

Change the permission check in bpf_obj_get_next_id() to
token_capable(CAP_SYS_ADMIN) instead. This is identical to what we
already do for turning a BTF ID into an FD (BPF_BTF_GET_FD_BY_ID
command), so we can reuse the check from that command, moving it to a
new helper. We also reuse the bpf_attr struct member for the token fd.

The other operations that turn the other ID types into file
descriptors (BPF_{PROG,MAP,LINK}_GET_FD_BY_ID commands) are unchanged
and still require global CAP_SYS_ADMIN.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 kernel/bpf/syscall.c | 72 +++++++++++++++++++++++++++++-----------------------
 1 file changed, 40 insertions(+), 32 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index b9cd3d50dee5..596d85c3dd4b 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5114,21 +5114,50 @@ static int bpf_prog_test_run(const union bpf_attr *attr,
 	return ret;
 }
 
-#define BPF_OBJ_GET_NEXT_ID_LAST_FIELD next_id
+static int bpf_obj_id_capable(const union bpf_attr *attr, enum bpf_cmd cmd)
+{
+	struct bpf_token *token = NULL;
+	int err = 0;
 
-static int bpf_obj_get_next_id(const union bpf_attr *attr,
+	if (attr->open_flags & ~BPF_F_TOKEN_FD)
+		return -EINVAL;
+
+	if (attr->open_flags & BPF_F_TOKEN_FD) {
+		token = bpf_token_get_from_fd(attr->fd_by_id_token_fd);
+		if (IS_ERR(token))
+			return PTR_ERR(token);
+		if (!bpf_token_allow_cmd(token, cmd)) {
+			bpf_token_put(token);
+			token = NULL;
+		}
+	}
+
+	if (!bpf_token_capable(token, CAP_SYS_ADMIN)) {
+		bpf_token_put(token);
+		return -EPERM;
+	}
+
+	bpf_token_put(token);
+	return err;
+}
+
+#define BPF_OBJ_GET_NEXT_ID_LAST_FIELD fd_by_id_token_fd
+
+static int bpf_obj_get_next_id(enum bpf_cmd cmd,
+			       const union bpf_attr *attr,
 			       union bpf_attr __user *uattr,
 			       struct idr *idr,
 			       spinlock_t *lock)
 {
 	u32 next_id = attr->start_id;
-	int err = 0;
+	int err;
 
 	if (CHECK_ATTR(BPF_OBJ_GET_NEXT_ID) || next_id >= INT_MAX)
 		return -EINVAL;
 
-	if (!capable(CAP_SYS_ADMIN))
-		return -EPERM;
+	err = bpf_obj_id_capable(attr, cmd);
+	if (err)
+		return err;
 
 	next_id++;
 	spin_lock_bh(lock);
@@ -5926,32 +5955,11 @@ static int bpf_btf_load(const union bpf_attr *attr, bpfptr_t uattr, struct bpf_l
 
 static int bpf_btf_get_fd_by_id(const union bpf_attr *attr)
 {
-	struct bpf_token *token = NULL;
-
 	if (CHECK_ATTR(BPF_BTF_GET_FD_BY_ID))
 		return -EINVAL;
 
-	if (attr->open_flags & ~BPF_F_TOKEN_FD)
-		return -EINVAL;
-
-	if (attr->open_flags & BPF_F_TOKEN_FD) {
-		token = bpf_token_get_from_fd(attr->fd_by_id_token_fd);
-		if (IS_ERR(token))
-			return PTR_ERR(token);
-		if (!bpf_token_allow_cmd(token, BPF_BTF_GET_FD_BY_ID)) {
-			bpf_token_put(token);
-			token = NULL;
-		}
-	}
-
-	if (!bpf_token_capable(token, CAP_SYS_ADMIN)) {
-		bpf_token_put(token);
-		return -EPERM;
-	}
-
-	bpf_token_put(token);
-
-	return btf_get_fd_by_id(attr->btf_id);
+	return bpf_obj_id_capable(attr, BPF_BTF_GET_FD_BY_ID) ?:
+		btf_get_fd_by_id(attr->btf_id);
 }
 
 static int bpf_task_fd_query_copy(const union bpf_attr *attr,
@@ -6767,15 +6775,15 @@ static int __sys_bpf(enum bpf_cmd cmd, bpfptr_t uattr, unsigned int size,
 		err = bpf_prog_test_run(&attr, uattr.user);
 		break;
 	case BPF_PROG_GET_NEXT_ID:
-		err = bpf_obj_get_next_id(&attr, uattr.user,
+		err = bpf_obj_get_next_id(cmd, &attr, uattr.user,
 					  &prog_idr, &prog_idr_lock);
 		break;
 	case BPF_MAP_GET_NEXT_ID:
-		err = bpf_obj_get_next_id(&attr, uattr.user,
+		err = bpf_obj_get_next_id(cmd, &attr, uattr.user,
 					  &map_idr, &map_idr_lock);
 		break;
 	case BPF_BTF_GET_NEXT_ID:
-		err = bpf_obj_get_next_id(&attr, uattr.user,
+		err = bpf_obj_get_next_id(cmd, &attr, uattr.user,
 					  &btf_idr, &btf_idr_lock);
 		break;
 	case BPF_PROG_GET_FD_BY_ID:
@@ -6830,7 +6838,7 @@ static int __sys_bpf(enum bpf_cmd cmd, bpfptr_t uattr, unsigned int size,
 		err = bpf_link_get_fd_by_id(&attr);
 		break;
 	case BPF_LINK_GET_NEXT_ID:
-		err = bpf_obj_get_next_id(&attr, uattr.user,
+		err = bpf_obj_get_next_id(cmd, &attr, uattr.user,
 					  &link_idr, &link_idr_lock);
 		break;
 	case BPF_ENABLE_STATS:

-- 
2.56.1

