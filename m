Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039905;
	b=1A/uTqbbu82PQOD2PZ/28nQAi5LlWhKZruAOVMa4mNetIw9xd29UpF0vLzj59LmTmDx+
	 eQpNkJcn4dcjLdf2gATXBHDuEBeCa3PUuzMJq2seTNhAHg94LwfKJSNpo4SV+YVwR27Yu
	 wt1SjoeqQADIUoTCx2GxGwTFDXDgP3733kJmdI/LQ/Hs/Tv35MDnus0xKrlec2HLGy8Tb
	 JXln9u1UZDquopFHD2mKf9iGcRStVr+u0HyCrW4sBEnCqQIm1PQNgPDTubGxhjCj7a5ya
	 wwL/vBq3HorCavTXrRqJH8qCHAngMf20QPgN1YVIMO7VIK5NxroYz+uAOYK3mppxk/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039905;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=Ekt7lE1kfW9PP7cH2fM145WPk70XpQRjK38IkVjWclM=;
	b=Iyx9/JtWGNldDXUnKHExK6k7eGMYutsQlYD6ZehgZ6dzXze5cMlp96KLawNpRGZM7R9V
	 GYDdwsCJv8ifklCWgpAUsHzvrTxSWyaHHQeH2GMZ19uaddEgSIgViuOmpeH2K9qYvyC7k
	 e2fdvv9DuA6Hz3X9ZYlCOjWtEuyGcnnqo2IKS+WAY3KyyC1sFlOiPR7gShDQ++BN0i341
	 4kHm98ZNm4PQ+1KGDSUelf2O1V3S/spA/qdOL0EAU6sxbGoWpJOsZkg5WRpHGHHPXUwXy
	 MMxIEoKgHsibgDwFUujtcyYrKioOX7Cl9CKts7Nqtzpp4jNHe9fYYGiQPJuOwi+x+7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=iKvbYozy;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575E6606A31C
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575E6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=iKvbYozy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796039902; bh=LBWdcLnk+eUIlkYDnLCi9wGaRQe+hPdRm8NeCb1+gJA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=iKvbYozywP99nE4uXu3MQG31OrylzUYcR4N3qv8aaB+oHgRdLTnZsjtiTk43gfU8Z
	 dkDqPSd7Rl2b4HgYZVOyVe+0XiojJyVJpZtdAZoeiaJsA2M4G866S1x46Ai6wXo9c6
	 UVl8DVxk7tI6g6al5t/fCd5GzVP1Si6iVgUb+My/kqmzFwElhVguSkojL9dtEVejbF
	 QhBMTXNBOxrKd+SDE2BLeZr4w4FszcpQkoyv0t1k7Jci3NVKz4tCwXkzGiua/TmnUc
	 oT3JI2AXneDW9uOsiLmC5LQR0OmGuXqnJ9WjpGCX5rjzRUkZqLnTfIGtR0tviqxSpk
	 lrG3vyx7hekoQ==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Mon, 30 Nov 2026 12:56:52 +0100
Subject: [PATCH bpf-next v5 5/6] selftests/bpf: Explicitly disable token in
 token/obj_priv_freplace_prog_fail test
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
Message-Id: <20261130-bpf-relax-get-next-id-v5-5-0a5507bc4d6e@toke.dk>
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

Now that we changed the behaviour of libbpf to automatically load the
token fd on object creation, we can no longer rely on the absence of
bpf_object__prepare() preventing the token from being present. Instead,
explicitly disable the token by setting token_path to and empty string
in the token/obj_priv_freplace_prog_fail test.

Drop the now redundant bpf_object__prepare() call in the succeeding
test, and update the test comment accordingly.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 tools/testing/selftests/bpf/prog_tests/token.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testing/selftests/bpf/prog_tests/token.c
index f2f5d36ae00a..6499db1704bb 100644
--- a/tools/testing/selftests/bpf/prog_tests/token.c
+++ b/tools/testing/selftests/bpf/prog_tests/token.c
@@ -797,7 +797,7 @@ static int userns_obj_priv_prog(int mnt_fd, struct token_lsm *lsm_skel)
 }
 
 static int userns_obj_priv_freplace_setup(int mnt_fd, struct priv_freplace_prog **fr_skel,
-					  struct priv_prog **skel, int *tgt_fd)
+					  struct priv_prog **skel, int *tgt_fd, bool fr_token)
 {
 	LIBBPF_OPTS(bpf_object_open_opts, opts);
 	int err;
@@ -813,6 +813,8 @@ static int userns_obj_priv_freplace_setup(int mnt_fd, struct priv_freplace_prog
 	if (!ASSERT_OK(err, "priv_prog__load"))
 		return -EINVAL;
 
+	if (!fr_token)
+		opts.bpf_token_path = "";
 	*fr_skel = priv_freplace_prog__open_opts(&opts);
 	if (!ASSERT_OK_PTR(*skel, "priv_freplace_prog__open_opts"))
 		return -EINVAL;
@@ -821,23 +823,17 @@ static int userns_obj_priv_freplace_setup(int mnt_fd, struct priv_freplace_prog
 	return 0;
 }
 
-/* Verify that freplace works from user namespace, because bpf token is loaded
- * in bpf_object__prepare
- */
+/* Verify that freplace works from user namespace */
 static int userns_obj_priv_freplace_prog(int mnt_fd, struct token_lsm *lsm_skel)
 {
 	struct priv_freplace_prog *fr_skel = NULL;
 	struct priv_prog *skel = NULL;
 	int err, tgt_fd;
 
-	err = userns_obj_priv_freplace_setup(mnt_fd, &fr_skel, &skel, &tgt_fd);
+	err = userns_obj_priv_freplace_setup(mnt_fd, &fr_skel, &skel, &tgt_fd, true);
 	if (!ASSERT_OK(err, "setup"))
 		goto out;
 
-	err = bpf_object__prepare(fr_skel->obj);
-	if (!ASSERT_OK(err, "freplace__prepare"))
-		goto out;
-
 	err = bpf_program__set_attach_target(fr_skel->progs.new_xdp_prog2, tgt_fd, "xdp_prog1");
 	if (!ASSERT_OK(err, "set_attach_target"))
 		goto out;
@@ -858,7 +854,7 @@ static int userns_obj_priv_freplace_prog_fail(int mnt_fd, struct token_lsm *lsm_
 	struct priv_prog *skel = NULL;
 	int err, tgt_fd;
 
-	err = userns_obj_priv_freplace_setup(mnt_fd, &fr_skel, &skel, &tgt_fd);
+	err = userns_obj_priv_freplace_setup(mnt_fd, &fr_skel, &skel, &tgt_fd, false);
 	if (!ASSERT_OK(err, "setup"))
 		goto out;
 

-- 
2.56.1

