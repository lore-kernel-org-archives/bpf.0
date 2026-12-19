Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652079;
	b=BIMZQbw76hvU/9Tescmuu/I35AtuKpXnfUs7K2YvaraVF7P98zcYkb0H8yDSJ5IgzdwN
	 EDZPOBuUF0MB+ZGBYNRgEzFXmzlNnH4qF9GCMEzlKFC4xWev2jQrx+GeLvvpbIl+P+YOt
	 LN79si7DuyEU5eF9prYotZl/x/1GTsG3cnUdbgWl3tPjpJj2uMQB+y24o6vMWswTcu0sZ
	 OvZFj5qFJ0OBn8+jTcYGXRtxq22P+X1ru4Yid8MQvyhMh4BOvqQQS2p9X65T6JwXmc9Vj
	 EWKgBwQNcP+4W9iGNmtuAYcR3nsvObtYJEMLKArb9QofNPLwkwv31RS9s1BWs8k2Mhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652079;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TH4znRQ94mBCrGbSkj09xkMMhFfekqRx1riB86vWZuk=;
	b=Dn1KWcnSwVnFwbFBvaAnCqSP0uDGaKluuEsZZuFI6VPARmjiFvZb8tFC432LBfDg7Nem
	 uhoigoXBIeRPfrZxZw/3+OVsRLZn7fMTwanxcy5FI6ET4Lxn9NCkxI5VMEi/3xmiQlylM
	 2+TAsPitJTk1DESC7gHIaoYg6LtdYT7Fhzgcz9eiGEToKrnsuFmE7ltLkqKQcfUjjYFTX
	 qfR0Gx6qAFx1qf+LsXvHOOUHrnAYCWAiGzN8Zp/wHYjKU0ZIsdnDs3TaLutupNuyB4lhV
	 d9AOCE0enhSqj/wPt8U7D688Md60PJGRzuDc4VMoWyRDWbbLHuV1ZSbwoAItC6ViMMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=DX+iHgOA;
	arc=none smtp.remote-ip=109.224.244.117
Received: from mail-244117.protonmail.ch (mail-244117.protonmail.ch [109.224.244.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E0D606A682
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 03:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E0D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=DX+iHgOA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797652075; x=1797911275;
	bh=TH4znRQ94mBCrGbSkj09xkMMhFfekqRx1riB86vWZuk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DX+iHgOA2TBvjNY7+yfsmOZtktdJJrZFXes9F8wRLvf/6Y8xs+2Lu8H7WK0cnmRqp
	 oWs7Ygxo3QKceXWkH1ol86VzT4rlKl/V5rIUp+8so5DMZdXE3vop03AZnIii1qIYsq
	 bpKl+Vu48K4wcHNSR62jz6gyx4TRXIYfjvVTU5UAMpDt70ZHD2/apI10xrbx+WvuNF
	 xy1E8zYcEFQg1V6+v2S5msukOXvzCcwbdv34h/Q1Dx74h2EnZGRsKMtUcaM5SyXKo7
	 MD8C7tM4a2VYldBzYQ/DWoQbcVvsWa+v4c0l+3D4v+x0PFn/6KNuYFFIOp/KfoXpoM
	 IlwpBFvW0Y+9g==
Date: Sat, 19 Dec 2026 03:47:48 +0000
To: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>
From: Yun Wang <arsenova@a7snv.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, io-uring@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] io_uring: fix bpf_link release deadlock and loop task_work wait
Message-ID: <20261219034738.2729132-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: ec7961fc1b4601fdecbc53f820876988501eff5a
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

Since commit aa001b5a2660 ("io_uring: put request files before posting
the completions"), __io_submit_flush_completions() drops request files
with __fput_sync() while holding ctx->uring_lock. io_uring files are
still deferred, because releasing a ring takes its uring_lock.

A BPF_LINK_TYPE_STRUCT_OPS link attached to a ring has the same
problem: bpf_link_release() runs bpf_io_unreg() synchronously, and that
takes io_bpf_ctrl_mutex and then uring_lock. Dropping the last
reference to such a link under ctx->uring_lock self-deadlocks inside
io_run_loop(), and across two rings it is an AB-BA lock inversion.
(patches 2 and 3)

Separately, io_loop_wait() sleeps in TASK_INTERRUPTIBLE without
checking task_work_pending(current). TWA_RESUME work doesn't
interrupt that sleep, so work the task queued for itself, such as the
____fput() from IORING_OP_CLOSE or the bpf_link fput() that patch 3
defers, doesn't run until something else wakes the loop. (patch 1)

Patch 1 makes io_loop_wait() return early when task_work is pending.
It goes first so that the fput() deferred by patch 3 runs promptly in
loop mode.

Patch 2 adds is_bpf_link_file(), since bpf_link_fops and
bpf_link_fops_poll are static to kernel/bpf/syscall.c. It only adds
the helper and leaves the existing f_op checks in syscall.c alone, so
that it doesn't conflict with b5d2dc08f2ba ("bpf: Don't speculate past
fd type checks") in bpf-next [1]. io_uring only uses the result to
pick fput() or __fput_sync(), never to gate access to
file->private_data, so the helper needs no nospec barrier.

Patch 3 adds bpf_link files to the existing exception for ring files
in io_req_put_file(), when CONFIG_IO_URING_BPF_OPS is enabled.

The other way I can see is to only __fput_sync() regular files, which
is all the ETXTBSY case in aa001b5a2660 needs. That would avoid
patch 2, but it would also defer every other kind of file again, as
in 7.3, so I kept the current scope. If you'd rather go that way, I
can send that instead.

I'd suggest taking the series through the io_uring tree, with an Ack
from the BPF maintainers on patch 2. Patch 1 has Cc: stable: the loop
came in 7.1 with 033af2b3eb19 ("io_uring: introduce callback driven
main loop"). Patches 2 and 3 don't, because aa001b5a2660 is new in
7.4-rc1; if they go into 7.5 instead, they need it for 7.4.y.

Compile-tested with W=3D1 for both CONFIG_BPF_SYSCALL=3Dy
(CONFIG_IO_URING_BPF_OPS=3Dy) and CONFIG_BPF_SYSCALL=3Dn, and verified in
QEMU with CONFIG_PROVE_LOCKING enabled:
- pipe close + read in loop_step completes cleanly instead of sleeping
  in schedule().
- The single-ring self-deadlock reproducer completes cleanly without
  hanging in D-state (without the fix, holding io_bpf_ctrl_mutex also
  wedged an unrelated ring teardown kworker in io_unregister_bpf_ops()
  and another process releasing a bpf_link in bpf_io_unreg()).
- The cross-ring lockdep and two-thread AB-BA reproducers pass 300/300
  iterations without deadlock, with zero lockdep warnings in dmesg.
- liburing bpf_nops and bpf_cp (O_DIRECT on ext4) pass with zero
  lockdep warnings.

AI coding assistants were used to write some of the reproducers (e.g.,
for triggering the kernel thread hangs/deadlocks), review the code, and
help organize and translate the commit messages and this cover letter.
I wrote the core patches and the initial test that triggered the lockdep
warning; all traced call paths and test results were reviewed and
verified by hand.

The patches are against io_uring-7.4 (639dff83d837), since patch 3
fixes a v7.4-rc regression, and also apply to for-7.5/io_uring
(7f8ecf0eea7b).

[1] https://lore.kernel.org/r/20261217011654.2863127-1-alexei.starovoitov@g=
mail.com

Yun Wang (3):
  io_uring/loop: check task_work_pending() before sleeping in
    io_loop_wait()
  bpf: Add is_bpf_link_file() helper
  io_uring: defer fput for bpf_link files

 include/linux/bpf.h  |  6 ++++++
 io_uring/io_uring.c  |  9 +++++++--
 io_uring/loop.c      |  5 +++--
 kernel/bpf/syscall.c | 11 +++++++++++
 4 files changed, 27 insertions(+), 4 deletions(-)


base-commit: 639dff83d8375d57a5cb0b1fd462101638433da3
--=20
2.56.1


