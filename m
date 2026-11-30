Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038052;
	b=uqzjWNqasd4W3Rj5dDK0h7yF4DikW654PSitL/jllW+2fbLW5w5ZyDmGd1d0vvEhSBdG
	 zVOMEzcmA/I2LFu4bFX5sl6ZoXMorGlLr+sLdsqOiWD5R+bN0rahY4jLCZkqXhZ31m/cz
	 ubXCJzGfFMFLSwNdN9z1Ktfe8mUeoBwanG8T9BS7mFx3jAKpnHSomoBQU/mkaEC88vPqb
	 IgUX/FbGEvgcu/8EVD1yEgjX03bfEEuvggyniNDoVQTT3FRI+D+fHFkJzNexFF/mP1pU+
	 3PiImX3+1UT66ZUkQ3XBogOFpuhUVpw2pAqY4b6SWtUCibMyq3oSsq/sW2er7ij+flw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038052;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=Ekt7lE1kfW9PP7cH2fM145WPk70XpQRjK38IkVjWclM=;
	b=tTaL2fyEkVPQuc6zO9RhFyCF4ZiYoKyV4rQb0/efAXRB+wdVVUso+1WiBhNUHqrRlEDR
	 35Rox64fiRb3LOlDokgGwDYlzM+5g26v0HY0rh5xmJUNSaGXWS4UrJCfbhiz4aGxi7y0q
	 qSVYDmq7H7wFSteSWXa72zLW/MN7NnnJ4sRHhK0mB7kmabx2XjvXR32UWgYB3SjWBqd9o
	 yiSH2aUmG/SPZc0/y/209mrm2yjZKT4aS9Os2bZLb+a8aQts64WW/Zqu77yA6b+JyU5FJ
	 hBVRZVcvX1NoJYP7R+O/smvo4INo3ZsZt+W1WR5hG8mw9CU1BM7xLD0yBotL8X6e7sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=m6PSgzoP;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF50F606A32A
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF50F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=m6PSgzoP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796038041; bh=LBWdcLnk+eUIlkYDnLCi9wGaRQe+hPdRm8NeCb1+gJA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=m6PSgzoPB1wFi3zrFrWY/1QjXoB9pY8T8P4gOZluUuA0dh+UnSp1d5aM1hAnpLIK9
	 URZzjnY+1Oa5YtwrxVKFVqsYh/vm0AB0WiUFOr1TsV4ArRvGoFHmfj5kUXxlets/4b
	 oq3sU7RDuGb5WxXmEWzKnoWc1wqm+AM35Wh5QZNxZIx3xiosRwpt6pexaOorZjs7kA
	 gdTBT7YdIlfEY3u5nI45zT6JpgDj5yIsBNyN6BmKbJt4hL52WJlRfLjYQxxV6IfzFK
	 HHJ2RStXBVuc26lacZzm/OIBO0tjqSqHMuvzHsIuCGcyT8R+5F4UvzbetGBvCysfZF
	 7vsHt3n0fuqsg==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Mon, 30 Nov 2026 12:27:02 +0100
Subject: [PATCH bpf-next v4 5/6] selftests/bpf: Explicitly disable token in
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
Message-Id: <20261130-bpf-relax-get-next-id-v4-5-807e2b53cc22@toke.dk>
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

