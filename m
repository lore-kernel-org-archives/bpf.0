Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315496;
	b=v1uvYTRK6aRq+pVOBU44qAHJGhNa6JY3IODZspAygg1+gMagw8dZmj7MDx4GKr6Be4M5
	 77DjWXJElIbbIbVWkUIwW3jQKyg61zypk90K/rerQ/j28JkWnbYPlmVVRmweJty1dmcXa
	 vEoqX9QBKhTVDwnVJrQS+UmQ8MQ7wo90lE9RvXdDl+y9NpMvX5s1nwG8al3z9pc/GAbGs
	 glphQ727DZQlwcnWh6jSblYHaWIuGR32ii+QbDBkn7M201pqLS9UrUg2pDZHemcht3V7V
	 5AGcumWJ68cHk6a/I78V+n/8RYdg91rpcl4aJ3c16NywH/kpfVW1U9nF31OWs8cNZpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Jxlr/nL3PXcdxAscaveN9vySOm75FR6LfTxorpulJvM=;
	b=XvrJ9431JvjpHQYJKrgF2h8OhDAbkvqOWtVKYjgC9mKsxwXN0MFx66M6g07Y1ea/DsRp
	 /CuENtf4qV5E7NGHSlFG6gaInIa5w4cAkuaEQvgsIe5n2OdBU6VN2w/rkF6FHo46iHLd7
	 VBV40YZrfcq8HwbzaTSISVU+Ra2wkmZe0SFtiZCXTplRBjO6yDDzeSENOWSlm4B0W5bbK
	 VaEV3bLJzRpiqJYGkDmGHbP2p3nmrp+F/W/2ooTBQypyrCeQzWYKxn5SQKfjX1/XRHKJG
	 RMq1FguLphDXzef2WIu4ql+vMXcVFj0diUgqrqNzxg110vfQ3sMAq9TyqrF3kLtPR1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cd0iclJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59752606A337;
	Thu,  3 Dec 2026 16:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cd0iclJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785421F00898;
	Thu,  3 Dec 2026 16:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315496;
	bh=Jxlr/nL3PXcdxAscaveN9vySOm75FR6LfTxorpulJvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cd0iclJeF+d7QIpeFU2WXTFEbC6YUtPRw7MavvLupfDsg9P5jfdn6D99LtdAKAUyc
	 2ssdiTl5R5571iJutY9YymkyHbqH8udAwyf8ys+jrx8zbC1Uh6uSE0ei85JnvBVWPo
	 M+qp1jtUY89LZABJ2SE4h6oLNQYOAHQwfeIbWDIvJ43cdbxAOzcOOY/ysBLJLAj7S7
	 cXQzH1NDqLq0ysZwdaU8b2G9D/W81LTw2aG9q47Gw3oyP4CmPcg0yBoUdAdI5Fu9hT
	 IghTPx4GjaeLjdIINBx44tB2QwGryy5auzq7z+a3h2/6/M/Wr2RzMYjKLFcFdbDv+r
	 kAJgidA+4bhGQ==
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
Subject: [PATCH bpf 3/4] lib/buildid: check the file type before __kernel_read()
Date: Thu,  3 Dec 2026 11:31:25 -0500
Message-ID: <20261203163126.48697-4-mason@kernel.org>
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

freader_fetch() consumes a TCP socket's data, or blocks until data arrives,
when a sleepable caller fetches the build ID of a VMA that maps the socket.

In sleepable context freader_fetch() reads with __kernel_read(), which
calls the ->read_iter() of whatever file the caller passes, and nothing
checks the file type. mmap() of a TCP socket gives a VMA whose vm_file
is the socket, and the ->read_iter() of a socket is recvmsg():

    do_procmap_query() or bpf_get_stack_sleepable()
      build_id_parse_file(vma->vm_file)
        freader_fetch(r, 0, 18)
          __kernel_read()
            sock_read_iter()
              sock_recvmsg()  /* no MSG_PEEK, blocks unless O_NONBLOCK */

The fix used here is to fail a sleepable fetch unless the file is a
regular file or a block device.

Fixes: 777a8560fd29 ("lib/buildid: use __kernel_read() for sleepable context")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 lib/buildid.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/buildid.c b/lib/buildid.c
index 22bbac1ee02f4..6ce7745507342 100644
--- a/lib/buildid.c
+++ b/lib/buildid.c
@@ -99,8 +99,15 @@ const void *freader_fetch(struct freader *r, loff_t file_off, size_t sz)
 
 	/* use __kernel_read() for sleepable context */
 	if (r->may_fault) {
+		umode_t mode = file_inode(r->file)->i_mode;
 		ssize_t ret;
 
+		/* ->read_iter() of a stream waits for a peer and consumes data */
+		if (!S_ISREG(mode) && !S_ISBLK(mode)) {
+			r->err = -EINVAL;
+			return NULL;
+		}
+
 		/* __kernel_read() warns if the file is not open for reading */
 		if (!(r->file->f_mode & FMODE_READ)) {
 			r->err = -EINVAL;
-- 
2.55.0

