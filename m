Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753104;
	b=wMEGtf8XV2DJY1N42FRnwKGl+42FjPJNLauCabRGlingz/elyQkifkIRWbzYUtULumQY
	 MCkY6koPxOOICzs5xNpSeSjLf1vYamqSJL+z1gRtidEbvjnxRZAnnmhMATMHZBMqVjXJT
	 WK7vSAmiUeaei7HV25rWDmtu7T1vtULa4SB4rGsJef5QVInFm3Or4g71V937VUBlYrQFD
	 OhhTRdQbTazPqzr1XhOnWLmQfofjMp6glTecoG/Owm6KF1OKtn9WJ05/FSZCIgRVPJ4Wx
	 F7/Vp9jcvAogx9DfrX+MV1amefCeQI3TP7Z4VeGtr5zXryhc2NBwGq7i6E6F/mTUT9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753104;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=uz82eWfEOPBBK4upwgy0A4Uz2+Wrb8e2dCBH3YeSfTs=;
	b=bRS3iz2t4pDy5b7icLWkgnQoFcYlCDOnFZX6RwcGZhey9zS8r9ChpNrM3+5/qOga5v9V
	 d7h99cBWO/9pvvh0Yw5SoBFycY20+u95d8JsddVtTP1PD+Bdl/GVo5/KvqJOGG5NgyhzG
	 +8XKW/OguPgXoKQXrzgUagd/vb9sma5xb466gThR834hK4znvTEYiZUKrNwBHe/lp4w/z
	 /pCQpgha0puo6+QUfPz0KvQvG3dWvYyMIvM6ZyhNYtDmcL8tA0MYl+CRUWECWMaAOTTYt
	 h7/OcimbkmI0H/eQEmWW1Fpe3IttBrVRZTVC/PyqwettXXor13HXiqGW0GTiOVT2t0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=CtF6KIOg;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFA5606A333
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 18:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFA5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=CtF6KIOg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796753100; bh=T+jkK+2H0zPpDBXIK7yiIeYAZGYDDxBIBYvZzAjDl48=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CtF6KIOge4D651D5o33c9B72WrXd6Z26PoB3FiLtASh1ICKhU0Dz6ui3kb1M7VCm+
	 nOpwJvYCID0uqoRTl2vcMyZ7MZESN2nretyAbrjDl8vVUeW9z45vf/OI0LnMM0ykin
	 +3AgkoqrnwYW4NnP6P33urKwK3QxIT3zXq79QxFLY3qzFgn0NzmqQSfNe+oXeiWyNQ
	 h53KYVRFAP4kZXdp6CCdh/nx8zTz9sDftgJ6YwI9HhJJeO1q5IHU3xIDCV3XVswIeF
	 JEsDx9uzEWCE0HzVPi8FUSumN+j1UK6/bAb0Xj+KKZnpzDu39ggZzkak4CGkdcA7lX
	 XldXU+RwtM66w==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Tue, 08 Dec 2026 19:05:00 +0100
Subject: [PATCH bpf-next v7 5/6] selftests/bpf: Explicitly disable token in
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
Message-Id: <20261208-bpf-relax-get-next-id-v7-5-92919eb64f08@toke.dk>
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

Now that we changed the behaviour of libbpf to automatically load the
token fd when setting an attach target, we can no longer rely on the
absence of bpf_object__prepare() preventing the token from being
present. Instead, explicitly disable the token by setting token_path to
and empty string in the token/obj_priv_freplace_prog_fail test.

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

