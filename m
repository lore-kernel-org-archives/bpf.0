Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797392178;
	b=Q1qdUEbR1PJbJo0DuNX65IS0y8mmFbXf8b52sEpoSqEfd+6cYA+zjZ1tScpZ9ZGUi7pS
	 /TSYOxpwKHYyyeP5Vzlv5mJmZwX0PsYFh92dVIqM5NwYlgtn6kEdNSaV8q4U4xq8hC4Bc
	 peIwN3hojSTyMjsFJnI49A2/tbUU8xWOfSwZOkpKMI8ZvSK8tSPLC571K+A6z2p4XqyYS
	 +nISeBdc0pBpZm4dfqLoleOMSXA+1Wkc7Spb3I6lid2i6hr5gkfxATZNg+ZIuxCpZ5KeI
	 /FVjyGpYv7q+jUBXQIctCE6NGXYCQtEx/quCDhvSl7PNv/ODST4UfMK+lBGxWsLFIdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392178;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Iy3BXzjgpaSnx8yFEBjQJHa3fZaCHy2C+u9EM2y/kCw=;
	b=gGDMU6JOX6yt2E9KS4+zP840cvIuliBlO6kx8Ywl5Wgno6/femungTwPlHwSj0foXttX
	 8wKyG3IokC5YUwNIyarUXQblTXlcAl7j+ZwFgSvPNEQAJAJkYu1Hl6Z2MPnoNujjTqvlS
	 q6NtZNyI6z8QrOa0rDkXdbjC7LbYdS5o3FjE2FI2xqGK8ebYTgplzNQBdBHc2bCm4rlVl
	 VyVxDww5mQzmKthk7qby5Tccivwwfz/dwurWI4vFNBLeF8NAFilxXiGRkLQ7gvN8UXZIG
	 yoBSnFRMVmCnTVWa4A/kPCffyzuYE8hP2gRgXuZf98v8vNTuUBGgWRF+K3grhmbjNCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWw6x+S2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C84606A31D;
	Wed, 16 Dec 2026 03:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWw6x+S2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797392177;
	b=wOJs6TeBzA0mLfBEWL1LCgOTy/eLsj+cS1HjHcpDMPURnKHlJ/08jMrOYd3Iv02CVa+b
	 N1jWoNgFxv4OK//rDA4/jKlXEz/mmHjUvVrK8za0EgDd78aPazE7on7krX4hhg9wALOzp
	 DP1+ItzIKJJysZ1K4jyGY3JduuU9sstkebVw3KPnFqDWbxrlfFZTqVtj7aXfYa8EWcMTM
	 971E5CL4mT/+S/Q3KwmOkARXm2kiLxqfVQzykGIpK+XO15zqRmRjTj0c25VmTHJnFY7w0
	 nf+LfSLfKh2IeR0mIvlDmbUdLmGsTpCRh4IVoI2IiuPo1TWJnP4Kun4C19pO3fR/jDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797392177;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Iy3BXzjgpaSnx8yFEBjQJHa3fZaCHy2C+u9EM2y/kCw=;
	b=anUKPWYrJwP6cK8olhSP+yXEDBDrL/bmzO4hVDlTm3VuZmG62mTQW+DAYso7s5A80/It
	 qbyXyv21NFRWPvAuMTZ2q/tOKEXZscTPHLlc/K3NwTg23D3gWlx2GPH+Dxq/czITqIUym
	 Y9gRav9mpftZKETnRIb+ELJkT3mXH8B5tR+AKOItNcx1NSKCrBjG270MblED3yPebGqMk
	 kE0ur2qfF/6bclaYxlOEwwZ4OOH9lX2G5w4aSFV1FKiN8lMsmDT4O0uohQ0Pm+GKUUAbj
	 PQl8aIlid5MIW0armqdRY73g4X+qE7rkQFqgwxdcvEDocEys5FR4VZneHo5+LVEsxXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D9D001F00936;
	Wed, 16 Dec 2026 03:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392177;
	bh=Iy3BXzjgpaSnx8yFEBjQJHa3fZaCHy2C+u9EM2y/kCw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UWw6x+S2cOrorJW6Li6uCvQQtbdd/jof6bxj65EU3TTOH105H+/kNTPfPl6W1HB8G
	 3czBWqJDHDdfCL1qdOZJxI8rqFxQzAmgnYBnHwZB1UHfs65R5NyF01PvfhHY/WGKKy
	 Nux+s7fIivmaauB/q4DwXXIjGyRZmGTQOoK9eexe2EdMk0+3O8WYhoheGDKVx+7mVJ
	 fjbooV0C7DZ4bPDFwXMSBnwS7FsLtaJgWjCdyuthd7V9KKZb/BksUZkps3e7um799e
	 R6/SgTJEJLhyya0FAllTWME8TLJR5Zr4xAIM2Sx9jlaZ7cWr2IrETV8luKndmHFR7U
	 yQ99W0sKy6MMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3EC7A544A4;
	Wed, 16 Dec 2026 03:36:16 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 11:35:51 +0800
Subject: [PATCH v2] io_uring/bpf-ops: serialize bpf_io_unreg() with ring
 teardown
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
Message-Id: <20261216-patch-fix-vfs2-iouring-bpf-ops-unreg-v2-1-13ef7153bbec@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOQQ6DIBREr2JY9zeCLZqueo/GBeIHf1OFgJI2x
 rsX7Qm6fMnMm1lZxEAY2a1YWcBEkdyUQZwKpgc1WQTqMzNRCskFF+DVrAcw9IZkogByS6DJQuc
 NOB9hmQJakKjklWuBVVOzrPIBc+OYebQ/jkv3RD3v7j0xUJxd+Bw/Et9zf04mDhz6utK8keYiu
 /JuR0Wvs3Yja7dt+wLUI/zF6gAAAA==
X-Change-ID: 20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-6ea651c2e387
To: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797392175; l=8790;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=leCAjx6ATjmNnR+u7IrroSoW0rJiwkuUCbmxuMKNOlk=;
 b=JKjbKewqBXTrv7TmggA1c9XSlwym+c8wuvG4WtpSS4pexRJbH2xqbdYmoAEcMHXwwlp26EMaG
 6e4AfNbdFMzD3Ms1E2vjUqFlWapVM0YMScPiSHPEJRaQbCR1aINwDN8
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

On !PREEMPT_RT, bpf_io_unreg() can race with io_ring_ctx_free() and hit
a use-after-free on ctx->uring_lock during mutex_unlock().

A mutex must remain allocated until mutex_unlock() returns.
bpf_io_unreg() holds no reference on the ring and relies on
io_unregister_bpf_ops() to serialize against teardown, unlocking
ctx->uring_lock while still holding io_bpf_ctrl_mutex. However,
io_unregister_bpf_ops() first takes ctx->uring_lock without
io_bpf_ctrl_mutex and returns early when ctx->bpf_ops is NULL. If
io_unregister_bpf_ops() contends on ctx->uring_lock while bpf_io_unreg()
holds it, it can acquire the lock as soon as __mutex_unlock_slowpath()
clears lock->owner, observe the cleared ctx->bpf_ops, skip
io_bpf_ctrl_mutex, and free ctx before __mutex_unlock_slowpath()
acquires lock->wait_lock:

    bpf_io_unreg()                    io_ring_ctx_free()
    ==============                    ==================
    mutex_lock(io_bpf_ctrl_mutex)
    mutex_lock(ctx->uring_lock)
    io_eject_bpf(ctx)
                                      io_unregister_bpf_ops(ctx)
                                        mutex_lock(ctx->uring_lock)
                                          lock wait_lock
                                          set MUTEX_FLAG_WAITERS
    mutex_unlock(ctx->uring_lock)
      clear owner
                                          __mutex_trylock() succeeds
                                          unlock wait_lock
                                        ctx->bpf_ops is NULL -> return
                                      ...
                                      kfree(ctx)
      lock wait_lock  <-- UAF

Since commit a905ff43362e ("io_uring: free the ring from an RCU work"),
the RCU grace period runs before io_ring_ctx_free() and the final free
is a plain kfree(ctx), matching the original layout when
io_unregister_bpf_ops() was introduced.

Narrow the ctx->uring_lock critical section in io_eject_bpf() to only
clearing ctx->loop_step, remove the ctx->uring_lock guards from
bpf_io_unreg() and io_unregister_bpf_ops(), and clear ctx->bpf_ops last
with smp_store_release() after mutex_unlock(&ctx->uring_lock) has
returned. In io_unregister_bpf_ops(), check ctx->bpf_ops locklessly
with smp_load_acquire() before taking io_bpf_ctrl_mutex. Because
bpf_io_reg() holds a file reference across io_install_bpf() (which
publishes ctx->bpf_ops via WRITE_ONCE()), io_unregister_bpf_ops() cannot
race with registration. When the fast path observes NULL, the
release-acquire pair orders the completed mutex_unlock(&ctx->uring_lock)
in io_eject_bpf() before subsequent ring teardown and kfree(ctx), and
bpf_io_unreg() makes no further accesses to ctx; otherwise,
io_unregister_bpf_ops() serializes through io_bpf_ctrl_mutex.

Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")
Cc: stable@vger.kernel.org
Suggested-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
This issue was investigated and the patch drafted with the assistance of
an AI coding assistant, and the change has been reviewed and verified by
the submitter.

Testing:
- Built arm64 out-of-tree W=1 checks: io_uring/bpf-ops.o and
  io_uring/io_uring.o under CONFIG_IO_URING_BPF_OPS=y, and
  io_uring/io_uring.o under CONFIG_IO_URING_BPF_OPS=n (0 warnings).
- Built arm64 kernel with CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_DEBUG_MUTEXES=y,
  CONFIG_IO_URING_BPF_OPS=y, and CONFIG_PREEMPT_RT disabled, booted
  under QEMU (4 vCPUs, TCG):
  - Functional checks: 64 non-BPF rings, link-based and map-based BPF
    ops attach, io_uring_enter() executing loop_step, error checks
    (-EOPNOTSUPP/-EBUSY), detach, re-attach on the same ring, and
    ring-first teardown all passed.
  - Concurrent race stress (bpf_io_unreg() vs io_ring_ctx_free()):
    4x500 link-based and 4x250 map-based iterations across a 0-120ms
    teardown sweep (default RCU), plus 4x500 link-based and 4x200
    map-based iterations under both default RCU (0-12ms) and
    rcupdate.rcu_expedited=1 (0-8ms), all passed with zero KASAN or
    lockdep warnings (tainted=0).
- Delay-widened race contrast (temporary debug delays in
  kernel/locking/mutex.c on a separate copy):
  - Unpatched (b24e8943f901): reproduced BUG: KASAN: slab-use-after-free
    in _raw_spin_lock_irqsave() <- __mutex_unlock_slowpath() <-
    mutex_unlock() <- bpf_io_unreg() after io_ring_ctx_free_work()
    freed ctx.
  - Patched v2: functional checks plus 4x150 link-based and 4x150
    map-based race iterations (0-120ms sweep) passed with zero KASAN or
    lockdep warnings (tainted=0).
- Built separate arm64 kernel with CONFIG_KCSAN=y (default non-strict
  mode, boot selftest 3/3 passed), CONFIG_PROVE_LOCKING=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_IO_URING_BPF_OPS=y, and
  CONFIG_PREEMPT_RT disabled, booted under QEMU (4 vCPUs, TCG):
  functional checks plus 4x250 link-based and 4x250 map-based race
  iterations (0-120ms sweep) passed with zero KCSAN data-race or
  lockdep reports (tainted=0).
- Scope note: build and runtime testing were performed on arm64 QEMU
  only; x86_64 build/runtime, CONFIG_PREEMPT_RT=y, CONFIG_KCSAN_STRICT=y,
  the liburing test suite, and kernel BPF selftests were not run.
---
Changes in v2:
- Drop the extra bpf_ops_used field from struct io_ring_ctx and keep the
  fix contained in io_uring/bpf-ops.c, as suggested by Jens Axboe.
- Narrow ctx->uring_lock in io_eject_bpf() to clearing ctx->loop_step,
  drop ctx->uring_lock from bpf_io_unreg() and io_unregister_bpf_ops(),
  and add lockdep_assert_held(&io_bpf_ctrl_mutex) in io_eject_bpf().
- Publish ctx->bpf_ops with WRITE_ONCE() in io_install_bpf() and pair
  smp_store_release(&ctx->bpf_ops, NULL) in io_eject_bpf() with a
  lockless smp_load_acquire(&ctx->bpf_ops) check in
  io_unregister_bpf_ops().
- Link to v1: https://lore.kernel.org/all/20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com/
---
 io_uring/bpf-ops.c | 36 ++++++++++++++++++++++--------------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index 419a515a3a0d..dc20c7b45e66 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -197,7 +197,7 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops,
 
 	ops->priv = ctx;
 	ops->link = link;
-	ctx->bpf_ops = ops;
+	WRITE_ONCE(ctx->bpf_ops, ops);
 	ctx->loop_step = ops->loop_step;
 	return 0;
 }
@@ -227,15 +227,25 @@ static void io_eject_bpf(struct io_ring_ctx *ctx)
 {
 	struct io_uring_bpf_ops *ops = ctx->bpf_ops;
 
+	lockdep_assert_held(&io_bpf_ctrl_mutex);
+
 	if (WARN_ON_ONCE(!ops))
 		return;
 	if (WARN_ON_ONCE(ops->priv != ctx))
 		return;
 
+	scoped_guard(mutex, &ctx->uring_lock)
+		ctx->loop_step = NULL;
+
 	ops->priv = NULL;
 	ops->link = NULL;
-	ctx->bpf_ops = NULL;
-	ctx->loop_step = NULL;
+	/*
+	 * Pairs with smp_load_acquire() in io_unregister_bpf_ops() so that once
+	 * ring teardown observes NULL without taking io_bpf_ctrl_mutex, the
+	 * mutex_unlock(&ctx->uring_lock) above has completed and no further
+	 * accesses to ctx remain.
+	 */
+	smp_store_release(&ctx->bpf_ops, NULL);
 }
 
 static void bpf_io_unreg(void *kdata, struct bpf_link *link)
@@ -248,7 +258,6 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 		return;
 	ctx = ops->priv;
 	if (ctx) {
-		guard(mutex)(&ctx->uring_lock);
 		if (WARN_ON_ONCE(ctx->bpf_ops != ops))
 			return;
 
@@ -256,20 +265,19 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 	}
 }
 
+/*
+ * ->bpf_ops is write-protected by io_bpf_ctrl_mutex. Check it locklessly first
+ * to avoid taking the global mutex when no bpf ops are attached; observing NULL
+ * orders the completed mutex_unlock(&ctx->uring_lock) in io_eject_bpf() before
+ * subsequent ring teardown and kfree(ctx).
+ */
 void io_unregister_bpf_ops(struct io_ring_ctx *ctx)
 {
-	/*
-	 * ->bpf_ops is write protected by io_bpf_ctrl_mutex and uring_lock,
-	 * and read protected by either. Try to avoid taking the global lock
-	 * for rings that never had any bpf installed.
-	 */
-	scoped_guard(mutex, &ctx->uring_lock) {
-		if (!ctx->bpf_ops)
-			return;
-	}
+	/* Pairs with smp_store_release() in io_eject_bpf() */
+	if (!smp_load_acquire(&ctx->bpf_ops))
+		return;
 
 	guard(mutex)(&io_bpf_ctrl_mutex);
-	guard(mutex)(&ctx->uring_lock);
 	if (ctx->bpf_ops)
 		io_eject_bpf(ctx);
 }

---
base-commit: b24e8943f90105a06677ab3c187ee8f93a4f2183
change-id: 20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-6ea651c2e387

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


