Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025549;
	b=sUDdnOMgnp0svOnq4qTrM3KYMVZdGhydFXpsa75bNwmJDjuzTOpVHxrxQD3F7DuZDFZD
	 NIqA5dXROypOxtGa4me+Ior689i/1fZu+j5n36etsRnx3jGt64aabohDAEhzA6wMBamv2
	 7XtAGeCU1dIzNeB8aPLunEaKW4URh/flISTcBkQcd9G9Ks6IOkv4KtcQ3emzyx0DKC3vg
	 aIkxYuyqXKM9CmrCvZxI+mlZfECK5l1+0VsLBzgECetR6WgGfxMdyAov6WEZl4+hyX8Ti
	 zgrLFOcAK6GVrA862y6XRL2xC0LEbyGt6fEiwdmh1xq83GWWMFjQPlmpKD/NqNgXRSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025549;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=f/mwMvJ1cmtpqKrY9Zk7jf6+FUlp7Bc6qCPmAMIJhXo=;
	b=A/s7v+WbqQWF16QC2xDCsU7L088m309mCdXJ13XCCsiMDuY2x5jufEDvUV3Y99ADxEgH
	 q/CqYvOqHYgpNfbYP7QLBqBQna7cQduMGK5e1iIlcTMtwNvM65GbNEh8o7HS51q1NdOMY
	 jdeXWH1P7HxzMwSrhwCwEs5csodW7ayn4vvsTuUa2NbQHl55SmydvHCE0LjiVNiy1YAOW
	 vWTnUDD76c+AR8q00ELDgveGLlWkP3iLuSp1eQzNJ6YBVkzeOXjvEOxyoNHTXDfSOTiux
	 5PKbXeIlCxOZZ/5b+6nLEXQVRU1ovYYvZxK8XNexhNP6uuP49z12Ztn0bygEJQ5YJtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="e/mS/23K";
	arc=none smtp.remote-ip=95.215.58.25
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6E7606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e/mS/23K
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3ZopICf6g5RUEIRlwDA6m+l2lzsEoAoqRu7LLOu8RKM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797025545; v=1; x=1797630345;
 b=e/mS/23Ki5hcCmQImcih9G26myj1u8xMDjPUMDamPsFVE54NJg5k+VlZHAFaFUe0HnAL2QC7
 7dRCmTwSNNQENtLZazap/z13Ix+2Sejn1J3i3KDxPsw+cTMZLVQW+6ov4CRjSYMP/6/s+OrPPlg
 vpwFUSzooFr61WbkKMhZWzTc=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 088ca5e86d901910;
	Fri, 11 Dec 2026 21:45:45 +0000
X-Mizu-Trace-ID: 088ca5e86d901910
X-Migadu-Flow: FLOW_OUT
From: Yonghong Song <yonghong.song@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	kernel-team@fb.com,
	Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next] selftests/bpf: Fix arena_htab segfault when the program fails
Date: Fri, 11 Dec 2026 13:45:37 -0800
Message-ID: <20261211214537.41110-1-yonghong.song@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When the program of arena_htab fails, test_progs crashes:

  test_arena_htab_llvm:PASS:arena_htab__open_and_load 0 nsec
  test_arena_htab_llvm:PASS:ret 0 nsec
  test_arena_htab_llvm:FAIL:retval unexpected error: 4294967171 (errno 95)
  #7/1     arena_htab/arena_htab_llvm:FAIL
  #7       arena_htab:FAIL
  Caught signal #11!
  Stack trace:
  ./test_progs(crash_handler+0x1f)[0x559d940cd13f]
  /usr/lib/libc.so.6(+0x3e710)[0x7f40b878b710]
  ./test_progs(+0x546e4)[0x559d93b156e4]
  ./test_progs(+0x540d5)[0x559d93b150d5]
  ./test_progs(serial_test_arena_htab+0x1b)[0x559d93b14c9b]
  ...
  Segmentation fault (core dumped)

Both subtests check the return value of bpf_prog_test_run_opts() and
the retval of the program, but go on either way and walk the hash
table at htab_for_user. The program sets htab_for_user only at its
end, so after a failure it is still NULL, and test_arena_htab_common()
dereferences it.

Here the program fails because the kernel cancels it. Since
commit 16a4ef70ff73 ("bpf: Cancel the program when the time of its own may_goto is up"),
a program whose may_goto runs out of its 250ms is cancelled instead of
leaving the loop, and a cancelled syscall program returns -ECANCELED,
the 4294967171 above. The first loop of arena_htab inserts 100000
elements into an arena that is full after about 9000, and each failed
insert still allocates and frees a page in bpf_arena_alloc_pages().
The program runs for about 30ms normally and for about 160ms on a
kernel with lock debugging (LOCKDEP, PROVE_LOCKING, LOCK_STAT and
others). On a busy host it can then take longer than 250ms and be
cancelled.

Skip the walk when the run or the retval fails. The subtests then
report the failure, and test_progs goes on with the other tests:

  test_arena_htab_llvm:PASS:arena_htab__open_and_load 0 nsec
  test_arena_htab_llvm:PASS:ret 0 nsec
  test_arena_htab_llvm:FAIL:retval unexpected error: 4294967171 (errno 95)
  #7/1     arena_htab/arena_htab_llvm:FAIL
  test_arena_htab_asm:PASS:arena_htab_asm__open_and_load 0 nsec
  test_arena_htab_asm:PASS:ret 0 nsec
  test_arena_htab_asm:FAIL:retval unexpected error: 4294967171 (errno 95)
  #7/2     arena_htab/arena_htab_asm:FAIL

Signed-off-by: Yonghong Song <yonghong.song@linux.dev>
---
 tools/testing/selftests/bpf/prog_tests/arena_htab.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/arena_htab.c b/tools/testing/selftests/bpf/prog_tests/arena_htab.c
index 91ccf0402980..c8f92f1152ab 100644
--- a/tools/testing/selftests/bpf/prog_tests/arena_htab.c
+++ b/tools/testing/selftests/bpf/prog_tests/arena_htab.c
@@ -49,8 +49,8 @@ static void test_arena_htab_llvm(void)
 
 	/* bpf prog will allocate more pages */
 	ret = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.arena_htab_llvm), &opts);
-	ASSERT_OK(ret, "ret");
-	ASSERT_OK(opts.retval, "retval");
+	if (!ASSERT_OK(ret, "ret") || !ASSERT_OK(opts.retval, "retval"))
+		goto out;
 	if (skel->bss->skip) {
 		printf("%s:SKIP:compiler doesn't support arena_cast\n", __func__);
 		test__skip();
@@ -74,10 +74,11 @@ static void test_arena_htab_asm(void)
 		return;
 
 	ret = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.arena_htab_asm), &opts);
-	ASSERT_OK(ret, "ret");
-	ASSERT_OK(opts.retval, "retval");
+	if (!ASSERT_OK(ret, "ret") || !ASSERT_OK(opts.retval, "retval"))
+		goto out;
 	htab = skel->bss->htab_for_user;
 	test_arena_htab_common(htab);
+out:
 	arena_htab_asm__destroy(skel);
 }
 
-- 
2.53.1-Meta

