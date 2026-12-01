Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096724;
	b=wYx9hkoyKdAFBDx/XTWPrw3BaVTVoS7NdCEvCpLcjln+I2IphGrTCzyOsc3vcg3+w7vI
	 tzUQ+QgYSUGBP8RqbhEvLzqh3V2y5kQBIp9ccrjVzjJvg85TQ6j9WpTY4wsaoqE7BN64P
	 A9Av1eviFyi0B/A+wjUAtU0mNoZv3QE3lfHrBpc7mZkKsH3TEMDXsZUouiirG0qaCB9k6
	 mSnQMeIUGY+pR3hFVjmx6YHD+rCk8Su4qwvHSEWFpB57ePMU5sHJGcrkxY6XVaiG8RDae
	 s4AVz/STa9XwGYunOp1TGWW0Xg7TEV0nKsdkmrdUTK4ApJL9FII8BokrUoIkHMLITHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096724;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MtwpdxBF1ExNsba9x4LXsrkH8UFlNRZ7/IqaA9Xkbvw=;
	b=F/WvOuB18hWNd6K0hus1MOre3qEya5T3dbA40U1m1Tut6rq9QiZbzh+C68rZSjUOH+tS
	 iS82kJRR3v7PjzcYfYEiGUE3N7GY6Q1fz9eUDTLCY+/WQczNq0sXC+SSfaM1Anf5ZEfNm
	 8Ra7KHhGDoo8UnaDbYD8Maqi+R8sqbIDbDp4AK83xYLoGKxgGGkNJFf1rg6KjokO1jC44
	 En1dks+Hs84vKok8c8I1UN2z4VVlFSArhIh/U3sghHGDylLImRQLgtheYRsewZYnw1SL7
	 BRIT2l0YMaGIuUYkfzt2Y8OlUJ5nzDmmsPMxLwMhS7en15MO9u5aunwft+G8lzvWa1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vZC6tKol;
	arc=none smtp.remote-ip=95.215.58.152
Received: from mta1.migadu.com (out-152.mta1.migadu.com [95.215.58.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0F5606A339
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 03:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0F5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vZC6tKol
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MFkBsh+4YgAG/m2SsBinS6ZUkDc1nlC9B3csev8MOvk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796096720; v=1; x=1796701520;
 b=vZC6tKolBsvf7wvGc0cDqYuymcssW876IjObpExFBd7Kx0mCkxN1vzoqidFEwy/npJs/6pF4
 AU2fHPwuWSc24wJPw/7wH3to353A/St/MUMqHQQVfocc5JeXyqCHSscMsLEEyL6plwA/QGXpE4d
 W3TsCuChKa7HhvD5psatXUxw=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5f9d44a14c1160c5;
	Tue, 01 Dec 2026 03:45:20 +0000
X-Mizu-Trace-ID: 5f9d44a14c1160c5
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Cc: emil@etsalapatis.com,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	George Guo <guodongtai@kylinos.cn>
Subject: [PATCH bpf-next v2] selftests/bpf: Use unsigned loop counter in test_buddy_alloc_free
Date: Mon, 30 Nov 2026 19:44:59 -0800
Message-ID: <20261201034459.20785-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: George Guo <guodongtai@kylinos.cn>

test_buddy_alloc_free() picks an allocation size with
alloc_free_sizes[(i * 5) % 8], where i is a signed int. That is a
signed remainder, and building the BPF selftests with clang 19 fails:

  test_buddy.bpf.c:109:54: error: unsupported signed division, please convert to unsigned div/mod.

i only counts up from zero, so make it a u32, like the loop counter in
test_buddy_alloc_multiple() and the u32 zero it starts from. The
remainder becomes unsigned and the selected sizes are unchanged.

Fixes: b1487dc1b181 ("selftests/bpf: Add selftests for libarena buddy allocator")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
v1 was patch 1/5 of "selftests/bpf: Enable private stack, large stack
and arena tests for LoongArch":
https://lore.kernel.org/bpf/20261126055355.9967-2-dongtai.guo@linux.dev/

Changes in v2:
- Send it on its own. The fix does not depend on LoongArch, while the
  rest of that series waits for the LoongArch JIT changes.
- Fix the line number in the quoted error (109, not 80).
- Reword the commit message.

 .../testing/selftests/bpf/libarena/selftests/test_buddy.bpf.c  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/libarena/selftests/test_buddy.bpf.c b/tools/testing/selftests/bpf/libarena/selftests/test_buddy.bpf.c
index 886a09019566..00f1efe931af 100644
--- a/tools/testing/selftests/bpf/libarena/selftests/test_buddy.bpf.c
+++ b/tools/testing/selftests/bpf/libarena/selftests/test_buddy.bpf.c
@@ -99,7 +99,8 @@ __weak int test_buddy_alloc_free(void)
 {
 	const int iters = 800;
 	void __arena *mem;
-	int ret, i;
+	int ret;
+	u32 i;
 
 	ret = buddy_init(&buddy);
 	if (ret)

base-commit: 0dbb0bea76960c41194677d39da65cdfd9f813ad
-- 
2.53.0

