Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038052;
	b=w/UmDors4fAC3JTbbMTR4bNxNmK4PrrRhqulm0XbZgrZGWBxc2EM2J437qlhKsoRshZ+
	 OwSQLK6VpZz2XCYKgPXdxpUgLJClWaIFrJG24Rxq0mUto2JgnH8GJN5yO89ugVAp90aN8
	 OX1TLl+EcRrvznt+IPk1fAiieRO/7V0ER1kgRdxQbs9BNsI/QbgXsLlq5XrGN7uwap/Ij
	 3568fv8Pa9vhC32dXuG4cubNsr/0B1KLD7SZRMPHD58kgXpNEz3UuvG9L7bO3IIvO590+
	 7XWtQ0S2VrIj/AWugeP/pas4hCY+EwaNXhIkYdhmdzLz6f6j/hxEnLjGZ9g5AAA8jSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038052;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=p/qsmvh5ouBNIBsd5xLbxRTLrjwJu3QGXxE6QI7ZFnc=;
	b=Ifp4eXFbfKo4uuWkPbdpysBNhngor1ZN9k2vEH3nR12XNL1RoLYnhbf3Qufm7C1s5kPE
	 m09JnLUVBCxlHlz7O+rjvrtlQBZE5RVfIUvlRlEU+Bd+ddbVwJ/F2OQ68QRSAvzVmkE+0
	 AeMPx22eiv8DDiE4ZW18G6hVlD8y+lputrMoAwX5eP9hVYg6LrA/cKaJpu5ucJvDNHHtt
	 Q+gMgsP8ixIQD34ZzPc9j9F2bxmTNavZwyNlX67R2xzK19ZLtU+cudJqSo84wNrQ/aqz7
	 8d0b6ox7e3HIw1tSzTPkZqNH/54TWKWPCVqktw4JrqCOCJB2uqa07uzqvUHIa6VmEPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=EFZ8iwUT;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF381606A325
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF381606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=EFZ8iwUT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796038041; bh=uu+bLJrADCamwqhzkEsTGJ8Lyn6Z/63LZ0u0oxfiEZE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=EFZ8iwUTcJ73fls9BGU/Iy1RhZR5PK0UnWtWyPYqZznvEYq5kXXk6M0kY+hOQbwLO
	 Weteu1ZOdn+Bk19xZdvKp7HymA7x94KGz467SMkXu7NqRUsAZPqwG4x3EdHcUAfuYW
	 UTl7ZlSuZWprp4Qhy/9Ys6w5IFwMxk3Fsv1MjwrvzQk/gkl7RkJOmV9wnN0n+/Hv8g
	 32BmH3ERiLNTxucd+zYC3hN9ujyHJHmpP7KEO+l8aNimqawdPcGLNXw3XhTP9Ts+6+
	 JN3nFQr5puzd+MJvQ0Am3kPyaCOEMuCuhSJp7NkfuApU6fq9WP2HwRMgZRjQeKA6hB
	 wXgvnObZjJTZg==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Mon, 30 Nov 2026 12:26:59 +0100
Subject: [PATCH bpf-next v4 2/6] libbpf: Add bpf_btf_get_next_id_opts()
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
Message-Id: <20261130-bpf-relax-get-next-id-v4-2-807e2b53cc22@toke.dk>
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

Add opts-based variants of the bpf_btf_get_next_id() function which allow
passing in a token fd to add to the bpf() syscall. We reuse the
bpf_get_fd_by_id_opts for this to mirror the kernel API.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 tools/lib/bpf/bpf.c      | 24 ++++++++++++++++++------
 tools/lib/bpf/bpf.h      |  3 +++
 tools/lib/bpf/libbpf.map |  1 +
 3 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
index ad6b356cc48c..6e5329a5975c 100644
--- a/tools/lib/bpf/bpf.c
+++ b/tools/lib/bpf/bpf.c
@@ -1160,14 +1160,20 @@ int bpf_prog_test_run_opts(int prog_fd, struct bpf_test_run_opts *opts)
 	return libbpf_err_errno(ret);
 }
 
-static int bpf_obj_get_next_id(__u32 start_id, __u32 *next_id, int cmd)
+static int bpf_obj_get_next_id(__u32 start_id, __u32 *next_id, int cmd,
+			       const struct bpf_get_fd_by_id_opts *opts)
 {
-	const size_t attr_sz = offsetofend(union bpf_attr, open_flags);
+	const size_t attr_sz = offsetofend(union bpf_attr, fd_by_id_token_fd);
 	union bpf_attr attr;
 	int err;
 
+	if (!OPTS_VALID(opts, bpf_get_fd_by_id_opts))
+		return libbpf_err(-EINVAL);
+
 	memset(&attr, 0, attr_sz);
 	attr.start_id = start_id;
+	attr.fd_by_id_token_fd = OPTS_GET(opts, token_fd, 0);
+	attr.open_flags = OPTS_GET(opts, open_flags, 0);
 
 	err = sys_bpf(cmd, &attr, attr_sz);
 	if (!err)
@@ -1178,22 +1184,28 @@ static int bpf_obj_get_next_id(__u32 start_id, __u32 *next_id, int cmd)
 
 int bpf_prog_get_next_id(__u32 start_id, __u32 *next_id)
 {
-	return bpf_obj_get_next_id(start_id, next_id, BPF_PROG_GET_NEXT_ID);
+	return bpf_obj_get_next_id(start_id, next_id, BPF_PROG_GET_NEXT_ID, NULL);
 }
 
 int bpf_map_get_next_id(__u32 start_id, __u32 *next_id)
 {
-	return bpf_obj_get_next_id(start_id, next_id, BPF_MAP_GET_NEXT_ID);
+	return bpf_obj_get_next_id(start_id, next_id, BPF_MAP_GET_NEXT_ID, NULL);
 }
 
 int bpf_btf_get_next_id(__u32 start_id, __u32 *next_id)
 {
-	return bpf_obj_get_next_id(start_id, next_id, BPF_BTF_GET_NEXT_ID);
+	return bpf_obj_get_next_id(start_id, next_id, BPF_BTF_GET_NEXT_ID, NULL);
+}
+
+int bpf_btf_get_next_id_opts(__u32 start_id, __u32 *next_id,
+			     const struct bpf_get_fd_by_id_opts *opts)
+{
+	return bpf_obj_get_next_id(start_id, next_id, BPF_BTF_GET_NEXT_ID, opts);
 }
 
 int bpf_link_get_next_id(__u32 start_id, __u32 *next_id)
 {
-	return bpf_obj_get_next_id(start_id, next_id, BPF_LINK_GET_NEXT_ID);
+	return bpf_obj_get_next_id(start_id, next_id, BPF_LINK_GET_NEXT_ID, NULL);
 }
 
 int bpf_prog_get_fd_by_id_opts(__u32 id,
diff --git a/tools/lib/bpf/bpf.h b/tools/lib/bpf/bpf.h
index 2ac143fd1102..1f648872eb10 100644
--- a/tools/lib/bpf/bpf.h
+++ b/tools/lib/bpf/bpf.h
@@ -554,6 +554,9 @@ LIBBPF_API int bpf_link_get_fd_by_id_opts(__u32 id,
 				const struct bpf_get_fd_by_id_opts *opts);
 LIBBPF_API int bpf_obj_get_info_by_fd(int bpf_fd, void *info, __u32 *info_len);
 
+LIBBPF_API int bpf_btf_get_next_id_opts(__u32 start_id, __u32 *next_id,
+					 const struct bpf_get_fd_by_id_opts *opts);
+
 /**
  * @brief **bpf_prog_get_info_by_fd()** obtains information about the BPF
  * program corresponding to *prog_fd*.
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index a45666f546fa..30f199c9d14e 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -476,6 +476,7 @@ LIBBPF_1.8.0 {
 
 LIBBPF_1.9.0 {
 	global:
+		bpf_btf_get_next_id_opts;
 		bpf_program__load;
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;

-- 
2.56.1

