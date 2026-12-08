Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738408;
	b=CuXehK869fSM66mEwiJ+IvxZfmoukyT8rUOngIKvCl+yf2mjEP/mZ6JlFWpkFffof3Q2
	 H3kBPpBB6dry2MFwv9aUaoYJILYQjXnkoHTQGMAe9evbfJXjs6aQ7UNwp6FoUeEeq0u1U
	 aKXepy5q+TKTPE+x+AOXVxvl8DTjI/GbXFdYB04U3g/DCxw6T+oTYSOV4I04JX8gP1TQQ
	 NzmvFHiuDuCFAUGk4EUQAlCEYCduV6PjhCgQ+UJzizxGLlBQ+drdT0PIq5TFGJ3uSvjDx
	 tRpsYvHr7H+fk/jyJcZJzDRsVOYFEaJqrbcgIvyFHiYMarONT+CO19jbAGuOPAZ7qew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738408;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=B4fduCR2EoN0KZimVEZY0WXXJ2BW8vGwuiNzrIchC8s=;
	b=JNYtTs44w5zJxvhhM0scKJJ7eu/kRNyTK19BmCZZDoz0mNptp1y9q7b+XiXosKbbqun5
	 W6j3azjfDBaAUQYy5r9Mcxgze8opua75ErUw90V7GnuCcUvG7807VotK3t1tDRH5JrYUa
	 /LhM7TSidlCka6h2tQhQBnMF0MIlLY7wuwueVlVXL4W99joQElhqgndAeTxf0reqtaMd3
	 paX9Z7SeQmh3r7h3hjI+xg4rLm4F5yN5MPeV7+QHQtdySgMghMBuAm2UJBe4w+HSkBePv
	 XmpvBnSNc7Fx6vFQi/649Ak/mcUU551TrIlidBTfAN32H3q5ZX8ltdHoP5HkvWaarTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b="GSR/4i0W";
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0174E606A330
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 14:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0174E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=GSR/4i0W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796738404; bh=c0Og/nBGUBUvUI/i+Y4b+YPTreaIGZTor0z3/C7r+qg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GSR/4i0WhE7Yz6AvOMD0fMvhSfG5RRKNAEFyCu0+lZFBz8ctXz/eRVRzcUYlXG094
	 FhvnG0nsymDxzZ+GP/aw3qjzFC2voO9xeiuoYvCdYjx2f8rBy6yVxpAj6+E+s9ukZz
	 NayWnAri1iT2PTYmgkggpLuYRkqHj6tGus2NFOrY3brhtEZQsT4/aITRmB8WpRuntr
	 Jp9EYaI0+XCgkau0cuai9qWqfyRH35ycnz8JtUAyUqPRLANZDzMF6ZiV489/b8K5u7
	 XQtQFbtUpziWaKyd4soAJx/qmzITJHqFGfnaeKx3ApH9hR9OgZQjeRqKY/Gd8BhtqS
	 Mll2L+4yBsX3w==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Tue, 08 Dec 2026 14:59:35 +0100
Subject: [PATCH bpf-next v6 2/6] libbpf: Add bpf_get_next_id_opts()
 function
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
Message-Id: <20261208-bpf-relax-get-next-id-v6-2-e021465980af@toke.dk>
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

Add an opts-based generic variant of the bpf_*_get_next_id() functions
which allow passing in a token fd to add to the bpf() syscall. We reuse
the bpf_get_fd_by_id_opts for this to mirror the kernel API, and keep it
to one function which also takes the command as a parameter.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 tools/lib/bpf/bpf.c      | 28 ++++++++++++++++++++++------
 tools/lib/bpf/bpf.h      |  3 +++
 tools/lib/bpf/libbpf.map |  1 +
 3 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
index d61f1cd0585d..363e997b327a 100644
--- a/tools/lib/bpf/bpf.c
+++ b/tools/lib/bpf/bpf.c
@@ -1194,14 +1194,30 @@ int bpf_prog_test_run_opts(int prog_fd, struct bpf_test_run_opts *opts)
 	return libbpf_err_errno(ret);
 }
 
-static int bpf_obj_get_next_id(__u32 start_id, __u32 *next_id, int cmd)
+int bpf_get_next_id_opts(__u32 start_id, __u32 *next_id, enum bpf_cmd cmd,
+			 const struct bpf_get_fd_by_id_opts *opts)
 {
-	const size_t attr_sz = offsetofend(union bpf_attr, open_flags);
+	const size_t attr_sz = offsetofend(union bpf_attr, fd_by_id_token_fd);
 	union bpf_attr attr;
 	int err;
 
+	switch (cmd) {
+	case BPF_PROG_GET_NEXT_ID:
+	case BPF_MAP_GET_NEXT_ID:
+	case BPF_BTF_GET_NEXT_ID:
+	case BPF_LINK_GET_NEXT_ID:
+		break;
+	default:
+		return libbpf_err(-EINVAL);
+	}
+
+	if (!OPTS_VALID(opts, bpf_get_fd_by_id_opts))
+		return libbpf_err(-EINVAL);
+
 	memset(&attr, 0, attr_sz);
 	attr.start_id = start_id;
+	attr.fd_by_id_token_fd = OPTS_GET(opts, token_fd, 0);
+	attr.open_flags = OPTS_GET(opts, open_flags, 0);
 
 	err = sys_bpf(cmd, &attr, attr_sz);
 	if (!err)
@@ -1212,22 +1228,22 @@ static int bpf_obj_get_next_id(__u32 start_id, __u32 *next_id, int cmd)
 
 int bpf_prog_get_next_id(__u32 start_id, __u32 *next_id)
 {
-	return bpf_obj_get_next_id(start_id, next_id, BPF_PROG_GET_NEXT_ID);
+	return bpf_get_next_id_opts(start_id, next_id, BPF_PROG_GET_NEXT_ID, NULL);
 }
 
 int bpf_map_get_next_id(__u32 start_id, __u32 *next_id)
 {
-	return bpf_obj_get_next_id(start_id, next_id, BPF_MAP_GET_NEXT_ID);
+	return bpf_get_next_id_opts(start_id, next_id, BPF_MAP_GET_NEXT_ID, NULL);
 }
 
 int bpf_btf_get_next_id(__u32 start_id, __u32 *next_id)
 {
-	return bpf_obj_get_next_id(start_id, next_id, BPF_BTF_GET_NEXT_ID);
+	return bpf_get_next_id_opts(start_id, next_id, BPF_BTF_GET_NEXT_ID, NULL);
 }
 
 int bpf_link_get_next_id(__u32 start_id, __u32 *next_id)
 {
-	return bpf_obj_get_next_id(start_id, next_id, BPF_LINK_GET_NEXT_ID);
+	return bpf_get_next_id_opts(start_id, next_id, BPF_LINK_GET_NEXT_ID, NULL);
 }
 
 int bpf_prog_get_fd_by_id_opts(__u32 id,
diff --git a/tools/lib/bpf/bpf.h b/tools/lib/bpf/bpf.h
index afad5f491b05..dcda58ea9cb2 100644
--- a/tools/lib/bpf/bpf.h
+++ b/tools/lib/bpf/bpf.h
@@ -561,6 +561,9 @@ LIBBPF_API int bpf_link_get_fd_by_id_opts(__u32 id,
 				const struct bpf_get_fd_by_id_opts *opts);
 LIBBPF_API int bpf_obj_get_info_by_fd(int bpf_fd, void *info, __u32 *info_len);
 
+LIBBPF_API int bpf_get_next_id_opts(__u32 start_id, __u32 *next_id, enum bpf_cmd cmd,
+				    const struct bpf_get_fd_by_id_opts *opts);
+
 /**
  * @brief **bpf_prog_get_info_by_fd()** obtains information about the BPF
  * program corresponding to *prog_fd*.
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index a45666f546fa..2f257707db6c 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -476,6 +476,7 @@ LIBBPF_1.8.0 {
 
 LIBBPF_1.9.0 {
 	global:
+		bpf_get_next_id_opts;
 		bpf_program__load;
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;

-- 
2.56.1

