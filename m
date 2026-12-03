Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315492;
	b=RpqXVPUIJCsMyc+2cU8yGlEFyMBUJOFLVGfiOXYy88TV4eMTp47seCD++EMDs1b3LSAy
	 2MdFERQgWmGKIYUG3AB32QZfbszYuS/Cnfbku/sUq0TtJx6gX63b6T0PPcQZyyWM5Af9s
	 AmLuSyJev+/wosKYAVe3XKt7k2v78X4MoBzOafiA8wgaJOt1Jl5YY3dChxW2rh7UJ4KtY
	 u5Qb7wurZrEICT0afwlYbKO33B9G7YM9ue19x2osNSEwCdxgKeGiT+N32W10l/Ey5G4lg
	 /QKS1CNTPTsWFp0dfY3vh6c+T65oTUH+Vuz54ti0vST784ak974i/2qMVGrLJNt+DkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315492;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yMRdL9tm7gpb6gK99CXAhXfNXjDXMPxEl92To6bQ7m8=;
	b=c9HIYvMAdWBCWARvdj+O3pixDzGIfYp0uGGtFU/4kajx5mmJbpkaESd2hHTkTFkTIdO9
	 TzvYofw2fZuz8xB82xYKRvf76SdbDH10/t9x/Q6R8SN1CrF5Iipq4kKV4AAXziOW3i5JA
	 lTVp884kwMLSCSriks8L3TtFgX/c/1zI3lsUu96FfMBoDlgYGVWVPjmFtfk7ekfkuacBX
	 SlCwTW2BDMK64vtHIA4LtUyRu9oCz5ZAaoXBsdroEtPqO9X/6tchAVWAc+XlcjWm8dTia
	 tJfHOld+ZBrPiYuk2nWIJA01jOXtVkyecplhTyIPcFABy+YJs7oZRjOB3GnIQSsF9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaNTSqRu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F950606A68A;
	Thu,  3 Dec 2026 16:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaNTSqRu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76A411F0089C;
	Thu,  3 Dec 2026 16:31:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315492;
	bh=yMRdL9tm7gpb6gK99CXAhXfNXjDXMPxEl92To6bQ7m8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aaNTSqRuUy8+CsSZXrs/Ksxn4Fmf7ZVFciT4YN83eQOb6UJC+tbchoZVtQHUcSIO3
	 9D0t/IBNlb4ICwbKcGvuZPQMjuhONOE8oNHTcRvgqGnvCrk1qEujNTVFgRf7IfK6EP
	 F5f0wqFD0O0HLhV+bCV3axxlaH0Vy/XrLXbK6DVdJDes0XBbf8m22uI2FlIARMqcws
	 /pMNo2/xI8T7Bm+FscEitMDd7Hfa6BYykivvT2mihxnS9lHZAVstDQNoxfOpgZWLKN
	 inJnnP1E8Awy3AL3foGaxJmdK1QAQo0Qst7NLqAquFxAgOE3EsDxJYAdKoKLArDJ0d
	 tgYIkeHpBd6BQ==
From: Chris Mason <mason@kernel.org>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: akpm@linux-foundation.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	linux-kernel@vger.kernel.org,
	mason@kernel.org
Subject: [PATCH bpf 1/4] lib/buildid: check FMODE_READ before __kernel_read()
Date: Thu,  3 Dec 2026 11:31:23 -0500
Message-ID: <20261203163126.48697-2-mason@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203163126.48697-1-mason@kernel.org>
References: <20261203163126.48697-1-mason@kernel.org>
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

freader_fetch() hits the WARN_ON_ONCE() in __kernel_read() if a sleepable
program reads a file dynptr whose file is not open for reading.

__kernel_read() expects its caller to check FMODE_READ: without the flag
it warns and returns -EINVAL. The sleepable branch of freader_fetch()
passes r->file to it and doesn't check f_mode. Neither does
bpf_dynptr_from_file(), which sets up a freader for any file the program
passes in.

The fix used here is to check FMODE_READ in freader_fetch() and fail the
fetch.

Fixes: 777a8560fd29 ("lib/buildid: use __kernel_read() for sleepable context")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 lib/buildid.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/buildid.c b/lib/buildid.c
index 995a327f46ae7..1331d29b15d16 100644
--- a/lib/buildid.c
+++ b/lib/buildid.c
@@ -101,6 +101,12 @@ const void *freader_fetch(struct freader *r, loff_t file_off, size_t sz)
 	if (r->may_fault) {
 		ssize_t ret;
 
+		/* __kernel_read() warns if the file is not open for reading */
+		if (!(r->file->f_mode & FMODE_READ)) {
+			r->err = -EINVAL;
+			return NULL;
+		}
+
 		ret = __kernel_read(r->file, r->buf, sz, &file_off);
 		if (ret != sz) {
 			r->err = (ret < 0) ? ret : -EIO;
-- 
2.55.0

