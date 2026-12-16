Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797381268;
	b=r62pG4kxPfz2SPSXyxNPdVY3ZGFM3urbfFGHsmzaQgjdx2Om0Sd1pIzselsIl20Njm2n
	 6a8WSLBAwsy/rB5rBXWS0lVZ7B1lws3MWKd07Z5GFBxIB6ik9K3DzC30BjRNikbD6GMhl
	 6Sv7sgdi0H4ScMWm8kBP4XJ9/CygQMF6srWHTl1PuA2YntJvuguqb3ogIqckUOZvr6SkF
	 BXtDOX4UJ6wRniN19EkNHeiVAIi+OZVE0Nf92YrZ2eHaZ4xqDO2d5WpLpNV4AydWKJbCk
	 E38m12wRIG+G3sYicvuLiGDb0HNDibhMOMonEItdT6dCCrW8XdrSBwqYAUesQeASDNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381268;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8DdUgFECSVO9QfQ4575JZQLThzPGSm16P0/Y4Z0ikpY=;
	b=PCKhliiD+/dpTsiV5qjhrUpc8XaKcSrsG2gtPS3ckDbw38KP40rKUaFMVB+nDLn3vRzk
	 dtmb4EenAakaLWBgMauIQHZLLSDbH5ho+hH6LiEcWt3+OHNXkRkFfASKydAIQ8Oi9uY5+
	 wYBaR8VDmK0mSdA/l9ACWKxNzYjaFLpxTfM27GkF5tDimzWx1pvXe9A+68UssjXvNO9Pd
	 FGNSBMxRTyYNNtt8COJPCI6YoNrglTeIn5SWKcxegWUHbA8C9VenENg4C7kqEFUud0paT
	 tb3rJhZL7pYzmcVMDmKzNHdLP++Wc+WLuLB0CJ9AytJQMWvM/myFx4GaJLzQTx+G08w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5HZqzVs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFE5606A334;
	Wed, 16 Dec 2026 00:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5HZqzVs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797381268;
	b=wUpAc2iw4s341cg69XEed7ApxVaXd6iT8E/r529/i25WpO9VrZZMXrmLxXIybFaFT7S/
	 gwfyziBcRDNosoqG4hLK68SdOh3YwFxCZN0HYCPoL/ET5ZD8S7+BiTstlSqmr+l7tr4LB
	 KZeRKVhDb6AQA2xm7eK/CXnsVRzkzFOC7UHz0lbvmfKXBK80AOj0LL484GrW6sda3RnmR
	 Gy6x7ikRWF/JfpmzTyvYm6lvGpTnyIKdspIOzOjTm2YbZ2IqKorXdfjsY0FqJn+K2qvKa
	 Ys1boJKQMj3sYrSP2wezJ+wqLM6DgaJnuPBOP4iEujejMr3KLwZQyIQKM8FwQOKatTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797381268;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8DdUgFECSVO9QfQ4575JZQLThzPGSm16P0/Y4Z0ikpY=;
	b=b2BQiLJ+HqQ9BLhR4YoNxM7nPa3ADm+vG5bo4G4M+7MCagRdDr03NNbqc2uJBCIdZpBk
	 GvxMCof7C0ZsphehIJ1TJniaMofs5MzrtezB1g5xEN0mHJghAZoz5dD0RY30WflaRolEQ
	 jx3vaCfg+Zy7wcc/RvIUQUg+0ibnpqDBmZ7bB6h75HAEE+q3vlJxAOYYXQjtjgUnchVQK
	 c8Wlix3IN5rlKrWRsN7R8lFe7lIUv5vJMJVUoYfdpff7/aWNyFqJYu1zMCqXip1JoU1AK
	 S4v5KE37AaEXMDmA/jdqkC3ioxbv4+IH2b2rm5B8mqS++7mbTBiNHDfu0iz1S1PN6Ng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E930B1F01568;
	Wed, 16 Dec 2026 00:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381268;
	bh=8DdUgFECSVO9QfQ4575JZQLThzPGSm16P0/Y4Z0ikpY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C5HZqzVsJG4kA90CIL924PUPC0i3QcUBrQR/7ixuY+/53STlM8LoyeyLqjdZLkSiY
	 dQLLgGtMnErI4lY8v8FxA2NDBpjX27nPezW0VNumgFoNtkoVs4yXtBwB43zPCA9RV2
	 NxsqscLbolgsCxWur+OOLw+W+ASBrg+F7749f2WRy878thijrvQgRekwEh0/iYwJXe
	 CODAAvFMVTKfTLJwLx05qSrAcCmLI3eB4+6oDuxVzpk9SiV2zUsAshviUsCWC5Nkh7
	 RsQe8bPhwaEJTr2Xs+TZlEY4ZjtxNHKYe4mwj/4qhu5YsRC5pES9X8YAnt2RkGWuZ0
	 6R6ErAZJ8rRXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 758775440D;
	Wed, 16 Dec 2026 00:34:27 +0000 (UTC)
From: John Earle via B4 Relay <devnull+John.Earle.Blackchamber.io@kernel.org>
Date: Tue, 15 Dec 2026 19:34:20 -0500
Subject: [PATCH bpf 3/3] selftests/bpf: Test btf__relocate() with non-split
 BTF and split base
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
Message-Id: <20261215-btf-relocate-split-base-v1-3-5d742a416c02@Blackchamber.io>
References: <20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io>
In-Reply-To: <20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io>
To: Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, Shuah Khan <shuah@kernel.org>
Cc: Alan Maguire <alan.maguire@oracle.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, John Earle <John.Earle@Blackchamber.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797381266; l=4013;
 i=John.Earle@Blackchamber.io; s=20261216; h=from:subject:message-id;
 bh=Pf3WR2g2sj3sG63ZcdCaa0OMMxOX1apYfyLUgc4QvXY=;
 b=2gLYaNq6BGjZjcPNwcFcxJhB8aT0yHAN09JalGZ2YcR2PYc+1g776hHwvPX2rrdodMkqH8doH
 7TT2S2IvzRpDIRCvMXxfOn+idBbYWJayWj718uzxjGV+HUrJGy8S+e2
X-Developer-Key: i=John.Earle@Blackchamber.io; a=ed25519;
 pk=8/3O4pRk65ivk41y2BSa1u9/x8MvMcsIZaktS2alN9c=
X-Endpoint-Received: by B4 Relay for John.Earle@Blackchamber.io/20261216
 with auth_id=1894
X-Original-From: John Earle <John.Earle@Blackchamber.io>
Reply-To: John.Earle@Blackchamber.io
Content-Transfer-Encoding: 7bit

From: John Earle <John.Earle@Blackchamber.io>

Add two btf_distill subtests:

- relocate_non_split_err: btf__relocate() on non-split BTF returns
  -EINVAL instead of dereferencing a NULL distilled base.
- distilled_base_split_base_err: relocating distilled split BTF against
  base BTF that is itself split returns -EINVAL. The split base's own
  base carries a long name, so before the fix its name offsets index
  past the end of base_name_cnt[].

Signed-off-by: John Earle <John.Earle@Blackchamber.io>
---
 .../testing/selftests/bpf/prog_tests/btf_distill.c | 74 ++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/btf_distill.c b/tools/testing/selftests/bpf/prog_tests/btf_distill.c
index f0900b47f..b0e66d6bd 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_distill.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_distill.c
@@ -775,6 +775,76 @@ static void test_distilled_loc(void)
 	btf__free(btf1);
 }
 
+/* btf__relocate() takes split BTF; non-split BTF has no distilled base and
+ * must be rejected.
+ */
+static void test_relocate_non_split_err(void)
+{
+	struct btf *btf1 = NULL, *btf2 = NULL;
+
+	btf1 = btf__new_empty();
+	if (!ASSERT_OK_PTR(btf1, "empty_main_btf"))
+		return;
+	btf__add_int(btf1, "int", 4, BTF_INT_SIGNED);   /* [1] int */
+	btf2 = btf__new_empty();
+	if (!ASSERT_OK_PTR(btf2, "empty_reloc_btf"))
+		goto cleanup;
+	btf__add_int(btf2, "int", 4, BTF_INT_SIGNED);   /* [1] int */
+	ASSERT_EQ(btf__relocate(btf1, btf2), -EINVAL, "relocate_non_split");
+cleanup:
+	btf__free(btf2);
+	btf__free(btf1);
+}
+
+/* Relocation against base BTF that is itself split must be rejected. The
+ * long name in the split base's own base puts the split base's name offsets
+ * beyond its own string section.
+ */
+static void test_distilled_base_split_base_err(void)
+{
+	struct btf *btf1 = NULL, *btf2 = NULL, *btf3 = NULL, *btf4 = NULL;
+	struct btf *btf5 = NULL, *btf6 = NULL;
+
+	btf1 = btf__new_empty();
+	if (!ASSERT_OK_PTR(btf1, "empty_main_btf"))
+		return;
+	btf__add_int(btf1, "int", 4, BTF_INT_SIGNED);   /* [1] int */
+	btf__add_struct(btf1, "s1", 4);                 /* [2] struct s1 { */
+	btf__add_field(btf1, "f1", 1, 0, 0);            /*      int f1; } */
+	btf2 = btf__new_empty_split(btf1);
+	if (!ASSERT_OK_PTR(btf2, "empty_split_btf"))
+		goto cleanup;
+	btf__add_ptr(btf2, 2);                          /* [3] ptr to struct s1 */
+	if (!ASSERT_EQ(0, btf__distill_base(btf2, &btf3, &btf4),
+		       "distilled_base") ||
+	    !ASSERT_OK_PTR(btf3, "distilled_base") ||
+	    !ASSERT_OK_PTR(btf4, "distilled_split"))
+		goto cleanup;
+
+	btf5 = btf__new_empty();
+	if (!ASSERT_OK_PTR(btf5, "empty_reloc_btf"))
+		goto cleanup;
+	btf__add_int(btf5, "int", 4, BTF_INT_SIGNED);   /* [1] int */
+	btf__add_struct(btf5, "s1", 4);                 /* [2] struct s1 { */
+	btf__add_field(btf5, "f1", 1, 0, 0);            /*      int f1; } */
+	btf__add_struct(btf5, "a_long_struct_name_in_the_base_of_the_base", 4);
+	btf__add_field(btf5, "f1", 1, 0, 0);            /* [3] */
+	btf6 = btf__new_empty_split(btf5);
+	if (!ASSERT_OK_PTR(btf6, "empty_reloc_split_btf"))
+		goto cleanup;
+	btf__add_struct(btf6, "m", 4);                  /* [4] struct m { */
+	btf__add_field(btf6, "f1", 1, 0, 0);            /*      int f1; } */
+	ASSERT_EQ(btf__relocate(btf4, btf6), -EINVAL, "relocate_split_base");
+
+cleanup:
+	btf__free(btf6);
+	btf__free(btf5);
+	btf__free(btf4);
+	btf__free(btf3);
+	btf__free(btf2);
+	btf__free(btf1);
+}
+
 void test_btf_distill(void)
 {
 	if (test__start_subtest("distilled_base"))
@@ -795,4 +865,8 @@ void test_btf_distill(void)
 		test_distilled_endianness();
 	if (test__start_subtest("distilled_loc"))
 		test_distilled_loc();
+	if (test__start_subtest("relocate_non_split_err"))
+		test_relocate_non_split_err();
+	if (test__start_subtest("distilled_base_split_base_err"))
+		test_distilled_base_split_base_err();
 }

-- 
Git-157)


