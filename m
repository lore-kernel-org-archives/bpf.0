Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753103;
	b=YyHTr0F/UUSPZLun2Pzv6DIEK38H70gmPUGenOS0pHc06iStXxjt3OsSwLKgAHnRk1X/
	 j54Xxjqvg4d+dV+IxfaGKDscf0ypx39Ku2DAJjf8g/Rm19CU4Q8oRSOyHIZnWAQ17c7RD
	 3FFEzEpufPfafPY9eKrb+oxfhwvsjyJLU5D9965PuT8qz64iG81M65gfYDg9ZDhFjrDLm
	 Q1d0LyDSTPnfcQ4BI9UWNJ55kfK0iHxH/9cRRWhLbJ2bgY3Afj/y9muMdYdaMRONQnvm8
	 5eBYJVVLn8/yDIW4X2iGQcis/iji4x1qun1zeqSvWo65MmPhC/lSUBQkTPVBtUmCW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753103;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=pwbdSTqQcG3xPhrk3YGWgjCKudJkKU4RFgx4rhYncBs=;
	b=w0q4oSNp4tgzfwH73YScuoPUd5VTtueP+baST1/DKooYtXu6/Kq+bpI9Q0fm944cBaUR
	 GEFj76vSulAX/GV804WMjaNNmtVNjvZ41uwQGYc3NnrRrO5NQXpllMeUCvEXqSCDrpLu/
	 uTr6zrIFvuFiWTtHSs/kY/5F4hoDsBzTFuREh+QxKSlCBPRWc5emRnZc7GaHMIVarHUAU
	 MRWqBqbKo0PSdP3mWxYfkiK5jyzXcxSikPQ+APKTF45Rl1fB+71zxEhkTonqxN9uJZLPu
	 DbfdpQ/GaYTSI+4OppZwUjss/zdwt45+O7ATNx0m+t+jq+dtrYE0UzHSOx4vVEJTjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=Tj1Ohhft;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3121A606A333
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 18:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3121A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=Tj1Ohhft
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796753100; bh=Fko/+YLpc9mjCevZ1YhKdwl7g0fH5h8YLX8kumRWvLs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Tj1OhhftSaMnpZNmOdr+rckJmwMcDX+WblF2ZPG/WOmKuqYnmdLJc7Y5lJ8gzXRbr
	 IPiO8Aa5OvYpaHGOw+xsmsslet/7z8i7lvEd+vP6/WI0ceM8ykD8mYHLRulVYbROgr
	 Dc26+Wgl0ViL5qwioH9jqvSMDo6j8xrdiFzeoMRv6/hxT13Q5Xpok0WeEaoQpVF1FO
	 VPUcdDi9V3q+m5Et/kUpcriATjxPpo1fvxsNzqpT4hMb3LTa4kxvH7U9557sc3+7Ju
	 xd38EMMaWxBbfXHPTK4d0gxb7FZLLyQ+wudV/rzBPpVxmOJMEezjC5Aog9+LRdzzcb
	 qOXxIe3qMMv5w==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Tue, 08 Dec 2026 19:04:59 +0100
Subject: [PATCH bpf-next v7 4/6] libbpf: Pass in token_fd when iterating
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
Message-Id: <20261208-bpf-relax-get-next-id-v7-4-92919eb64f08@toke.dk>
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

When loading module BTF, libbpf will iterate through the available BTF
IDs in the kernel and try to load them. This fails inside a user
namespace because of missing permissions. The kernel now supports
passing in a bpf_token to BPF_BTF_GET_NEXT_ID, so amend the iteration to
pass in a token if it exists.

Passing in the token doesn't work on older kernels, but if we have a
valid token fd we know we are running inside a user namespace, in which
case access without the token will also be denied. So if we have a
token, and we get an EINVAL back when trying to iterate, we just abort
with a success return code, like we do on an EPERM return.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 tools/lib/bpf/libbpf.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 761f57151c50..11768129e5db 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -6092,6 +6092,9 @@ static bool is_btf_mod_allowed(const struct bpf_object *obj, const char *name)
 
 static int load_module_btfs(struct bpf_object *obj)
 {
+	LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts,
+		    .open_flags = obj->token_fd ? BPF_F_TOKEN_FD : 0,
+		    .token_fd = obj->token_fd);
 	struct bpf_btf_info info;
 	struct module_btf *mod_btf;
 	struct btf *btf;
@@ -6116,23 +6119,31 @@ static int load_module_btfs(struct bpf_object *obj)
 		return 0;
 
 	while (true) {
-		err = bpf_btf_get_next_id(id, &id);
+		err = bpf_get_next_id_opts(id, &id, BPF_BTF_GET_NEXT_ID, &opts);
 		if (err && errno == ENOENT)
 			return 0;
 		if (err && errno == EPERM) {
 			pr_debug("skipping module BTFs loading, missing privileges\n");
 			return 0;
 		}
+		if (err && errno == EINVAL && obj->token_fd) {
+			pr_debug("skipping module BTFs loading, kernel rejects the token\n");
+			return 0;
+		}
 		if (err) {
 			err = -errno;
 			pr_warn("failed to iterate BTF objects: %s\n", errstr(err));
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

