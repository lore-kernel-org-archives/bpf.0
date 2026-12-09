Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844046;
	b=0xkdlluUoedw2uqGZOOpvL6bGOLc/8QYuAw4WB7hd1UaVBYMqBmAVzjLPDKhQ+L7hpbn
	 AmKb9q8fd2BnRVpfi40HZzTFcewjee/3sc1bnmf3FVVm4zRmU65IJ70FO+brbzptdBzBz
	 U63Lvvg83Yz1VpZqYbrddfQRsn5XMojQpUsbVpIoVIFCB6Szs690DR6pO+a1dXbK8PgNp
	 Hg5yPFfhO/+hiBs3OtzoILqWm4joC6kz9Iyn+OXAsZW9pSV9iG2OMnchX2DZbFWUrUfVW
	 i6IoGUCzsk6Id3Jw88IPxPn98R7KrNftEtDo/4A7VoKWAbmqqPQgNIL/GmgyUvHHdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xmDckoFHMMrE2qWhTP7GOQv6EorBVG0pOel0LnbL6po=;
	b=GVXmyebioLy5u+WUAG2XY4+BHxuR9wJxnLZbZtOC2haSOzXW0wcHtB/rbrqvYW5e8sc3
	 zCaDbOpO8b6ShbdJXIPcvQljz3So+lZNHFYLz9UlObvtQi/bKqk2Gech+HKAG6nrelbNi
	 yzNoczKxwUSh5u6E4782gXf4OkWwRNO4/VZi9NavfAuxS+z5sS6W4KSiT9QMPOYgSDYR9
	 zrvdnyYVMRaPn8H5dTkHNH2NdgRS3AntrzSnmKva09vv7wUOOL4hHlyHCLdaoVvM9J+Jk
	 u80GeqD4rCcTId+W1SDTYSBzS6ogjuSyw7TgH8e4jjFUbBhiRHRT/CGx+k1L3ZaesVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vt8JXVrM;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E1F606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 19:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vt8JXVrM
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6df5e315bd1so1191874eaf.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 11:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796844044; x=1797448844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xmDckoFHMMrE2qWhTP7GOQv6EorBVG0pOel0LnbL6po=;
        b=Vt8JXVrMmSLiri92eJbY/O1jHBFxhpY6DUDJNAxk6b+dJukotHsjf1jPcFR9kAqXba
         /s1TUSrj+2PGhLpq+RQoGtisGL/Eux43UlGXO42VRlMKsI75/LHUmw0FKQzj+zEz5wlW
         ycgqc278x9lgwF/2oNRAs3gle28MMqQV5It5lprulV61uuau3x4i0Yb8Zxe+QwtSrXUO
         noV+71E7c2MVdMJtVTJJiLt8gQRRe8z9flPm+c3bzhU0Z/AxIHHipMwogE6OksyrY13s
         7HvxsAP2ObTeFguFqfOOdGfG6RaWgO/faqeq0odVV1r9VlcXrcNc9ucJjiw643qadZMy
         XlHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844044; x=1797448844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xmDckoFHMMrE2qWhTP7GOQv6EorBVG0pOel0LnbL6po=;
        b=vHobbqPSoFMrnA7/UJOtXnwV76e9afZ9LMXcCBtP0WtDvFouxZuLYtDQJbs/rTXiNc
         T+lsxFr1u+eAP/IfAP+ehPxDGz1gN2IYrBEiCC+IAzV4X9pY790grQtiO5KT35Y1nKUh
         TMjf12NtBSz7PvB7XJ6m5vnqofuMIaT+QDgZ2kGO2BgJ/8uJg6LRlhBTTrRtims4IgnO
         fYnpqS230AXu/QHkgRc0LRBB50tj3ZrHlb2saYTM1qHKq5RFQ7P/Pce3gqDeyI9DVQ5a
         08Yj5BTercEC4dLCrrxjQmUBBBorj5Q0sidLO6WIgLR3PWgRh8vRO/bdg0Cuqx+gFUtk
         6WCQ==
X-Gm-Message-State: APuU4Z9UoG+cbVntjQJY7PYPnGqDJwiWJWa7KAsvQwpHgY6hvjL83Wf8
	K2P6411kQB1bYTUc/K1gM2J85hfRzERiIkStJdcJkJR9wIOjH8bYK36B/tAvGgZDgB8=
X-Gm-Gg: AZFdTZcr9luziG1PuarRk/P53R2oc13zsZlwCY3zaQ34PmvkCE2T+CWALkJFzgzVXdB
	ez7x2QrNYS8umKY4M1wEpC+vWZjFCfLnmY/j/3n+1mugHZdzW7pC8y6jRyYI0eTg0ZHiWRm0aQ4
	jYtjfIeS+WueozKIDo1dYkM30RIHbmZE3xeqmwNPZR0zxh4AdjDP14ufG4FBkDiL4Fnk8jaIzjF
	tIpTWFKti12XOQfPJ5K5FbaX7TJAs4ENZYSn3iMUO/mPjoWvhayJW63md3woGK6lEkfRWtuddWn
	hNgW5e75McvaY09uf/XC/673fC81MahOxZ2rXI99y7jIRyezGBYrYplR8lrP5p9PpHHZSar6nBc
	Fmx+dZz1NI1XYDSw+SBvoLrxIuKGoujmQe6qEX86Yy0/+z2QQmr3Mtcsvf3kaeNXARf1/zobP1D
	CVEINFTxYLj230S2I8hwu+YeMqxIYGfKgYmvmlcagr75KqVDgMa8D4C8+evW8QINOdtO9nL19Zr
	YZ55rdpu954hUS56z10VcJdvFfdS1joO5F5NtVrsDnMfSHHm8PM6FtFuNnaOTEkN0nB9/em3Hge
	IXownVhRo1j0Qh9xNN1RmaJ3w1wYPGRrJhREMmV45fKvA7Bi2q7+RSl8iF/XYDUwOfgz/rUjgWL
	g1d/aFBU/O4LobMenm2XCWxZ57pNYAdlnh5dy8usx6n3ZZdbHdIELZ6KkZqb2kLxifX8=
X-Received: by 2002:a05:6820:83c5:10b0:71b:d171:2803 with SMTP id 006d021491bc7-71c29bdb320mr2085356eaf.90.1796844043933;
        Wed, 09 Dec 2026 11:20:43 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0647f2bsm2628254fac.8.2026.12.09.11.20.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:20:43 -0800 (PST)
Message-ID: <1f87249c-dae8-4536-bbfd-8030adbeb52e@kernel.dk>
Date: Wed, 9 Dec 2026 12:20:41 -0700
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] io_uring/bpf-ops: closing a stale BPF_F_LINK link
 unregisters a newer ring's struct_ops
To: Phong For Work <phongforwork06@gmail.com>, io-uring@vger.kernel.org
Cc: bpf@vger.kernel.org, asml.silence@gmail.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com
References: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 11:47 AM, Phong For Work wrote:
> Hi,
> 
> bpf_io_unreg() ignores its @link argument and ejects whatever ops->priv
> points at.  For a BPF_F_LINK struct_ops map the map value stores a numeric
> ring_fd, resolved with fget() on every .reg.  A caller can therefore:
> 
>   1. create ring A, put its fd number N into the map value, create link L1
>      -> ring A installed;
>   2. close ring A and let io_unregister_bpf_ops() clear ops->priv;
>   3. reuse fd number N for ring B and create link L2 -> ring B installed
>      (the same map is still READY);
>   4. close L1.  bpf_io_unreg() runs with link == L1 but reads
>      ops->priv == ring B and ejects ring B's registration.
> 
> The old link must not tear down a registration it never made.  I have a
> standalone reproducer (raw bpf()/io_uring syscalls, no libbpf) that
> demonstrates this on 7.3.8 (run in a KASAN lab).  The affected code is identical
> on current master (b83b037f934e), which only adds the later .validate hunk.
> 
> Observed output on 7.3.8:
> 
>   [+] L1 installed map1 on ring A (fd 200)
>   [*] link M2 while ring A busy: -EBUSY
>   [+] L2 installed map1 on ring B (fd 200 reused)
>   [*] link M2 while ring B busy: -EBUSY
>   [*] closed old link L1
>   [+] link M2 after closing L1: success
> 
> A possible fix is to remember the installing link in io_ring_ctx and make
> bpf_io_unreg() return early when it does not match; non-link registrations
> (.reg(kdata, NULL)) keep working because both sides are NULL, and ring
> teardown still ejects unconditionally via io_unregister_bpf_ops().  Patch
> and reproducer are attached; the patch is RFC/untested-build, the
> reproducer is tested.
> 
> Requires CAP_BPF + CAP_PERFMON (struct_ops prog load and struct_ops map
> creation).  Not a memory-safety issue; impact is a silently disabled BPF
> loop registration on the newer ring.
> 
> Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")

Looks like a bug, can you try the below? Caveat - I did not open your
binary attachment, always send plain text attachments.


diff --git i/io_uring/bpf-ops.c w/io_uring/bpf-ops.c
index dfa93144b090..419a515a3a0d 100644
--- i/io_uring/bpf-ops.c
+++ w/io_uring/bpf-ops.c
@@ -180,7 +180,8 @@ static int bpf_io_init_member(const struct btf_type *t,
 	return 0;
 }
 
-static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops)
+static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops,
+			  struct bpf_link *link)
 {
 	if (ctx->flags & (IORING_SETUP_SQPOLL | IORING_SETUP_IOPOLL))
 		return -EOPNOTSUPP;
@@ -195,6 +196,7 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops)
 		return -EINVAL;
 
 	ops->priv = ctx;
+	ops->link = link;
 	ctx->bpf_ops = ops;
 	ctx->loop_step = ops->loop_step;
 	return 0;
@@ -214,7 +216,7 @@ static int bpf_io_reg(void *kdata, struct bpf_link *link)
 
 	scoped_guard(mutex, &io_bpf_ctrl_mutex) {
 		guard(mutex)(&ctx->uring_lock);
-		ret = io_install_bpf(ctx, ops);
+		ret = io_install_bpf(ctx, ops, link);
 	}
 
 	fput(file);
@@ -231,6 +233,7 @@ static void io_eject_bpf(struct io_ring_ctx *ctx)
 		return;
 
 	ops->priv = NULL;
+	ops->link = NULL;
 	ctx->bpf_ops = NULL;
 	ctx->loop_step = NULL;
 }
@@ -241,6 +244,8 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 	struct io_ring_ctx *ctx;
 
 	guard(mutex)(&io_bpf_ctrl_mutex);
+	if (ops->link != link)
+		return;
 	ctx = ops->priv;
 	if (ctx) {
 		guard(mutex)(&ctx->uring_lock);
diff --git i/io_uring/bpf-ops.h w/io_uring/bpf-ops.h
index 0b6d7894915e..0e27927ac860 100644
--- i/io_uring/bpf-ops.h
+++ w/io_uring/bpf-ops.h
@@ -10,11 +10,15 @@ enum {
 	IOU_REGION_SQ,
 };
 
+struct bpf_link;
+
 struct io_uring_bpf_ops {
 	int (*loop_step)(struct iou_ctx *, struct iou_loop_params *lp);
 
 	__u32 ring_fd;
 	void *priv;
+	/* link that made the registration in ->priv, NULL if not link based */
+	struct bpf_link *link;
 };
 
 #ifdef CONFIG_IO_URING_BPF_OPS

-- 
Jens Axboe
