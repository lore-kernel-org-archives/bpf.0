Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892391;
	b=bg6PX5/fNfLPBOoUx7W/lPkTiW96R3MFYjKlfCGQ7rpeClR1zB+vTupXF34WGkWwWKZh
	 5ga2PAG85pCablPwMrhhruWxON5X8ffkvYdU6TfAVAuMfKlW45uqf5Gf1+VmW4FAeObOC
	 3pCJL4W3Tzr5lneREP2pRdyQ4w2ZfZpnf51TIYeh5Vm4pOJSNhhtxp4K61bIL5bzvijq8
	 cFfK6QCols2XaNJF6stXlnbVltWmP2LNa6dYp14AbkGDTUAP5NbFTwc6n3YHxTsU6Mn+G
	 kMHgPTF0XWIOs0Jaiqr7MybTiZlCXFqqX+HBZN56FvS66LsaEqBcG9dj7yEB3OPUHRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QIUC1+MSdLbXCNoyClFVI5uUVSBEn8uFTfyBue8GbIw=;
	b=5r7XRNJkhhaHVCA0SDqpywH+z1+L3VweIFxEol5Yel5IRM/q0AK29/TauT8ug7xrN93z
	 L++ZuTfiLbGJY6hSJgB/LLLs4XMauAUXMivnbvxop2DEUE9CNcgtU7ffXA0wbT+UDStrP
	 w+0o2Pmk+5rytRF/Yj37ck++TPaZycjikWASLVXvcJqz7C1pJMWpGV4/u0IwVHAOKkohz
	 hv2yesKnSycEPiiur+tnJI6MmWxIz0Cd87C+eBeij7bqhppDXJwKOyWjJUYBGXzF0u8Io
	 z74CieFF44yE1eJhacjudOIy+xwkm3IWh61YNNlSvBwHOUE9hUOTeEPg5clfwAXN2Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6fyhxId;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC2F606A330
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 22:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC2F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6fyhxId
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so98693f8f.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 14:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797892389; x=1798497189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIUC1+MSdLbXCNoyClFVI5uUVSBEn8uFTfyBue8GbIw=;
        b=K6fyhxIdWNCTEgzswF0U+KwP0HpmkqGAZIqiS9ePbZ/d2UPpfDveqghLjSCezNcEbE
         abiPMYFn5CAwP3/lUQIdlDtvfJlUXiBMs7nEk4m6yO7sO6zHv0PUcxhZy1qpOnoztcvV
         RUD55D2pFNBtCX7ZXFYlBB2CpfLt4IsftpJDPnaRzUbR6sG6TlWHR/906qoAlykZhFrS
         dgkdGaX6PxOxCLykWxYGDcW/phDx4bFum+sjKcDSVVcuaSNndD2eH3/Xv8yuUcnauLUl
         ewDqHV9U+0taGKhORRS0q6GBwtL5vgee7l9vrDWvErvlXI3AR6/4EwViCqKNsSMF9Glp
         hMSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892389; x=1798497189;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIUC1+MSdLbXCNoyClFVI5uUVSBEn8uFTfyBue8GbIw=;
        b=Tx/icCl3p8Ujbp11YXdL1kM7uIPTw7laWXsZsPq4dLRotRwpIYdiluJ9wSuiTe9ZeE
         iEF5rmJ2aNqUDdwwQEux4Kirn7sToHhjnKFLvj+pVx3nsGe/DHpDIkB9tfggMNICCFwP
         hAYb+G2JnSyLLgqaLR7B8JtGCZQSJEgBr7ciltOjy7WA+CntKuR+Q0QubT/3ogOtDg4L
         szugWNkBJn6LiAKGg4+Fv0bfxkxVgH8FzB05eqalnIob2CLh8AH7Ghz1zmP189MUeyqZ
         rXICs5DKVFTKLP33Z0Svd3a0NOz07/McstrbXK+JwH4LKS6YlYoSsI+gvJ/iVBNEkofz
         b1CQ==
X-Forwarded-Encrypted: i=1; AL+hErF6ebuCivHLnRqakN+eCK8JsLXBPx5EdhY2pUT/bYCwKlLpmn6/KlbURi4h6bsNe3VlwsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv3zTzZxFTa/Trli9xGCQUOV7dsM+PGotcCFk1NN7C3AbAUpgj
	Csaj2r4nyBoBqI7m6r0vjSDGPdogEU/NlNQ5RSqCxVE8wzIO+k7KCioq
X-Gm-Gg: AZFdTZcY2lzLrVAwDO/cIAE8tozXGseBke2gQNLHr77O6HqM79qLt3KiJ3OEO5nBDYg
	fx5uHJF540dRo6meLGQPExtaLYkLCGiPwJKevFN3E8N6ip05eVDpT3NlHFonddC2IquUfpScuJc
	NQ93wXHf1kQW589m+NaGSdCQBU5WYoJwyslnP/DHIq8iRDZVkPfBFqajKIlvOBVbrQD5O48Z6c1
	L3GeAS7pPbwfqczP3tiNMU3Z9tdPAtXWm+WfXTH692sE9qDw3C8msGdoe6GGt0xlkxp9tuPNfh6
	GR4euxUNqXw+faQb7DWZg7+UFKfuCIYZYIQB/CC2ly9pbs1H+IxkeEoFl1rCaMPV3mvcImsytmk
	dL2fUrwy1rrfkGdOmua4kmqgXLyKhnNH1Sy2dvSuZYoVjQKCk5iifv3nMNRA+xJV8ChJ+nht4tv
	mBHQPZjb5/4MuAyfCVdR8O6f4fjmy+FWz32jQpqRaoEZj/oPF9LFb6I42VnYw54N/uLYRoQnKcW
	gvTghu4l5dfZJClvUtbXMluvF/l5YWM1/T43Z9R1XHyAfVi6yZ9dT0sVCIZKq412vksby0iz+kH
	pZj0k8LP0oLMz9QDrs571D4mXFK+6/IvS44phq8QZzfv1ZZdeGOPD5KSdNHctOstS26UPSeyt/d
	uAYgj0Kbf4uMzT52QUk5MkgQy6K0YMoM5AMJAA/MCj1aWJ+SolEJxgCjYog/FLRFZnk5MyYp3qA
	wsMhVbBUDfQYMtrgvNVecLxNdf
X-Received: by 2002:a05:6000:4516:b0:4ec:c9bb:383d with SMTP id ffacd0b85a97d-4f00dc0263cmr86312f8f.26.1797892389009;
        Mon, 21 Dec 2026 14:33:09 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm20136340f8f.16.2026.12.21.14.33.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:33:08 -0800 (PST)
Message-ID: <926da849-702c-4664-83e5-e7c176e9706c@gmail.com>
Date: Mon, 21 Dec 2026 22:33:05 +0000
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
Subject: Re: [PATCH 3/3] io_uring: defer fput for bpf_link files
To: Yun Wang <arsenova@a7snv.com>, Jens Axboe <axboe@kernel.dk>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>, io-uring@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219034738.2729132-1-arsenova@a7snv.com>
 <20261219034738.2729132-4-arsenova@a7snv.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261219034738.2729132-4-arsenova@a7snv.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 03:48, Yun Wang wrote:
> Commit aa001b5a2660 ("io_uring: put request files before posting the
> completions") changed __io_submit_flush_completions() to drop normal
> (non-fixed) request files of non-shared, non-reissued requests with
> __fput_sync() while holding ctx->uring_lock, keeping io_uring files
> deferred because releasing one takes its uring_lock.
> 
> Releasing a BPF_LINK_TYPE_STRUCT_OPS link attached to an io_uring
> context has the same problem. In io_uring/bpf-ops.c, the established
> lock ordering is io_bpf_ctrl_mutex -> ctx->uring_lock (enforced by
> bpf_io_reg(), bpf_io_unreg(), and io_unregister_bpf_ops()). When
> io_req_put_file(req, true) drops the last reference to such a bpf_link
> file under ctx->uring_lock, __fput_sync() synchronously runs:
> 
>    bpf_link_release()
>      bpf_link_put_direct()
>        bpf_link_free()
>          bpf_link_dealloc()
>            bpf_struct_ops_map_link_dealloc()
>              bpf_io_unreg()
>                mutex_lock(&io_bpf_ctrl_mutex)
>                io_eject_bpf(target_ctx)
>                  mutex_lock(&target_ctx->uring_lock)
> 
> This inverts the lock order to ctx->uring_lock -> io_bpf_ctrl_mutex ->
> target_ctx->uring_lock:
> - On a single ring inside io_run_loop(), submitting a batch that drops
>    the last reference to the ring's own bpf_link fd immediately
>    self-deadlocks on ctx->uring_lock while holding the global
>    io_bpf_ctrl_mutex. Because io_bpf_ctrl_mutex is never released, any
>    subsequent bpf_io_reg(), bpf_io_unreg(), or teardown of another ring
>    with bpf_ops attached (io_ring_ctx_free() -> io_unregister_bpf_ops()
>    running on a kworker) also blocks permanently in D-state.
> - Across two rings, it triggers an AB-BA lock inversion and same-class
>    uring_lock nesting against concurrent bpf_io_reg()/bpf_io_unreg()/
>    io_unregister_bpf_ops().
> 
> This was found while experimenting with io_uring BPF ops: closing a
> bpf_link fd with IORING_OP_CLOSE while another request still held a
> reference to it made lockdep report a deadlock. The reproducers for
> the cases above were then written with the help of an LLM.
> 
> When CONFIG_IO_URING_BPF_OPS is enabled, also release bpf_link files
> with fput() as is already done for io_uring files, so ____fput() runs
> from task_work after ctx->uring_lock has been dropped and loop_step()
> has returned.
> 
> Deferring the eject inside bpf_io_unreg() instead doesn't work: its
> callers treat the ops as detached once ->unreg() returns. Both
> bpf_struct_ops_map_link_dealloc() and bpf_struct_ops_map_link_detach()
> (BPF_LINK_DETACH) put the map immediately afterwards, and the latter
> then wakes up pollers of the link fd with EPOLLHUP. With a deferred
> eject, user space would be told the link is detached while the ring may
> still run its programs.
> 
> This defers every bpf_link file, not just io_uring_bpf_ops links.
> Telling those apart would mean inspecting file->private_data, and the
> others only go back to the deferred release they had in 7.3; bpf_link
> files can't be executed, so the ETXTBSY problem that the synchronous
> put was added for doesn't apply to them.
> 
> Fixes: aa001b5a2660 ("io_uring: put request files before posting the completions")
> Assisted-by: DeepSeek:deepseek-v4.1-flash-1214
> Signed-off-by: Yun Wang <arsenova@a7snv.com>
> ---
>   io_uring/io_uring.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
> index e04c8690157a..e1f984b6d97b 100644
> --- a/io_uring/io_uring.c
> +++ b/io_uring/io_uring.c
> @@ -60,6 +60,7 @@
>   #include <linux/security.h>
>   #include <linux/jump_label.h>
>   #include <linux/kcov.h>
> +#include <linux/bpf.h>
>   
>   #define CREATE_TRACE_POINTS
>   #include <trace/events/io_uring.h>
> @@ -990,8 +991,12 @@ static void io_req_put_file(struct io_kiocb *req, bool sync)
>   		return;
>   
>   	WRITE_ONCE(req->file, NULL);
> -	/* releasing a ring may wait on other rings, keep that deferred */
> -	if (sync && !io_is_uring_fops(file))
> +	/*
> +	 * Releasing a ring or a bpf link may acquire uring_lock on this or
> +	 * another ring, keep that deferred.
> +	 */
> +	if (sync && !io_is_uring_fops(file) &&
> +	    !(IS_ENABLED(CONFIG_IO_URING_BPF_OPS) && is_bpf_link_file(file)))
>   		__fput_sync(file);

That's some nasty __fput_sync crawled in here. It's probably fine as
a quick fix unless the bpf folks are against the helper.

-- 
Pavel Begunkov

