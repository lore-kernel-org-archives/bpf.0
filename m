Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039905;
	b=p9EPUlnCnp5+D1icesANdN+gAeS14oFVx9mNCvvx6cLh6QgMEVJzDCa2SCEZW+n95ppl
	 IqIi8+I9vUEE1Cd7/4oe4fF8nyqcfKdosGIPlEgPp2CzBUQ8aHzPhwLZXIHo3VNAB2EuM
	 BoFOJjE1HdVD8xbwvXigdxmQn+Cotz9Cq5ONF4LayDRVn2XipHVc43/AGYaW1QL5nHjpA
	 6r0KW/V/jc76/upSCiOqnid5gnHhECoonAzkpVvbrv8xsBfrBCMUrAoJaZIL2z3RqLJDE
	 QIh2sJMCmJlF5NGTdwkOEI6UvONVUmn/LeEALOzihGxufUV08YF4y2IzH6a8SyRZjqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039905;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=dEsLcmN63zKshGDpKexTNGPsTgApyMyTG2Sra95ghgA=;
	b=vC8C0EU2elmEZ1LY3lhcYTw9h+sPz8xO4fBA/aa9ZnGscyE6JZAnVVvAvIOzXMIfQ6/k
	 4bpf9O2KNy3xlZVauNG53z/Z3g4LYmaY0wbancxD3kH+EM6hSFlMy+cipsNQ4DovdSRjP
	 JFJJ7gswXxGXJI4T76HqmOEyC9kFz40QUO7127Yl74I86VZLQXuav8KaAXJlHpxBNzb/K
	 0eSQH697f8tYeAeIpA+6Hb/dyYBRWN1uRxWsJzdsJT/qYlI4G7eQfo97ZnT/TlaDBwJ3M
	 UN0tRjM55cuyYl2wmvM8rHVa7muwG6nYEdxPgAGjTuBHpvErYk2VizxVMhFZldA5R2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=oEhYcygC;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577D2606A327
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=oEhYcygC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796039902; bh=j3AwdGn1DTFK8icNYJd2PJp58k0C9EaUMdIpr5hWcv8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oEhYcygCLN2aRAQE8kbAmRJwtUHfQi4uAIOBmOhlrOhrDtLoM46sfYG94n9sfJqac
	 qoXczbJh1LsQ0KMWCFPvW7aA02g/iBTys/ZYJXPiYe+k2JXSSnHRigbTXKgLEdv1un
	 a1KXk1dHGD92EuLy1dRZapP3AmY0AGu21OvwhdCninSgmXWSQw40ZA+SYMhHjW6053
	 XfAYTQNyW+U7xZyhzSw0xFDNPkYruYMdZa5M/IEadh6h5knMxvmtqfvIfu3yRwP7MM
	 1bwmqpesEDGIywX1ihJmIuExCHPrQgbeiEx4sBD+/GIwCrLomqG1sb95oN+JFe7ZXq
	 J5YpyJPa8DiEw==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Mon, 30 Nov 2026 12:56:48 +0100
Subject: [PATCH bpf-next v5 1/6] bpf: Allow BPF_*_GET_NEXT_ID permission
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
Message-Id: <20261130-bpf-relax-get-next-id-v5-1-0a5507bc4d6e@toke.dk>
References: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk>
In-Reply-To: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk>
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
index 198438b95849..51c88a3eb20f 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -4903,21 +4903,50 @@ static int bpf_prog_test_run(const union bpf_attr *attr,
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
@@ -5713,32 +5742,11 @@ static int bpf_btf_load(const union bpf_attr *attr, bpfptr_t uattr, struct bpf_l
 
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
@@ -6558,15 +6566,15 @@ static int __sys_bpf(enum bpf_cmd cmd, bpfptr_t uattr, unsigned int size,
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
@@ -6621,7 +6629,7 @@ static int __sys_bpf(enum bpf_cmd cmd, bpfptr_t uattr, unsigned int size,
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

