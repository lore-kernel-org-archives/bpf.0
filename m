Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652093;
	b=ErYXHA3SfU+g8nr9IYyqjrENQ0jFja3dnPIGy8TeyVExkZOusLEggHZ7OSigrjcrt6XA
	 gQ/rEDhYlkdUsPCJgPppA9puzeJSdqkoUSrjq9bLUG30gnvZjp7yHpGP+lllk7QNGb0vO
	 P56W/ugRCdEIvNxqRb2KrQj5lPhnuMWl+gtnVKIdSUDIXpQ4rfiWS1nX+WV6dQdA7UcKg
	 jxwKGvelTXBXRygfP4OEEkvx81/NlHAqFxM1QfIF7exrKJAbsDzf7bJGhWdujzNDWKVgn
	 GzSZQfiMNxRGYhCrbj0HoAq3EnbUCCzumFGxD3F/vMOi0fT9ApiMFYYY8qWAw4XDFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652093;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zVHxBL3Ld+U6FMfxPXpikw67lh6TjXg5k7Nl3DvC7KQ=;
	b=E9vBm2yZqc9oVcu8xJ/dLSexXVeRx5Q5YXFlBk1y2YlZ0IpGn8YeLn0/2jQ7UD+XbOfb
	 tqHh+UUJCY1hasF9S76IZGWzddVUcpv4FkP+2Os8gYcPU+U9OIPg079FdUMcAdtThMTmE
	 C+NEiNdQ3/1V/v0BJYu7/e5Uju9mRxBEOGb14hg03pTeAn9OPr+aESovNsgccd3xMS1P3
	 wofQf53WpifqHzcG/xWUjY5rbJfKnoCzBL6o5cB/2tdvPtcuFVfkJKQFRkbglPRRehHlU
	 IvK2bBiWDWDy/Ep7lml2/1RK+n7Gl33cILgEA1qndqxTa1iZMZ7bXeNsvk4fs8bTFAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=P+z+qSx5;
	arc=none smtp.remote-ip=109.224.244.118
Received: from mail-244118.protonmail.ch (mail-244118.protonmail.ch [109.224.244.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44101606A685
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 03:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44101606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=P+z+qSx5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797652087; x=1797911287;
	bh=zVHxBL3Ld+U6FMfxPXpikw67lh6TjXg5k7Nl3DvC7KQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=P+z+qSx5R5pUFExU6tvKTKgpEMO3xcKjPOSJUqKmle5fm88aGXfmO5zpZqyy4yF1R
	 nXScg1X376CsdDh2+9kafX1N8EzLAfzzkTyS9SHjydFgybd6atJXrEiWi6pRFuUbZ/
	 eio+ER13UZdFfpYFrNa1wD0sdiyrDIIH4hlJqly6KRpPuidTGyGnk3IpTP7/LFXbGN
	 2tyOKfke8utaz4ZAcRyHuR8SjEyFTY8QJqvm/0IAjGZTDjftNf1IMQ+ANadAn1TRxq
	 KpYSj5e9BZaY3OFDUSbuyDgZpjuHTyNP9+s3D1y9xbdn+yvRpNB90Ce5WAwecz8MCp
	 /nHiRB5DzIrSg==
Date: Sat, 19 Dec 2026 03:48:03 +0000
To: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>
From: Yun Wang <arsenova@a7snv.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, io-uring@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] io_uring/loop: check task_work_pending() before sleeping in io_loop_wait()
Message-ID: <20261219034738.2729132-2-arsenova@a7snv.com>
In-Reply-To: <20261219034738.2729132-1-arsenova@a7snv.com>
References: <20261219034738.2729132-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: b369e3fc97a6f56118e986c09d178c9b257397ff
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Unlike io_cqring_wait_schedule(), io_loop_wait() does not check
task_work_pending(current) before entering TASK_INTERRUPTIBLE sleep,
even though __io_run_loop() only runs pending task_work after
io_loop_wait() returns.

Requests submitted by loop_step() can queue TWA_RESUME task_work on
current (for example, ____fput from IORING_OP_CLOSE, fixed-file
teardown, or deferred fput() on io_uring files). Because TWA_RESUME
only sets TIF_NOTIFY_RESUME, which doesn't interrupt a
TASK_INTERRUPTIBLE sleep, schedule() blocks with the work still
pending. If the awaited completion depends on that deferred work (such
as a pipe write-end close delivering EOF to a reader), io_loop_wait()
sleeps until a signal or an unrelated wakeup arrives.

This was pointed out by an LLM while testing a change that defers the
release of bpf_link files to task_work.

Return early from io_loop_wait() when task_work_pending(current) is set
so __io_run_loop() runs the pending task_work before sleeping. While at
it, move the misplaced closing parenthesis of unlikely() to cover the
full condition (non-functional branch-hint cleanup).

Fixes: 033af2b3eb19 ("io_uring: introduce callback driven main loop")
Cc: stable@vger.kernel.org
Assisted-by: DeepSeek:deepseek-v4.1-flash-1214
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 io_uring/loop.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/io_uring/loop.c b/io_uring/loop.c
index 2340459164a1..c1a4cebda7cf 100644
--- a/io_uring/loop.c
+++ b/io_uring/loop.c
@@ -22,8 +22,9 @@ static void io_loop_wait(struct io_ring_ctx *ctx, struct =
iou_loop_params *lp,
 =09io_cq_wait_arm(ctx, nr_wait);
=20
 =09if (unlikely(io_local_work_pending(ctx) ||
-=09=09     io_loop_nr_cqes(ctx, lp) <=3D 0) ||
-=09=09     READ_ONCE(ctx->check_cq)) {
+=09=09     io_loop_nr_cqes(ctx, lp) <=3D 0 ||
+=09=09     READ_ONCE(ctx->check_cq) ||
+=09=09     task_work_pending(current))) {
 =09=09io_loop_wait_finish(ctx);
 =09=09return;
 =09}
--=20
2.56.1


