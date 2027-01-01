Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791811;
	b=K+bP1DWY0fsp/7VzAcJDuMkd0SFN2Byhu3QVwyV85o0830CbddOYSaMUttA3lFoXBj9K
	 jM4R6MHpRjrCmu686vPe0WlqstEFSn2ndMoLUESItqMsbiLfw3udBv6CHKEUSFrhVfOe3
	 8r89KcKSFyyaCdyruz/p+ZiIRD+NFERqooWev9Rt1qw6KPbJ/zPUfxAMJtoQrbyHzY7yr
	 MmY1VGXJMfT2lKaBP05u3OI5Rnpl4nraGmbye5985a072PF6WqeFBLwvYAAqmCgHXcc6b
	 NzAZJjhsjVPUkRlVFqHI9dErvbO259ZRwusYvV8JRLjKURCYtvj6kQxFk4MbUkiNvnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zm1SzDeRC7cc7GdyeIqNmI/Jk7/pX7EE3SHjwbUmnVw=;
	b=oYuXAhlFLvboNoam7oF/CcM5FFAj2tuVjmQvoc+C+s3QJSvO0O7iEJmlL9W338CUGXME
	 8PfmzMyNnSyOFc+/xSGjnSENnWrmgESsKWAULZmzpJJ7gI2ZM5as51xeo6kURb/T9mqsi
	 tC2gvuZLrsodgL4oOj7TkkS9PvSVcgulxFhtK9zQJYNArZz9N8gSs/MGaM5M0prpR1XBu
	 SSlo5aPxQRmf/mwirsgDbfkO6qqEe6rGWfD5RxzYBJCyMGHvH/oZOoPVPg4TccSKEUijS
	 zHUNSfcfknLajdXHo6u7eq0OVtwCBXcOiprJitCTyeDzLuhXYz8OmHixAokH/5jA8Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtOQxEy4;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED785606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 08:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED785606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtOQxEy4
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f72a5670c5so60567645ad.0
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 00:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798791810; x=1799396610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zm1SzDeRC7cc7GdyeIqNmI/Jk7/pX7EE3SHjwbUmnVw=;
        b=FtOQxEy4V63gIJ/xo1Mfy6EYXMxCUmXuvCoy8lvhxsRnvm28/POnkj5WcjQzujSGpu
         inlrpo2hZ52d+4TiZob4QfiZKhAkSavQyNoKUosXcS7Ksc9qrh8u6ewofP76szzttOmE
         AasAyj6DdP+cjNbOPGcrcfqSEuIL5mg8kDig9SEqA5wa6FrAV9wMsPyWD3rIwwZGuhQE
         g+oMlGDQnfz8AVVnBTa8chrgmNuqUCqq8ieyM1kflDe8BS2moJFfhmUoUpP0DrJPisWU
         HnCnnjfx6qktrtHEwsMor/ePplsOVSHcD2TGEaZOlR2wFFej/P3VLM11lF74mqVv0gVP
         fFvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798791810; x=1799396610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zm1SzDeRC7cc7GdyeIqNmI/Jk7/pX7EE3SHjwbUmnVw=;
        b=Q4eVO8eh69kcrvFd0GfoYObRGxS8QYOz1qF3wPDqmV8VMMyZYTINPVzVow8FHZXKt3
         qYIKk6U6zaxuwwzFC0fkinqnUBMNpVCmvtrPhE78I737qnV293XzOrjXyiq/ngl9zSRI
         +ZAx4srFk/w8FZl6Y0Uc01sCRZCXwQIyC07jsKHpyNjbJ7w+FMkM5z6tC1Zl0vQOot1u
         LZvtuIucbjT66W3nUzq4jDD2xnCGTU3tERyCaz0RhlYEpHuJpEmvBRBbuZ6CM5Ewb4td
         jXpy2uDgzvXBlpsfVSzPHcaUoAMbHpyeCVhDLVDfTCyX1x6F/ZWq2rWp/5S59AKlT0e7
         o8IA==
X-Forwarded-Encrypted: i=1; AL+hErEPpZ+AxDrZq/c4j7WUyg13PF20E6WYktOThmKhmhdtB8AQ4RkXXNnnLygKVbnGaADa5EE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuWj8lOIGgd0sh2w7NfGisvDaetNGW7nYRegElNn3P1UIQBQ76
	L5bWg3Cg5VD2Ewq7brB0ljNG+1U2OgiH+qpqgPhQBR6d1BGcQdevfZm+
X-Gm-Gg: AZFdTZfbSEkMG/Mao42FitrAQA754ueU5gzHOHs4xCxRIBcnIl33UsEM0tDhvfHhQ+b
	BmjVBBzvcoYTSi9qs+LI23nX5rfFS7oTOsLWKyGlgpURer1UnJ0etvJWffMYTFGZeL64uHOH34P
	QOhcIHXf3H7lAzgExd31Q0Yxr3hv7frNlirDXdbDsRnhGtqgN/AyrLf7YT5oC64ewvB4Gt02KIV
	XBWtC3RtCAgKsO32A0oIQII1WsGFDT8jQhFnd2B55GFfw7yfrJlxxjp4zXoyCmNl6+xhU8L3Lte
	t6F1OjAt7KoQDpCZp+9nLmoRzDjeXu48mu7iGZOebBnZvJbXIHoMNdG3zsaEqGzMugQ5kBCJXae
	xGK6imPBtoAb/JhVVArMfmR95rFvEhYs4bOv7OavI+Ie5n+BXbVu+QK7lkA6wjEKPnSQN50XYYK
	gqk3BO1GekTnxjyGg1aPYLyYeeRhh4c+41UHrKE9vCmHyTNA/amdN1XuJM+4GFnE2CeKyvANlU1
	w1BJFvRm8j9ZNw4hYveUAkyj4oG6rIp8OMrIQO8C2Ej8IuOjcrRIEdbI8l8Ty5D8NMuZr53NXFx
	iInaOeXhBdtZFeaXNRoUZnRXAmgdngDWtGD5cLuy+opdxz1Y9DovRCdsojHjsdoo4aYb3YT6jpR
	WVn1I
X-Received: by 2002:a17:902:cec8:b0:2f5:9a67:c166 with SMTP id d9443c01a7336-2f7723811camr280933235ad.56.1798791810139;
        Fri, 01 Jan 2027 00:23:30 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f78464155bsm199365105ad.0.2027.01.01.00.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:23:28 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: io-uring@vger.kernel.org
Cc: JT Wang <skyman-wftw@hotmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	bpf@vger.kernel.org
Subject: [PATCH] io_uring/bpf-ops: return -ECANCELED when loop_step is cancelled
Date: Fri,  1 Jan 2027 16:23:20 +0800
Message-ID: <20270101082321.3733495-1-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: JT Wang <skyman-wftw@hotmail.com>

When the kernel cancels a loop_step program, for example because the time
of its may_goto is up, the program returns 0. For loop_step that is
IOU_LOOP_CONTINUE, so __io_run_loop() calls it again. If every call is
cancelled, this goes on until a signal interrupts io_uring_enter().

Commit 8a8910aa6ccf ("bpf: Let a struct_ops say what a cancelled program
returns") lets a struct_ops choose the value and kept 0 for io_uring, as
it has no member that returns an errno.

Return -ECANCELED for loop_step and pass it on to user space. With
IOU_LOOP_STOP io_uring_enter() would return 0, as if the loop had
completed. Other unexpected values still give -EINVAL. A program that
returns -ECANCELED itself now gets -ECANCELED instead of -EINVAL.

I tested a loop_step program that never leaves its can_loop loop. Without
the patch it is called 8 times in 2 seconds, until SIGALRM. With it
io_uring_enter() fails with ECANCELED after the first call, and the ring
can be entered again and the struct_ops unregistered.

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Fixes: 16a4ef70ff73 ("bpf: Cancel the program when the time of its own may_goto is up")
Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 io_uring/bpf-ops.c | 9 +++++++++
 io_uring/loop.c    | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index 419a515a3..3699f8519 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -274,6 +274,14 @@ void io_unregister_bpf_ops(struct io_ring_ctx *ctx)
 		io_eject_bpf(ctx);
 }
 
+static int bpf_io_cancelled_retval(const struct bpf_prog *prog)
+{
+	if (prog->aux->attach_st_ops_member_off ==
+	    offsetof(struct io_uring_bpf_ops, loop_step))
+		return -ECANCELED;
+	return 0;
+}
+
 static struct bpf_struct_ops bpf_ring_ops = {
 	.verifier_ops = &bpf_io_verifier_ops,
 	.reg = bpf_io_reg,
@@ -282,6 +290,7 @@ static struct bpf_struct_ops bpf_ring_ops = {
 	.init_member = bpf_io_init_member,
 	.init = bpf_io_init,
 	.validate = bpf_io_validate,
+	.cancelled_retval = bpf_io_cancelled_retval,
 	.cfi_stubs = &io_bpf_ops_stubs,
 	.name = "io_uring_bpf_ops",
 	.owner = THIS_MODULE,
diff --git a/io_uring/loop.c b/io_uring/loop.c
index 234045916..edaee56d0 100644
--- a/io_uring/loop.c
+++ b/io_uring/loop.c
@@ -47,6 +47,8 @@ static int __io_run_loop(struct io_ring_ctx *ctx)
 		step_res = ctx->loop_step(io_loop_mangle_ctx(ctx), &lp);
 		if (step_res == IOU_LOOP_STOP)
 			break;
+		if (step_res == -ECANCELED)
+			return -ECANCELED;
 		if (step_res != IOU_LOOP_CONTINUE)
 			return -EINVAL;
 
-- 
2.53.0

