Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809564;
	b=HGpRIZyRm5ykrkD0VxNSrzFtZMbmY7Aa2qCZC8FJzIY5r/6zA6lrYKSGlUfGn/TRcs5f
	 Wn4GyZVlSV+Np/43xaGxfeJbRZYSjzNgB6HkS9vPPirvGBn8q4SLwkQqkZdVKrSTNpvIB
	 ONB1jaFs7iyX1qDdI9bmFZluksuzxQkOiV70xQPp3sJ6J2pX+KSEl/sDGjHjYO/bhaCOs
	 k+XD/i/CCDuV8o/Avt1dAV2atltjuJwdfgWI76aj3DN0jg9YASnVYmqAcWt+skxbWbEqB
	 CsQsmxt3ee467MdQlmhd1rvrg92kfPtSFWw+RAdV+0rlyG23LIx8KlEDbpmXuZcn3yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809564;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=DolLz1Xh/M7futk9pOTmb1uyTZ4CrN6vlgocMMunuqc=;
	b=z+vJOE6olptpfOyOL3H1xwpS2RD+GUtVinr2+vgvrbz83z1LxVJ+8OA5pOjYC9gK2Ddp
	 iOqv7w4oJHcj33cffV8+a03u1ub3itdRqrQXfKMl8xqXQlYcCsJXRZ8QRkeRWOicFnz1n
	 eBAp9qA8W1WdXb1lTH6/bWXrb917YidHAyxshCr7NHh/KQyDd4ED02bbTJrQT7vVj3k2J
	 dvHCnfc3IM3sTJK/dyjmd6Jq5U0z9tY3A+nUKgLLAD181xkLyPjhlw0CKFSJJ9wmBfzEO
	 1FdAFSQASAPnHehZMupuCKqwdtBXL2scPkDRr7AJG4U/41qByHvoKouELCc7XeWdlgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GDxD0P0C;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662C7606A31F;
	Fri,  1 Jan 2027 13:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GDxD0P0C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Do
	lLz1Xh/M7futk9pOTmb1uyTZ4CrN6vlgocMMunuqc=; b=GDxD0P0C67LpLrFf5O
	qKi8/ESS2vq8dD7/zXGcpOoyAE8IRkyr1fXx0z+m3Xt+RDuV5nEo55uRX2cGKDMZ
	JZvbhc6kfZZ5EzPLmgSOgAh0CP8AbRN9FezhpFOuMncA61oEN+TiC95/9G5kEPeh
	tI7rcyLALtN4T7q5t+ZZXyY+U=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3j9Sfpzdrbi3zTA--.21945S2;
	Fri, 01 Jan 2027 21:18:24 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Cc: john.fastabend@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH bpf] bpf: enforce token attach allowlist for CGROUP_SKB attach
Date: Fri,  1 Jan 2027 21:18:22 +0800
Message-ID: <20270101131822.3169263-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3j9Sfpzdrbi3zTA--.21945S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF47Ww17Gw4rCrWUuw1ftFb_yoW5AFW8pF
	ykX34jkr1Yqry2gF97G3s7A34UZw4UWrWxKr1DX34ava13Wr40ka45WrWY9F13KFWrJa10
	vw45uFyDX34DZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbAwsUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gC6C2s3p6C5mAAA3l

bpf_token_allow_prog_type() checks both token->allowed_progs and
token->allowed_attachs, but is only called during BPF_PROG_LOAD.

For BPF_PROG_TYPE_CGROUP_SKB, bpf_prog_attach_check_attach_type() checks
only bpf_token_capable(prog->aux->token, CAP_NET_ADMIN) and that
attach_type maps to BPF_PROG_TYPE_CGROUP_SKB. Programs that do not use
egress-specific return codes do not set enforce_expected_attach_type, so
a user namespace holding a BPF token restricted to
BPF_CGROUP_INET_INGRESS can still attach a CGROUP_SKB program to
BPF_CGROUP_INET_EGRESS (or vice versa) through BPF_PROG_ATTACH or
BPF_LINK_CREATE, bypassing the token's delegate_attachs allowlist.

Verify bpf_token_allow_prog_type() for the requested attach_type when
prog->aux->token is set and the caller lacks global CAP_NET_ADMIN or
CAP_SYS_ADMIN. In bpf_prog_attach(), propagate the error when
prog->aux->token is set so token permission denials return -EPERM on
both BPF_PROG_ATTACH and BPF_LINK_CREATE, while preserving the existing
-EINVAL return for non-token attach failures.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64 and verified in QEMU (KASAN +
LOCKDEP, Linux 7.4-rc3): before this change, an unprivileged userns
holding a BPF token restricted to BPF_CGROUP_INET_INGRESS attached a
CGROUP_SKB program to BPF_CGROUP_INET_EGRESS (rc=0); after this change,
BPF_PROG_ATTACH fails with -EPERM. Not tested on real hardware.

Fixes: caf8f28e036c ("bpf: Add BPF token support to BPF_PROG_LOAD command")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 kernel/bpf/syscall.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 60c4d84b9aba..e32c1cfa1a89 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -4548,6 +4548,12 @@ static int bpf_prog_attach_check_attach_type(const struct bpf_prog *prog,
 		if (prog->type != ptype)
 			return -EINVAL;
 
+		if (prog->aux->token &&
+		    !bpf_token_allow_prog_type(prog->aux->token, prog->type,
+					       attach_type) &&
+		    !bpf_token_capable(NULL, CAP_NET_ADMIN))
+			return -EPERM;
+
 		return prog->enforce_expected_attach_type &&
 			prog->expected_attach_type != attach_type ?
 			-EINVAL : 0;
@@ -4661,9 +4667,13 @@ static int bpf_prog_attach(const union bpf_attr *attr)
 	if (IS_ERR(prog))
 		return PTR_ERR(prog);
 
-	if (bpf_prog_attach_check_attach_type(prog, attr->attach_type)) {
+	ret = bpf_prog_attach_check_attach_type(prog, attr->attach_type);
+	if (ret) {
+		/* Preserve legacy -EINVAL for non-token attach failures. */
+		if (!prog->aux->token)
+			ret = -EINVAL;
 		bpf_prog_put(prog);
-		return -EINVAL;
+		return ret;
 	}
 
 	if (is_cgroup_prog_type(ptype, prog->expected_attach_type, true)) {

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

