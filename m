Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038052;
	b=CV23pLT257BRhI7oottNRVupVY/eiiOyH6w1vlin1rbgmVOj2K3yp86QLL1BixNQ8Ql6
	 PR9/AstAt8F+8xjXnsN+eWZ2f9POG380Q1/QATwucFt0QTAnVIMyLkFW6hVUsOE36GUWR
	 ktt3JOoFsclIJ1Z+NCZHLAxIne22wv0Mm8ef2wZbSY0F/d8Ru0Wka1m5ynzvZP21KpiTb
	 LL0PTVA0IBl44ZmoV2Pn+kzk+Q+DfbA3hXTOf6wTlsKD8LwORH2kJu0liilmS6q66D24O
	 UzUKhDE61eEMZOKzSsF8R/Qm1IRXV4DwcPBwQqKmlq6rnyzMfk7B352BpJV+Ale7OyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038052;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=fa8cAjoB425IMZsaeW+G4FI7cTg0P3on7n+zzai5HJ8=;
	b=vFx5xEoX3WWc1wAT9RZ4C1y08yJqxVcBDKliaZmfuiozb93ZiFtLckGFRpx0fpgqq3H+
	 jEWujtXEta5RlqMQPIEcFyVZJBbhc/6gXqMJhBAkhymCaZYEUclMGBA3vpaf28Be/JvwI
	 wIY1v496ri3gcB5Sm6mj6euaK7iBEKKWPZzHVkFgJ8eGg9ZyZOjenmptZ01A1N1CWMrff
	 ZyKI36yR2FyFfldXEmxtI2kiNmSqp3B56NyFwgxajMoVH0aCXXNSLWR3d3lP4uc7JODO9
	 nWLUaH3sQUNcPFE1dEmzQ7FbJMrnFlVdkx8B+cLmPERo+aIV99lE6T24P0SLuAPUS6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=eQQ6drqz;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF45D606A327
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF45D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=eQQ6drqz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796038041; bh=qNgyva/ALzPN137+QtTxADWGPywFxfkpE/+u8qN9QgY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=eQQ6drqzpw1IVHi9n2/dVDVOoqNscDLGV3YFz4MXnBMp44N8VMOpQbDy+g0l1dMPj
	 uf9PioQw6hGDMWKZsigo2IKvtjY2U3PhGJRot8xnVNkVNGUodUjOkijpUIJ7uBri/r
	 5V2B01oqrlgsqW80ifBYuyDhgLx4w90G6woZkyehs/ZIIEy0YR4tWfsS4ECI0naN57
	 WAHo61LrSaQ+IoMdQ4zq5CjWtVmJs0q+AV21gkwgQInBKRsNHGeXfQS45TVa3PtNWx
	 MN3dFlh5ymeNvZiYOfStVJ761/bxIft3lfxnFGaHaoebbziGpc8alA4tvR3e0buPg9
	 DtYpRAI8AMhqQ==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Mon, 30 Nov 2026 12:27:01 +0100
Subject: [PATCH bpf-next v4 4/6] libbpf: Pass in token_fd when iterating
 kernel BTF objects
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
Message-Id: <20261130-bpf-relax-get-next-id-v4-4-807e2b53cc22@toke.dk>
References: <20261130-bpf-relax-get-next-id-v4-0-807e2b53cc22@toke.dk>
In-Reply-To: <20261130-bpf-relax-get-next-id-v4-0-807e2b53cc22@toke.dk>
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

When loading module BTF, libbpf will iterate through the available BTF
IDs in the kernel and try to load them. This fails inside a user
namespace because of missing permissions. The kernel now supports
passing in a bpf_token to BPF_BTF_GET_NEXT_ID, so amend the iteration to
pass in a token if it exists.

Passing in the token doesn't work on older kernels, so if we get an
EINVAL back when trying to iterate, we reset any tokens and try again.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 tools/lib/bpf/libbpf.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 2aa3d3e33cc2..ce748b8bde96 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -6020,6 +6020,9 @@ static bool is_btf_mod_allowed(const struct bpf_object *obj, const char *name)
 
 static int load_module_btfs(struct bpf_object *obj)
 {
+	DECLARE_LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts,
+			    .open_flags = obj->token_fd ? BPF_F_TOKEN_FD : 0,
+			    .token_fd = obj->token_fd);
 	struct bpf_btf_info info;
 	struct module_btf *mod_btf;
 	struct btf *btf;
@@ -6044,10 +6047,10 @@ static int load_module_btfs(struct bpf_object *obj)
 		return 0;
 
 	while (true) {
-		err = bpf_btf_get_next_id(id, &id);
+		err = bpf_btf_get_next_id_opts(id, &id, &opts);
 		if (err && errno == ENOENT)
 			return 0;
-		if (err && errno == EPERM) {
+		if (err && (errno == EPERM || (errno == EINVAL && opts.token_fd))) {
 			pr_debug("skipping module BTFs loading, missing privileges\n");
 			return 0;
 		}
@@ -6057,10 +6060,14 @@ static int load_module_btfs(struct bpf_object *obj)
 			return err;
 		}
 
-		fd = bpf_btf_get_fd_by_id(id);
+		fd = bpf_btf_get_fd_by_id_opts(id, &opts);
 		if (fd < 0) {
 			if (errno == ENOENT)
 				continue; /* expected race: BTF was unloaded */
+			if (errno == EPERM) {
+				pr_debug("skipping module BTFs loading, missing privileges\n");
+				return 0;
+			}
 			err = -errno;
 			pr_warn("failed to get BTF object #%u FD: %s\n", id, errstr(err));
 			return err;

-- 
2.56.1

