Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652114;
	b=qORxNRvUjZAsTqQZICQ3Y5N6qfWfppekUUmXl0KUxuMia72uMdpMNu/NuyKKjJRE+XtY
	 MpM5AZ1MhBfI0BulPAFfuqSLzrv7rM2R4yYMR1KmfMY/qL1VrPHN6zB2ftvR25BkX5jww
	 iI/V9kLo50qxrrdcDaJFgkTm+3oaFbqi38WMtpjfKP8My6e6u6CkyCpq6MzbJBbBmNsHQ
	 uMQ+4pUEfOaOKEu9bKPhTeCqPGHHy05jfyr1i3EaO+a7fipkHGT4Sk6AKHeefyjFCzyHe
	 yHthrNKZ11HRE0zHJx1Ys4qasfJSAdv7JPbmbCUDQgql9Xa348CTA226fQN7id6VQPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652114;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vfz/FzcAROIBFR2Io0yHfztWbf+bHIoOTs8HwImyIhw=;
	b=OFTfbiTPh7yRsCQUJTEyQ+17oSuJW/Q5U7vxpqxq38GpAtpyyjDHWnF9qrZKUF3sdvvp
	 3sTIGPSRZ2D0ym4HCglwAuyK0nmAVqnYb6hdeKRA/QP+hJH/u4sSBuBtTmr5ngH1BQ/Gw
	 ZcfgZyEwAwYSeuO3M4jl6jN9WuheIhm/Vwl4andOyrZhcRUuvtpxPrSuqnBgWV5YcyRuj
	 IcaLA61wEmQeP4z0J39ZLM1Ul+HHO3DRa4hONcFQQSeIkMVLxktdDNTf4ToUVvESVCtsd
	 TmesYC+rf1lyY8SPnHtCm20dm/fBZElHbHh4WwIzPQflEl2ihGFZOqhYZX4YkmNMcdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=Ro8mt0Jr;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD1D606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 03:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD1D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=Ro8mt0Jr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797652111; x=1797911311;
	bh=vfz/FzcAROIBFR2Io0yHfztWbf+bHIoOTs8HwImyIhw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Ro8mt0JrpCbau+q3mSoQnKi3XJxBOa7y7YRfG4Qwu3D7CwlCc14Y2WRsjXWnf9Xpo
	 /RHTd342ZQaHMnoapSZCVu2i/yyYyFOP4vfU2BiqeMyrg+v0V2msKknEc2j96VAXyb
	 5KtSIBPYbAAyvhLyxVeK8RyDqafqPe8OBZwlRWXwF9awPNt5uVC9KE+BtqQbq2U0JB
	 1l0RoqTozdvVGHIEQcYTVEkws3PP3ssSWsd9tOUWCmi3ozDtrd5zCcnxZ2+9Ua+dJV
	 HKn6ygGcF91Zn1miieNbYtcQtNf/jSTS4vpeJxJRbh9LQg3ebUMiuo4pj08K8W7W0F
	 KYv0YRHHy7Upw==
Date: Sat, 19 Dec 2026 03:48:26 +0000
To: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>
From: Yun Wang <arsenova@a7snv.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, io-uring@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] io_uring: defer fput for bpf_link files
Message-ID: <20261219034738.2729132-4-arsenova@a7snv.com>
In-Reply-To: <20261219034738.2729132-1-arsenova@a7snv.com>
References: <20261219034738.2729132-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: b5eecbf552b82563779f6b6429fccfb4fa1e7f0e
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

Commit aa001b5a2660 ("io_uring: put request files before posting the
completions") changed __io_submit_flush_completions() to drop normal
(non-fixed) request files of non-shared, non-reissued requests with
__fput_sync() while holding ctx->uring_lock, keeping io_uring files
deferred because releasing one takes its uring_lock.

Releasing a BPF_LINK_TYPE_STRUCT_OPS link attached to an io_uring
context has the same problem. In io_uring/bpf-ops.c, the established
lock ordering is io_bpf_ctrl_mutex -> ctx->uring_lock (enforced by
bpf_io_reg(), bpf_io_unreg(), and io_unregister_bpf_ops()). When
io_req_put_file(req, true) drops the last reference to such a bpf_link
file under ctx->uring_lock, __fput_sync() synchronously runs:

  bpf_link_release()
    bpf_link_put_direct()
      bpf_link_free()
        bpf_link_dealloc()
          bpf_struct_ops_map_link_dealloc()
            bpf_io_unreg()
              mutex_lock(&io_bpf_ctrl_mutex)
              io_eject_bpf(target_ctx)
                mutex_lock(&target_ctx->uring_lock)

This inverts the lock order to ctx->uring_lock -> io_bpf_ctrl_mutex ->
target_ctx->uring_lock:
- On a single ring inside io_run_loop(), submitting a batch that drops
  the last reference to the ring's own bpf_link fd immediately
  self-deadlocks on ctx->uring_lock while holding the global
  io_bpf_ctrl_mutex. Because io_bpf_ctrl_mutex is never released, any
  subsequent bpf_io_reg(), bpf_io_unreg(), or teardown of another ring
  with bpf_ops attached (io_ring_ctx_free() -> io_unregister_bpf_ops()
  running on a kworker) also blocks permanently in D-state.
- Across two rings, it triggers an AB-BA lock inversion and same-class
  uring_lock nesting against concurrent bpf_io_reg()/bpf_io_unreg()/
  io_unregister_bpf_ops().

This was found while experimenting with io_uring BPF ops: closing a
bpf_link fd with IORING_OP_CLOSE while another request still held a
reference to it made lockdep report a deadlock. The reproducers for
the cases above were then written with the help of an LLM.

When CONFIG_IO_URING_BPF_OPS is enabled, also release bpf_link files
with fput() as is already done for io_uring files, so ____fput() runs
from task_work after ctx->uring_lock has been dropped and loop_step()
has returned.

Deferring the eject inside bpf_io_unreg() instead doesn't work: its
callers treat the ops as detached once ->unreg() returns. Both
bpf_struct_ops_map_link_dealloc() and bpf_struct_ops_map_link_detach()
(BPF_LINK_DETACH) put the map immediately afterwards, and the latter
then wakes up pollers of the link fd with EPOLLHUP. With a deferred
eject, user space would be told the link is detached while the ring may
still run its programs.

This defers every bpf_link file, not just io_uring_bpf_ops links.
Telling those apart would mean inspecting file->private_data, and the
others only go back to the deferred release they had in 7.3; bpf_link
files can't be executed, so the ETXTBSY problem that the synchronous
put was added for doesn't apply to them.

Fixes: aa001b5a2660 ("io_uring: put request files before posting the comple=
tions")
Assisted-by: DeepSeek:deepseek-v4.1-flash-1214
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 io_uring/io_uring.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e04c8690157a..e1f984b6d97b 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -60,6 +60,7 @@
 #include <linux/security.h>
 #include <linux/jump_label.h>
 #include <linux/kcov.h>
+#include <linux/bpf.h>
=20
 #define CREATE_TRACE_POINTS
 #include <trace/events/io_uring.h>
@@ -990,8 +991,12 @@ static void io_req_put_file(struct io_kiocb *req, bool=
 sync)
 =09=09return;
=20
 =09WRITE_ONCE(req->file, NULL);
-=09/* releasing a ring may wait on other rings, keep that deferred */
-=09if (sync && !io_is_uring_fops(file))
+=09/*
+=09 * Releasing a ring or a bpf link may acquire uring_lock on this or
+=09 * another ring, keep that deferred.
+=09 */
+=09if (sync && !io_is_uring_fops(file) &&
+=09    !(IS_ENABLED(CONFIG_IO_URING_BPF_OPS) && is_bpf_link_file(file)))
 =09=09__fput_sync(file);
 =09else
 =09=09fput(file);
--=20
2.56.1


