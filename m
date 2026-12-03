Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315494;
	b=fcinyNv3B9aBWrLjr7byRoOtrtiGjFfqJgVbI3MijFY3t8p5vbettz/p2ktGqM2KgqCF
	 maKwe72aKLwPlAqi+rta4oELoHlTnLBTORECei6ybLTSnJhPuEzYb9ESbWtbSPAFFzXrw
	 IJKqhRtKaVPpHSt0dVLllJ23UfjCnT91Y+Nzp/7AfjeuuY9o1mkrcr0WnT/a/VpykH0YK
	 I2r5YQ1E+j3/c2K0NcspFYKjP5pEq4b6VxrNKpjb5Xba/JIOd3RHDFpAn2y927S4ZcFUI
	 gQwDOM0kFi9SfpvHEmZwOHoQNrhLxsCkxcJHUxqzuEXhD1xlMYqPOlhwCvp5Ufd8TDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3izD6IyQWYzo3sHB3zXOmmhC0NcSQ1bIruron54K4mw=;
	b=tO9KP5s0bPL+TAtCJ2N6U022MOHx0e9cCRVLpJspMX72FQ4ZfgWQC0+7HteW3/LpsUj9
	 Q8DXrLJ4zWS7dFoeJhvQSHB9J0NN7ZQK8hBE0uNpP1v89XIOpZ2U9VnTpAtkE7aHmaPzA
	 OgQ3nKOn4a8v9wMk5nUiJqAy6CQlX+ltgvU1eaGC/nm1gD6h0jKQd7q3kgEyhslgARMJG
	 NFhyavHNz/wsoVkKZ847o1yjPHbcJbAmLzNUfJ877/RxFogcKKrzJMtShk3QaJYGB99Az
	 SRnbaOfQ9EZd2PeR2obYE+rbVCVHR5+qmUii2d0OEGmt1rA2tcYX0hGg+pf2hLVYdVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U89c3mAI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55184606A32C;
	Thu,  3 Dec 2026 16:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U89c3mAI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725EA1F00896;
	Thu,  3 Dec 2026 16:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315494;
	bh=3izD6IyQWYzo3sHB3zXOmmhC0NcSQ1bIruron54K4mw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U89c3mAImL6B7EsNs4RLxphTznbESRurO2/pPEq8+G7lGsuBLFRooq1QF1M+eP90a
	 5D2I42xJslJH1Dx6zEm/UJP1Qad1vu3oaQ+KJoxQCHLQDoMFxxhjZhtJuaVaDCGrFF
	 B/v1VOWPf6+mHuH7jOQMH8p8ijzW56B/m0k6BFJmgHB48Hgvu17wCP7b/R7yq+t3m/
	 xWwk6qML8IJUKV9fYu0njSR6lkJRHcKrgwNvJAvdETh406z6tfD4mi0gkYxTg/5yW9
	 mgyvJZwcHyyzW8AJuC/YHbPZceC/Cn90kizfh3vI4mFKeY42Q8wQXwBpihK94n+6Yz
	 y634FH8yMYcTw==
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
Subject: [PATCH bpf 2/4] lib/buildid: check the offset before __kernel_read()
Date: Thu,  3 Dec 2026 11:31:24 -0500
Message-ID: <20261203163126.48697-3-mason@kernel.org>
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

sysfs overflows the kernfs read buffer when a file dynptr reads a binary
attribute at a negative offset.

__kernel_read() skips rw_verify_area(), so its caller has to reject a
negative offset, and the sleepable branch of freader_fetch() doesn't. A
file dynptr has a size of U64_MAX, so an offset of 2^63 or more can pass
its bounds check. sysfs then grows count past the buffer that kernfs
allocated:

    kernfs_file_read_iter()
      buf = kmalloc(8)
      sysfs_kf_bin_read()          pos = -16, count = 8, size = 84
        pos >= size                signed, false
        pos + count > size         unsigned, true
        count = size - pos         100
        sysfs_bin_attr_simple_read()
          memcpy(buf, attr->private + off, count)

The fix used here is to check the offset in the sleepable branch, as
rw_verify_area() does.

Fixes: 777a8560fd29 ("lib/buildid: use __kernel_read() for sleepable context")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 lib/buildid.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/buildid.c b/lib/buildid.c
index 1331d29b15d16..22bbac1ee02f4 100644
--- a/lib/buildid.c
+++ b/lib/buildid.c
@@ -107,6 +107,12 @@ const void *freader_fetch(struct freader *r, loff_t file_off, size_t sz)
 			return NULL;
 		}
 
+		/* __kernel_read() skips the offset checks of rw_verify_area() */
+		if (file_off < 0 || (loff_t)(file_off + sz) < 0) {
+			r->err = -EINVAL;
+			return NULL;
+		}
+
 		ret = __kernel_read(r->file, r->buf, sz, &file_off);
 		if (ret != sz) {
 			r->err = (ret < 0) ? ret : -EIO;
-- 
2.55.0

