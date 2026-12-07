Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645631;
	b=YSQoZ8ctCb+1Pv9HyF9DG0LilPXEu9M/Pl3VrLNDYCMbE6XLumtn1JqoKbtn+tbnG+Ol
	 E1ggrkS5dF93VcEyV0eQaTCGIq8p4dquCZ0668c83CC94uUbdq4FUkBG5z+gvwYy+EzLj
	 0A0HTEJOZuYKxEWUVlNJRXZ1QtO3iWMs177eYwHBrX77s3G53Fc6Ya1lVE5tU1Smn+ZLl
	 ROByWP47KspPbq4ltzygOAZ8L5Tb1n/KZ9TXNnbGf6hQ8GeBKnfEeg5ke6fwjHc3F6LZz
	 2j6Ru5KtaZ87HDljcj+w5pyeljkGHx+9ilirXHfjZ4051OfiATtxap4eToT/4ismFaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
	b=xsHn/qfXb9LP6Ccd17rfqIuaW4hRtRkiASFibCcIt311losgSGnZ895o3C6XFJ7tz1Dv
	 Q1HSYU4DgQ+PTrvypCAMUm3XsmagFV5687TGCbcTRRg99ZVKpQ1TA1A0UPNvvR5fCJlql
	 35trgfd1nZ3QrTVJSaeDBKvMJNH2Ey3HXb+T6zCRJVRKuVBI11950eFRfsVPPRvE0faBl
	 DVwhenOnp/cskrV7NApfdTMUFmBnI/sy5FM8V8fgno/lzl0BmU887R1wW+LfxqWdv8JfA
	 2dK95hwsb/KyxiTWTNEPoBexbWJ083TDUV8rz6y6tKlfey7hRb3H7pD+05lujk4xpjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="NKw/MlIZ";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68F3606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NKw/MlIZ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso3059868f8f.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 04:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796645629; x=1797250429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
        b=NKw/MlIZpJacZmlBDXiFJkR5baBWZV+/xeYDoh2T8bNqXz0GcOvJsztOGmN2MeoteI
         3InzMVe13Oml6G28XWmlAXVtXmCaXoqJDOZHW+YCw0i/nFd0Yx7qn8csXGwxmxL35ypy
         pcihJtDtvsgvuya51lQdltW/ksTo0nT8wF8dCNtye9GL+j1bDWfd4PObrA0D2MsX57o+
         zMVXVMk2DjWdG7Y3ZhesJNHu5QCZxV7JWwYoLPbyfEDl2wTRl2XsUBEbZiMdtrFuHRuD
         C7e6LUn6mOUhsw6W0D3W3pRx2OKKRtkhAAGU43fnlXKbFGu+zPqeWoh0u3L5JBjcgm9X
         jluw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645629; x=1797250429;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
        b=KUZNjmskHYvMSPqNRlybk50fXBgqe2eYHBCUfuMCe55lfCQdlY1qcqlObIu3gbrUYB
         S6NtEk633SC+nK5oYEbaeOyt+joL8o30ns+EtuMfjnSJHMCQFIFAvb/efCJIVccQz6Sw
         6AWrScPltz/eAHTbNNsuL39URQtc3F2Rm2Ar7S4vJoF1XtDZw6m1F7A2ngAraYrajlXJ
         bgO7TCxQ/vVkWpvsXNC60o8BOTYwvae8tiq/TidWbFHOSdS8ST6C7vpS0FJt39dLH9Oa
         KLJ/6C+Vn/TMo+LyfxJWVeQEKHP9/3bLZ7Cit8nUCGs3YGc2qZlyo93KaeyjYEUQNvyc
         PdVQ==
X-Gm-Message-State: APuU4Z+dNIIrwxetaKk/JGvXJxAD4UDZeHPe1Dv4MV3Z8OnHSvgz92u+
	x9ZHiPFQBFna5ubRD1TgDHKx2f2cfeFmvkCmft3JODaYRcHOPZ/eZNRYdTTyOifSoVY=
X-Gm-Gg: AZFdTZdXczszubQ5ClJncQPpOyvtM1lefUP/UIvj8nctWKV1ChzYCGJx1bBQiK9eqxG
	KzBCroOzkUw5B2YMQfVZDso+y+FKEQtQzcwryPA0SZuvGo/eG8Mc7RlgFJb5+E6tWCQY98MYyYe
	9EFmYEhCEMxVCzn8/GkSegPDbc3R165WDy9bX82kmp5u7RSl/rQsWCjICMTgrwT3yC1VunUbSvk
	Fo+587lLf+EGeFO2pMpWcqlRMxgVMWTgbreOupJ+NwaUDlSfRnV3zYqKHF395dZDONVWL9LAvkP
	pnCKpZpKcdglp4EsNkKIWqnRssayWzCzgAjGqiZIpkcv/7RiObomiO7uNeX8ep/SDNYQf0WLOd7
	C9Gf1DQvGHuqVmkCvLUk/Vh4/02ZoFdUBktQPBruLwtXzKNCC/Td0/AyuLw38ceihDiNg2OTZYg
	q5Pqgyv3lprtjbF5W6qQO3/0JC4kyTYdCTOEfmyRHJQOuBel3P+P7+y59TOxU7NdMytidcJOd4g
	DweyJ0ruk6rGdIZMlX2qCmBQYF0gsZzMffeFFWAl/Ci//KKm/tQBrB6OI+Q0rS+4lBxDDmOy0r0
	Sr8e9BnJgXdtAi+Itor4Ws2f++07WLfS/MBwRXL78u9xhtpiSFOEGbNUDL5zo7Vt
X-Received: by 2002:a05:600c:37cd:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bbeb8eca86mr206030135e9.28.1796645629288;
        Mon, 07 Dec 2026 04:13:49 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm23757094f8f.22.2026.12.07.04.13.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:13:48 -0800 (PST)
Message-ID: <9692cd76-c689-49f0-b2ca-b86bb89d0320@suse.com>
Date: Mon, 7 Dec 2026 13:13:47 +0100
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
Subject: Re: [PATCH bpf 2/2] bpf: Reject kprobe_multi links on coming modules
To: Chris Mason <mason@kernel.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, jolsa@kernel.org, song@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, rostedt@goodmis.org,
 mhiramat@kernel.org, mathieu.desnoyers@efficios.com, mjambigi@linux.ibm.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203202617.31741-1-mason@kernel.org>
 <20261203202617.31741-3-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261203202617.31741-3-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 9:26 PM, Chris Mason wrote:
> bpf_kprobe_multi_link_release() hits a use-after-free on struct module
> if a probed module fails to load.
> 
> get_modules_for_addrs() pins each probed module with try_module_get(),
> which also succeeds in MODULE_STATE_COMING. But the error paths of
> load_module() and do_init_module() free the module without checking
> refcnt:
> 
>     module load                         kprobe_multi link
>     ===========                         =================
>     complete_formation()
>       mod->state = MODULE_STATE_COMING
>                                         bpf_kprobe_multi_link_attach()
>                                           get_modules_for_addrs()
>                                             try_module_get()
>     do_init_module()
>       mod->init() fails
>       free_module()
>                                         bpf_kprobe_multi_link_release()
>                                           module_put()
>                                             /* use after free */
> 
> The fix used here is to pin a module only once it is live, as
> btf_try_get_module() does.
> 
> Fixes: e22061b2d309 ("bpf: Take module reference on kprobe_multi link")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>  kernel/trace/bpf_trace.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 7ad178c3d04db..dbe68a0805db9 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c
> @@ -2780,7 +2780,10 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
>  				skip_add = true;
>  				break; /* scoped_guard */
>  			}
> -			if (!try_module_get(mod))
> +			/* A failed load frees the module despite references */
> +			if (module_is_coming(mod))
> +				err = -EBUSY;
> +			else if (mod->state != MODULE_STATE_LIVE || !try_module_get(mod))
>  				err = -EINVAL;
>  		}
>  		if (skip_add)

The checks added in both patches are mostly an open-coded implementation
of strong_try_module_get(). I think a cleaner approach would be to
export this function from the module loader and have the BPF code use
it.

-- 
Thanks,
Petr
