Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813645;
	b=sNlgt3al3XM2waBoda0EBeQdeCw+y+aW4jyfUzPG3RVBhjxn8VaIEAgWrnXXpc9Juxha
	 iGW0M+Bs4YTVFro32kYDo0uITlITOtF3eLK3MfxZFpVx1R7Wehbbec9yHkYyKdnASS4zI
	 GKWo9D2sXtvZt397I4v40P7Fk20F6Q9zHkxwvlVgErCtOmp04erYk9faWT4B7Szh0Wt1Q
	 cJeiIXqIUqgMDs56Dzyp8tk5FXJLWeNqlEvsN/cYe5T6UOz9iRN9vgD0AGUoVsSVrifjr
	 2RM9MdNOWkfdyxeJBIGD+XS/ht6xbdNgbAv3cSX+EEJcAszjQwOaLqizFsXNZwl0y2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xu9qIdyZ8W5zcCFi4futK6PiZvqB8bWbLse5dN4aFZ4=;
	b=AYzTK2PoS8P2xGWkN9QlrE741dsdUukQlzsDEVdGTxMaVkoYMQV78/33pndxutlwg9oN
	 nXLQrZdSQRl6xjp8Kib1ynD4kUTEX0sESzjKEEHznDJtwhxYg8o/NocQ3rdj0bGhmebkF
	 XQDBmhXuk5vHE68Ln+vhNvgAoOpJEeasY3bGQN4+DEyohMPWG830ZY3TvY5Ob4Y2N53Nr
	 NICLkZOAx70afbgAlIjuVkDthQmzJM1KFZDi5wHTcCkS7R3UwfKzz5ahN9tS9M4MzGOS4
	 qZUie0hmGWMTKvk9XEkyKdh0nCYuifKgWmeJM5k3JydSFPNT0wUAHYoBs3tlMyKby3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCpWeLFz;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2B9606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 10:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCpWeLFz
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so5162525e9.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 02:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813643; x=1797418443; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xu9qIdyZ8W5zcCFi4futK6PiZvqB8bWbLse5dN4aFZ4=;
        b=jCpWeLFzMWHJSS9wD4jMrP0ZA86a21tJnF8piNod8wwpk0zNIHFgNmgVwiNCMoF00U
         sta50a08aCWQPzmRSJ6lEZQrk3bdK+fhurZwLjQu/CG01Myu8ZPF3xJwh6aCmnkFasmB
         R1FiU/9oGJXDJ/6uaG6ZYrYqmvSS1XM/kyx1EkJgVge/971LAud134yY1c2htJ2pDStg
         ld9Dm4/QHIesH6GeACr7NdbOJZ6xba45xmj0pgD/jgZQ197krbGeaVtfTepzRrEdBsPU
         xtUUg5S+MOT8Ujbkgnaw7aeBmKq/k9SGz3eEWdkEmlfbWR+H/4a4zd0JGZI2sPjYscVB
         hqUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813643; x=1797418443;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xu9qIdyZ8W5zcCFi4futK6PiZvqB8bWbLse5dN4aFZ4=;
        b=To5f1zI7b4EHNHkXTYL1fiwQ121eRyqgwy3JfAlYA7ql5jvrI1Y91lZm9LudYiK8F2
         jCFEwBpNZP0goXVOQpCQHmcwgI9PPsZX1igqEGuF3arPQMCwBzF5ugs/93iROdfykeET
         WowJ09l9OLXO5ZZSebjAz5pbfitfgdJW4qNa3Oyeqm1ZYUk/OZDG0RWZ01ZGfQ++MqfI
         XsaHs4npcKyuakJafyKSRKyOn82h55N6wRXGQgYe67C7/RlJyBZv9K/RI9yfTnTo4coB
         vYNVcixrJqu7r1sswo+7kE+SmM4rjpZq4krPzJq0X/qCylSpcl7bcd9wpgY2xRCFjrwh
         r2Dg==
X-Gm-Message-State: APuU4Z9+CKlyN2tA2b43tYb9GCjMubD1BW9KpCLClhRQhaD6BG3uMjI+
	e0PzKX9CJrapWrFkCGo95TW7s4j4MX4NmtYmO5hm2rbEyLQtsYYGsVUa
X-Gm-Gg: AZFdTZeK1EKpL7HsX0JueQfd8L+WfRLBgPeXMDnCrQ8z4A3VmJY1Faw0WEXYweOBRoW
	skriQECUG3uCJWVda4K+cPT2Jz6fLXzRh9ARZUXbovb3Sw9R32pdwSrCK5vUTxqzyx19Rm7EzJR
	Epspaay7b+3iobWL86xCAYlsyn3ZLGh/sUjdx0luBa1FguOvujIJLGYjU01UmEqISlVlAt9eOiQ
	xPyfXcdSwgQsZxsDP51ApBGjs1vipBfHig7NRDxnKTme6/+soLHd1c5KFYzveZwgivrg74rai2j
	eBYWzkP4BBbGB+J6u9jlmKVXBH1VtEV4OIAjZSEQ3L23G4CbJFxRwjXZeDM/Z4wcI5AQOaVJuZo
	0ethqYGwdX/K6E4YYvdP/ynxt1/4aC3dYjUVH8Hxy6muZDmF9ovMS2zTi9syeTLgFsFV+BLD5AI
	5cRGwyD1bE9HcvyLblW2jnUGpMVRfTJYaxffx/EzGz1HxR7Fu9CT4gGyag8jspzYkuG835OgDDr
	2A1UEiAOnk/Z6/FFa8n4C22B3zviR9s8Jf/ODZg+VIc4l6EvFW1q9LWo8ykKjsmHNUF5Xy1IYjn
	ljVUyL8HFn8Bi4eXVMXNkjYsondx+kEec+hY
X-Received: by 2002:a05:600c:c4a4:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bc0ed28519mr48600105e9.27.1796813642889;
        Wed, 09 Dec 2026 02:54:02 -0800 (PST)
Received: from mail.gmail.com ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d087b9sm31888115e9.14.2026.12.09.02.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:54:02 -0800 (PST)
Date: Wed, 9 Dec 2026 11:05:52 +0000
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Martynas Pumputis <martynas@pumputis.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com,
	song@kernel.org, yonghong.song@linux.dev, john.fastabend@gmail.com,
	memxor@gmail.com, jolsa@kernel.org
Subject: Re: [PATCH bpf-next 2/4] selftests/bpf: Test BPF_PROG_GET_FD_BY_ID
 from a syscall prog
Message-ID: <axk2ECNtC2M9tIre@mail.gmail.com>
References: <20261209103133.599935-1-martynas@pumputis.org>
 <20261209103133.599935-3-martynas@pumputis.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209103133.599935-3-martynas@pumputis.org>

On 26/12/09 11:31AM, Martynas Pumputis wrote:
> A syscall program opens its own ID through bpf_sys_bpf(), and the test
> checks that the fd it returns refers to the same program.
> 
> Signed-off-by: Martynas Pumputis <martynas@pumputis.org>
> ---
>  .../selftests/bpf/prog_tests/syscall.c        | 44 +++++++++++++++++++
>  tools/testing/selftests/bpf/progs/syscall.c   | 16 +++++++
>  2 files changed, 60 insertions(+)
> 
> diff --git a/tools/testing/selftests/bpf/prog_tests/syscall.c b/tools/testing/selftests/bpf/prog_tests/syscall.c
> index 0be8301c0ffd..9dc9bd3fff63 100644
> --- a/tools/testing/selftests/bpf/prog_tests/syscall.c
> +++ b/tools/testing/selftests/bpf/prog_tests/syscall.c
> @@ -72,10 +72,54 @@ static void test_syscall_update_outer_map(void)
>  	syscall__destroy(skel);
>  }
>  
> +struct prog_fd_args {
> +	__u32 prog_id;
> +	int prog_fd;
> +};
> +
> +static void test_syscall_prog_get_fd_by_id(void)
> +{
> +	struct prog_fd_args ctx = { .prog_fd = -1 };
> +	LIBBPF_OPTS(bpf_test_run_opts, opts,
> +		.ctx_in = &ctx,
> +		.ctx_size_in = sizeof(ctx),
> +	);
> +	struct bpf_prog_info info = {};
> +	__u32 info_len = sizeof(info);
> +	struct syscall *skel;
> +	int err, prog_fd;
> +
> +	skel = syscall__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "skel_load"))
> +		return;
> +
> +	prog_fd = bpf_program__fd(skel->progs.prog_get_fd_by_id);
> +	err = bpf_prog_get_info_by_fd(prog_fd, &info, &info_len);
> +	if (!ASSERT_OK(err, "prog_get_info"))
> +		goto cleanup;
> +
> +	ctx.prog_id = info.id;
> +	err = bpf_prog_test_run_opts(prog_fd, &opts);
> +	if (!ASSERT_OK(err, "test_run"))
> +		goto cleanup;
> +	if (!ASSERT_OK_FD(ctx.prog_fd, "ctx.prog_fd"))
> +		goto cleanup;
> +
> +	memset(&info, 0, sizeof(info));
> +	err = bpf_prog_get_info_by_fd(ctx.prog_fd, &info, &info_len);
> +	ASSERT_OK(err, "fd_get_info");
> +	ASSERT_EQ(info.id, ctx.prog_id, "fd_prog_id");
> +	close(ctx.prog_fd);
> +cleanup:
> +	syscall__destroy(skel);
> +}
> +
>  void test_syscall(void)
>  {
>  	if (test__start_subtest("load_prog"))
>  		test_syscall_load_prog();
>  	if (test__start_subtest("update_outer_map"))
>  		test_syscall_update_outer_map();
> +	if (test__start_subtest("prog_get_fd_by_id"))
> +		test_syscall_prog_get_fd_by_id();
>  }
> diff --git a/tools/testing/selftests/bpf/progs/syscall.c b/tools/testing/selftests/bpf/progs/syscall.c
> index b698cc62a371..a8145976ff78 100644
> --- a/tools/testing/selftests/bpf/progs/syscall.c
> +++ b/tools/testing/selftests/bpf/progs/syscall.c
> @@ -206,3 +206,19 @@ int update_outer_map(void *ctx)
>  		bpf_sys_close(outer_fd);
>  	return ret;
>  }
> +
> +struct prog_fd_args {
> +	__u32 prog_id;
> +	int prog_fd;
> +};
> +
> +SEC("syscall")
> +int prog_get_fd_by_id(struct prog_fd_args *ctx)
> +{
> +	union bpf_attr attr = {};
> +
> +	attr.prog_id = ctx->prog_id;
> +	ctx->prog_fd = bpf_sys_bpf(BPF_PROG_GET_FD_BY_ID, &attr,
> +				   offsetofend(union bpf_attr, open_flags));
> +	return 0;
> +}
> -- 
> 2.43.0
> 

Reviewed-by: Anton Protopopov <a.s.protopopov@gmail.com>
