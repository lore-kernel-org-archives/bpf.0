Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064215;
	b=p6rRQEY5X07Tq5mkpj8xQLIq2CMw2CR3UVtKCS6Fm9Cqx0hxGk4L3UyFJu0r6FXqKXOn
	 /s9mkPIdXkVLGlIE/R9FseiRXYvfmS+p/iran7ww1RrMFYPZkr3gwDo0r6gogq6/zHiJW
	 orwAoHr3kSEC2sxhJthYpuSP5y8nt+wpGTJKyciBssRr94xiyI2OapGjn9D2hSlZ7E17s
	 bG2s7HuEt6a3zVTly6Po1v6VM/kCcz0l128h55G+T8Md31pYii/am2viE12sDj4H4mxFY
	 1Znb8R/0ZpOH4IUCEQtgUjMS1dPlPtfLgmOrceLchQbJVeC+44RpSVUkQbQuKPme9cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064215;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XTXZmTRmd5crpFwx3z6K44tUPX84aIGJqjSCMfOiKlQ=;
	b=klC0SbX6tldKNpl4X+y+itMODkpq//zWvle0SrGXVwzfzp88Y0QPHrDgszyqJQWMXe1+
	 WkAREjMGUJtcdiNqwPOnm6j0+KxiFZVLBZRgE2W6xrNP3niXF4KmQ3t+PPPP0C3OdTWVX
	 FTHS//1plZX+sbmlw7GFPUOvIrPZuhMVvqbB4CL8xWOmR0hJ5ljT8xngyXNhhGCABid73
	 1ijAneSGU+dTVxdGyDZ1o6wxWfd+hGIQalakqVwvhobywcCrkrctWy54GbRDi6EjkOd1B
	 Kqnd5ENJ2HvxXX9ejTztxIxrpDVpyHxFjh3qB8ynYDEiblNAF3X09xIoR9WMuNg/g3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sqilzdrB;
	arc=none smtp.remote-ip=91.218.175.101
Received: from out-101.mta0.migadu.com (out-101.mta0.migadu.com [91.218.175.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0099606A333
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 22:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0099606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sqilzdrB
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DxN9aZyCcrFFV9MDhteJqASsGBFtmflkFsPbbNmy0kk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798064212; v=1; x=1798669012;
 b=sqilzdrB+Y5uNCwcIIBw7jOXh4BSqxvs7DGhPiDIyJdpKYicyxijvuzByQvwWtSI01sUOBVx
 8m/hnPT8nocglVAUYPY8pPrW5E8vPnTnj7G81I/t+bONFiePGZimvCCvMUogv9EZm4dOBErf7Ms
 UHLjSPLjcWU4nFqXv/X95+L0=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 96055b0e738857c3;
	Wed, 23 Dec 2026 22:16:52 +0000
X-Mizu-Trace-ID: 96055b0e738857c3
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf v2 1/2] selftests/bpf: Stop the arena_htab inserts when the arena is full
Date: Wed, 23 Dec 2026 14:16:34 -0800
Message-ID: <20261223221635.551202-2-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223221635.551202-1-vineet.gupta@linux.dev>
References: <20261223221635.551202-1-vineet.gupta@linux.dev>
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

arena_htab fails intermittently in BPF CI:

  test_arena_htab_llvm:FAIL:retval unexpected error: 4294967171 (errno 95)

plain_c_arena_htab has the same loop and fails the same way.

Since commit 16a4ef70ff73 ("bpf: Cancel the program when the time of its
own may_goto is up"), the kernel cancels a program when its may_goto
runs out of time. may_goto reads the clock once every 65,535
executions. The first read records the start time, and a later read
cancels the program after about 256ms. A cancelled syscall program
returns -ECANCELED, the 4294967171 above.

The first loop of the program inserts 100,000 elements into an arena
of 100 pages. With 4K pages, the arena is full after about 9,000
elements. The loop ignores the failed inserts and runs the remaining
91,000 iterations. Each one walks its bucket, which executes may_goto
about 10 times, and calls bpf_arena_alloc_pages(), which fails. With
PROVE_LOCKING the program runs for about 140ms, most of it in these
calls. On a loaded host it runs for more than 256ms and is cancelled.

Avoid the cancellation in the first loop by:

- Capping it at 15,000 iterations.
- Breaking out of it when an insert fails.

The arena grows with the page size of the kernel. With 64K pages no
insert fails, but 100,000 inserts still read the clock 5 times, and
only the short run time keeps the program from being cancelled. With
the cap, the loop reads the clock at most once. The first read only
records the start time, and the cap elides the later reads that can
cancel the program.

On x86_64 with PROVE_LOCKING and one busy loop per CPU, arena_htab
failed in 3 of 5 runs and plain_c_arena_htab in 1 of 5 runs. With the
fix, both passed in 5 of 5 runs. On arm64 with 64K pages, the clock
reads per program went from 5 to 0.

Fixes: 16a4ef70ff73 ("bpf: Cancel the program when the time of its own may_goto is up")
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
Changes in v2:
- Cap the first loop at 15,000 iterations. With 64K pages the arena
  does not fill, so the v1 break alone did not limit the clock reads
  (Sashiko).
- The message says where the time goes and covers 64K pages.
---
 tools/testing/selftests/bpf/progs/arena_htab.c        | 11 ++++++++---
 .../testing/selftests/bpf/progs/plain_c_arena_htab.c  | 11 ++++++++---
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/arena_htab.c b/tools/testing/selftests/bpf/progs/arena_htab.c
index 80cc14bb1c0f..60dce241cbd9 100644
--- a/tools/testing/selftests/bpf/progs/arena_htab.c
+++ b/tools/testing/selftests/bpf/progs/arena_htab.c
@@ -34,9 +34,14 @@ int arena_htab_llvm(void *ctx)
 	cast_kern(htab);
 	htab_init(htab);
 
-	/* first run. No old elems in the table */
-	for (i = zero; i < 100000 && can_loop; i++) {
-		htab_update_elem(htab, i, i);
+	/*
+	 * first run. No old elems in the table. With 4K pages the arena is
+	 * full before 15000 inserts. Stop when it is full, or at 15000 with
+	 * larger pages, so that the may_goto time does not run out.
+	 */
+	for (i = zero; i < 15000 && can_loop; i++) {
+		if (htab_update_elem(htab, i, i))
+			break;
 		arr[i] = i;
 	}
 
diff --git a/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c b/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
index 7122815667e9..bc265a6c651d 100644
--- a/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
+++ b/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
@@ -201,9 +201,14 @@ int arena_htab_llvm(void *ctx)
 	cast_kern(htab);
 	htab_init(htab);
 
-	/* first run. No old elems in the table */
-	for (i = 0; i < 100000; i++) {
-		htab_update_elem(htab, i, i);
+	/*
+	 * first run. No old elems in the table. With 4K pages the arena is
+	 * full before 15000 inserts. Stop when it is full, or at 15000 with
+	 * larger pages, so that the may_goto time does not run out.
+	 */
+	for (i = 0; i < 15000; i++) {
+		if (htab_update_elem(htab, i, i))
+			break;
 		arr[i] = i;
 	}
 
-- 
2.53.1-Meta

