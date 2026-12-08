Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738410;
	b=wXzN2MW0wV1Iwn6//rtca0G3mvKUffOL6WlAxdlPx2Vy7fFXFmG976O362xeaQieIIsC
	 K1ysAVkOcFoFM4hh0UWGgrRXTBs3dskfHpnNxwcZ0LaNtRvRrP4JtGDza4R4Epj6VtuUR
	 cvoaB39PJOugkh+842bm7gwfLEvuaFs/hWZOa3Wmec7FFvOPhgkfs0Z6XfYrWLrTCT3te
	 o3YTwQckg6tGPhgVk+QjOM7RtdIz0bRmF/tTbxr6Uyd7j9CQG46lHBuyObzr/XKT2KZXd
	 us3xnhs240Kvk//MIJspx+SdjGQMad6BE5mKosr+gR/Y6aylCGsjYbdavQiMYug2wXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738410;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=i084YqZXiZvwl60efQSe4BRYRNW5djs1IvkOSn2QfXg=;
	b=rP2AVbr+BvW1vm+X5tz3oJ9XexBH7bP1vdz3GjRMtslot7HrvlainmX6EMWe6p/u2oTc
	 3yCacx1Rxrd6yh6/1BEft0nz559lDBeOhpHcd2ldxenLAR/WxYc7nhPPT1H2JQlA7v94O
	 DfR3JMMgSVqFiFFvxssL0Aq253BUOctci3j2rwHKt+f+wfuvJjF0/9Th1r1GgJUOJZbPz
	 PqFqjEzIByuQZr2rDHiwltu0Olrj5ZjObkA2hvdLauUouQCqFVxOyBcp4zYCwpKjbiHJT
	 2xivBlXCLRjnTta6TbIt9bNlwHSzcZ6CIdMkVmWKiTRzD5NgNnLehd2hqLWU7CK4DfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b="yAmJP/wt";
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906EC606A33F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 14:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906EC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=yAmJP/wt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796738405; bh=Tu7MbHJWV+iLj878OUiuKpxy1xBI6RC9umlhco37BzU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=yAmJP/wtHio63Mu/jVYVR6OMp0jSXwv0KpXyvvcqqGv9inORmfaTL4dyMR0nt9g4y
	 xdcSPQHD2PIVNbDD7MDgGgavKnBTTjxGnNO5V62W9ZCS7AIy45TdlpsG7khnkhUhkY
	 qqXtKRmX30rDN2ql9RlIK3lHLjDBqNCdRzfdQsDvp3VhK/eF6t8UOPRTBg/qu/2ova
	 OlBrlToxVe1JPOEDNcEJUdflqUc5MNnnTFUcr2GmSXnnt4Gn/s/ZqZN/ZCnmkBxnST
	 N96urwTHOeaEG1p4vnA6HAoRrXSpGYC5pVTBZuNfVzQH3ZlWyGhubXl8F1vYUX39kf
	 s8dvTbnXldi8Q==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Tue, 08 Dec 2026 14:59:37 +0100
Subject: [PATCH bpf-next v6 4/6] libbpf: Pass in token_fd when iterating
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
Message-Id: <20261208-bpf-relax-get-next-id-v6-4-e021465980af@toke.dk>
References: <20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk>
In-Reply-To: <20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk>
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
index 7f300bf10661..c6427244eb73 100644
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

