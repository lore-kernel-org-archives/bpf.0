Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039907;
	b=FJW4wszrVlCY26turlW5I1RdJ3mOAxUSHr6SPKK6g19x4/9a+j9nygvLI+N6wPH/650Q
	 bJ0GaFE6XgW+DgDzWSTrdMHVWPAO5eiCgWNwdTSFe0bq9KELyH/QLk8tz0Cea9eEmrc62
	 W6CIcbBO9WPek716Lm1xDG5+kCNEz39TyuJt1gRrktVwim60REQXOw6phx9XXdLluiX0P
	 BT5D/aQEAjbxzfwIdQiwGb9KRGCbIRDpTOAeCXp85oesn4ZkGD6BJrZHm90w6dLII6VgT
	 GwxDJN8dX0YFD23QKjJdou363dD5CZ5t6NBZefjtCtfzwh48W1k83PVXyuedI32JwdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039907;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=MqcNN5hF5H0tkaYQkgXnyhhLTnVJAouAHWIMz2qL9vk=;
	b=0cK6PV7GqVH2LtUfuPEDJhcTWSAfXXkXc1ZGVo+LxI8v3IsBuAl1gJZdHf3gl0as4sRs
	 joOmvBjJFwuPSNjP6JqeoFcySmjlht5tFm+1/sxt14OffowbW+ALqd8VPWhD+0kX39kv4
	 F2uUnHKGgCyGyNFd/zF0KTYj4ychxeonuhJ/axkA56FKbOuPKM9+sfwfIdS4Ezu/CGFAF
	 0uAcC4zFCdE65W/AFkjCBcxu6YKby9Ex9pNLCDknhNElMZoL697lWfTcnOEgyYRKbyODU
	 Lg8GX//nvZ4KW5ijtstqvNooy9XliXM64zm61H5/WSkfZjbI1YGDaj6dSyzXWP4gw/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=SVSbqcrr;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F380D606A329
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F380D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=SVSbqcrr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796039902; bh=/UDWeTLY5g42J9WCGRoA3P2CS8ii6X2fB4xJfNAd+yM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=SVSbqcrrXZms0ajZE77i60RYC/38XsWCEDj23R7S/ZMRZen4xqR4MM2Vc1MOTtjmJ
	 iKZbuoTugNlaGXcbfI67kVrvsWJIoydQqQB9SeLxdCQjFZ73b5fqqrCNDXKPUAf4FF
	 f4b9Bb1CmgkAiQ71JyPEn53RMD2PMhmwlxx4BYbsP8F96CzbU97w3SNlFRTNfgAHCY
	 BaRk8b+S5TGrGY+KfL4qjP/YzxpbUx6cthRv9fUo8fjoaKhuqAyNiGZz6/4ORFGgsV
	 tgWOa9o6//+VlSP4T2i9ct/DCla44VqlCUH2GkBe2iVKzDrB9oUl20LRKmTJ1MJ18W
	 GwzP5WCCEOzHw==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Mon, 30 Nov 2026 12:56:51 +0100
Subject: [PATCH bpf-next v5 4/6] libbpf: Pass in token_fd when iterating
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
Message-Id: <20261130-bpf-relax-get-next-id-v5-4-0a5507bc4d6e@toke.dk>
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

When loading module BTF, libbpf will iterate through the available BTF
IDs in the kernel and try to load them. This fails inside a user
namespace because of missing permissions. The kernel now supports
passing in a bpf_token to BPF_BTF_GET_NEXT_ID, so amend the iteration to
pass in a token if it exists.

Passing in the token doesn't work on older kernels, so if we get an
EINVAL back when trying to iterate, we treat this as a permission error
and abort with a success return code, the same as on an EPERM return.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 tools/lib/bpf/libbpf.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 3967572ed75c..b2cadb23dced 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -6017,6 +6017,9 @@ static bool is_btf_mod_allowed(const struct bpf_object *obj, const char *name)
 
 static int load_module_btfs(struct bpf_object *obj)
 {
+	DECLARE_LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts,
+			    .open_flags = obj->token_fd ? BPF_F_TOKEN_FD : 0,
+			    .token_fd = obj->token_fd);
 	struct bpf_btf_info info;
 	struct module_btf *mod_btf;
 	struct btf *btf;
@@ -6041,10 +6044,10 @@ static int load_module_btfs(struct bpf_object *obj)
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
@@ -6054,10 +6057,14 @@ static int load_module_btfs(struct bpf_object *obj)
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

