Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813603;
	b=xUiqPPBCGleNQhIpfkGsar1gpIYCYsu1ki8u6H59zje+Rpgxa3Yt7/ltmLn5RdPUXLXI
	 wbAsUNNIXjU9L4zGpiNnEHzQvUHLdtFEd8Sf8h8gLFss8ONE8ULErWSze2COqPDDefUmY
	 fD4IprYojX5G0E8sUMLNqlZIYEJ8L9vJ3z4d5TDTGWCEi/64pXL6G17MoELwxUpVbziO7
	 q5eNdTKy1r16FdGdhB1zbfg8SArQZlAjxjw21564MDkMH8Odu2IGMqiVTGWlVw/pwecMW
	 myuMe+fkyGOOvZROIvXxKe4ZA6wlAVlVFqt1ZWsF9/EaneWgBH4YPPmqFi8rQeO4UEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=E04j7Mwyf6+rWozZHk2MNlLpHd61tkG29RfE0lOic74=;
	b=xQxme/4gTjQeizMf+BkPp5nr7biVSfaWdIMSDTTobPIvtkwWHja2YdEa2BdDAErT0cjw
	 FxDO94FNZeahynFg4FffhTr6NF0PJM832CiMF5/rD9w0bApIBXmhTmLJRtAV4YDjV96Xc
	 F2b/qAvYm2CTWq0DRpZR7g9lsQb7NYAhUKtydJ+/dQbia/MSRBhVO7rWOB72pheDtfcpq
	 QfWMDV4dOV7qdsektgrMCA5e4YIDCK2vk2FaXDRwUltdJ4RuiWVlyeEeUsTuPVPfXtFg4
	 k6NMr9h6js1SdSQUmkSNeQX2E172x/P4jeCHxUGytsvySF0i37q+HwGi/R9c432ZD6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkwKmrUm;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E51606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 10:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkwKmrUm
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so3174225e9.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 02:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813601; x=1797418401; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E04j7Mwyf6+rWozZHk2MNlLpHd61tkG29RfE0lOic74=;
        b=gkwKmrUmZA803w+e2PMqmCmdISkQVQuFbJqd8KzEn+b73V29pF0z4KQlP6xWbIdxCx
         FLg8OGSsJgF7XOyh4e45k/VA6xxmSbX6s/YF6l8yfdBzxYCIpXDgqTbyOKWFU3GBPe3s
         Tm2y/rTgcTJA35WZvWizpsU5QCestl1a2A+tNEehUpPu5gK+rrM8rJkNuy0S2j/DPt5g
         6KmZOiQOqBPe2vSUsE0DU/TQMGgCP+reHrQCjVpv9yNUEepzOZpC90CDq0ML+xIip93C
         yfZvkFiCBMTr5ehOjezi7eIxEhfNH6C3PfeD9uHJ1ug+7NDbCPAUrk74pDpMw7qAF189
         +lQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813601; x=1797418401;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E04j7Mwyf6+rWozZHk2MNlLpHd61tkG29RfE0lOic74=;
        b=xJNXiSWSU2NLLbvJ7v2fV5Ps9Xq6wMvOmuKQdEwzckIoLFCKRatXPeEzi+ploIB4fa
         2sbaLe62QRDq0B23AOu1GCmlQFAsy/IuptQHGFdYbNYYb2+Ruaw5Bu0IHpj9ycNlFO0S
         PQQTC7l1Fw7sgSkCm6j3LKr/21DccfItnQTm186ylSRl4GltSB/jRBui5DzTw5WI+tbP
         3fao7dcqd/qMgwoOCXP826O3xHmrn5HNOtEgd3McxzhzhAUC/1AVPE6Ksc8/cHbZck+d
         /obakH53GELPZP5Mqrc5G6XA3rtqEe1R6XciUjDPLNPPsdkJcNeXw+U+OTF9FumuOweE
         u4tQ==
X-Gm-Message-State: APuU4Z9/tcNLmH8iozsVN8lRpLRxrW34RmZuyrznOZERzaE/DiQbswPd
	hApRw8VWdxJC8H1uDgTJtBc/Sm/DMXDVaE1oNfxiaDD9GXfKSw7LN0ze
X-Gm-Gg: AZFdTZc+ZcMH4j/8Y/DxiEdYIvThQtKe9112hcKRL2QhF59Z78P5aaoLMc61Mu3kBNQ
	1bJfVLjQ+BMvgvewmuTrOvIj3vNvGFbVtQ3VGO5oCmkplXcQCtdlJ7EJhneZCZR8sOVKf243/39
	GbXYk46CrmotVMpfQH6BLejXSpfJbuzHA5DsHhWQv45qFLrSAwua/XRXJVGJJVJEQSCFsD3MmIN
	zNDG1+T0AoclySqHBLoF30gPjC+U210aUFjYlAcC052Acn7EXLd3a+MoGFEOS61mnfTfO5zVPjs
	uahODFh7bEymGtYER9EVK9MpSh1iAXOaVHL7Lam3bdemoA0vLwTS+Kpz3GvOcXjXOOjP3IT+fQ5
	NMGzHE0xwnuleKiGFi1Nfs5cYH7Y8uQU7q3zmdpWNK4bUj0iy4POk85m60k5U71hYKIutAU1h/8
	H5QaJfAtsuqYPSl/wMgXJsiYshfKzNEBye4J1OYaD8BnGFRQ/odbHb5wlzwWMq6OBFzqhas1Enc
	SA+QVWyna1EwWgYotAt9ESleFR976gPORG6Jf+EIVibcqwDOjDF2NWXGH54Tp4ieiys88aMpa5G
	p9m5rElkovr20fMkmzvxz8cdWfksWKGpyZEh
X-Received: by 2002:a05:600c:5246:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0ed1251amr49411955e9.7.1796813600834;
        Wed, 09 Dec 2026 02:53:20 -0800 (PST)
Received: from mail.gmail.com ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99d2dsm28620605e9.8.2026.12.09.02.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:53:20 -0800 (PST)
Date: Wed, 9 Dec 2026 11:05:10 +0000
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Martynas Pumputis <martynas@pumputis.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com,
	song@kernel.org, yonghong.song@linux.dev, john.fastabend@gmail.com,
	memxor@gmail.com, jolsa@kernel.org
Subject: Re: [PATCH bpf-next 1/4] bpf: Allow BPF_PROG_GET_FD_BY_ID from
 syscall progs
Message-ID: <axk15hMK0uuIp2sv@mail.gmail.com>
References: <20261209103133.599935-1-martynas@pumputis.org>
 <20261209103133.599935-2-martynas@pumputis.org>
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
In-Reply-To: <20261209103133.599935-2-martynas@pumputis.org>

On 26/12/09 11:31AM, Martynas Pumputis wrote:
> A syscall program can open a map by ID through bpf_sys_bpf(), but not a
> program. A signed loader that finds the programs to attach to on its
> own, needs a program fd to pass as attach_prog_fd when it loads a fentry
> or fexit against one.
> 
> Signed-off-by: Martynas Pumputis <martynas@pumputis.org>
> ---
>  kernel/bpf/syscall.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
> index b9cd3d50dee5..658b922cdf23 100644
> --- a/kernel/bpf/syscall.c
> +++ b/kernel/bpf/syscall.c
> @@ -6931,6 +6931,7 @@ BPF_CALL_3(bpf_sys_bpf, int, cmd, union bpf_attr *, attr, u32, attr_size)
>  	case BPF_MAP_UPDATE_ELEM:
>  	case BPF_MAP_FREEZE:
>  	case BPF_MAP_GET_FD_BY_ID:
> +	case BPF_PROG_GET_FD_BY_ID:
>  	case BPF_BTF_LOAD:
>  	case BPF_LINK_CREATE:
>  	case BPF_RAW_TRACEPOINT_OPEN:
> -- 
> 2.43.0
> 

Reviewed-by: Anton Protopopov <a.s.protopopov@gmail.com>
