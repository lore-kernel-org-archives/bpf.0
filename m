Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378752;
	b=Zdccu8DwjdpoM530MEUbb8huKCZG2k2HHk+32sjmFO938IA0WuA3Ih3cskL6PCKeLKnR
	 BFp8uHFWdvW0GUKwz/eicoX4pMO0KdUF72kWLd+lK0yIthyys8Yly/5FesYPdXbY7ILrB
	 PJMsfD/W3f7tS/QlaBM0+48+F0g84vTtMc0emPesVmxZgGCuDWadUgLY5czDj+8gJLzuo
	 RrJ+nBAvoSWhGnzflh+xTwj2XEZlxNXqzckL6v6j/xpK4H5hUwbFsqus1FNxDmvth5vBc
	 loe2pcnn9PHHMG8jW8tIlWdMYUHrOsony5uY9T8a764yviP7m5+coGGjls9Q9rvr4bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
	b=AcRyBg5gNN8CcwRYLw7cAA1rAb2jlLR7kYbls/2jikFBp2MK5NH0FR22vLPWQnchCrKe
	 RvU83zoxv6DSGy92qXWV/9Br/buwf9CevqJKW3GKRkOoyPyh7Ma3mxxSRlcEdMMcMdRxK
	 VYkfGGgQrZOdWK4gEEUN1TrFXq1R7xWXPaX58raSOOb/eVNlb1wD3ZuxKUtdfKUwTQHZA
	 WxARsU63sfIyuBvBKOv//fCbzEEtNYsUjgGnrHpTdLwCdYDYIobrznsyApqRUbUw5rd7x
	 IStY28Sop5Ig6B0str9BGbqQeF4sWVqOraE6XQFR18buTedCUpusMHZFemlzdsGkz6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rINB9CRN;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C47606A333
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 10:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C47606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rINB9CRN
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso6994205e9.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 02:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378750; x=1796983550; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
        b=rINB9CRNXpLkNVfW9Xbo/e3Kcsop1bkHUibGi6wQdkoDP3HCPR6df+jv+CkrIv1x1K
         JhxRh5CT7uxLkq8rDn3tz8dROYZC89IQVuKJlXzBW5XaZ/f6gsT3wk0/lYWI3+OgD/JC
         ussONPNzY5nsaAfJ5b1jFmFECdYmaqALFtlEDO0u37eaAS0MXrx9oUk63JdiZ2ILw0rx
         2IDU6CHkGcgKGyIFhgemWqp2dcw6629cMkcEQx0+VsPXbSeBxxCYzpOCiOW+76iu0ScW
         GE0NtSZnsqLE+5Ytst6AinSs+9vgejMH/E89wcb0XL2WGg89P85xtevtDB8AJlzDfCpK
         iRaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378750; x=1796983550;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
        b=Iz9otGEYh9sGywSdsFWRiiF/xmMFM1G+K7EgrNeVo0j5GGZFOMgJi5VBJQLH+gDZ+o
         UaTUr8OCw3xARV06x3AznQ5NI9dKGFZMLW1/g7C2N1aG0xqTcKCLZy7nYhc8kunJWo14
         kLiGCCX4VGoj0+qr6Ta3XEQLJAjDtpg9406ocO9QsNo7Wg1vd7Q370DCHgexTCN5nFOG
         8kFCjfITiiMx1A97Cvo5xrqgFFTBVtBiRucReM9HJrBq60BQBNAD3Ohw9hmhzDmMLygN
         i0RNv+TYK87F4Eo6XfjeXL/DGx6dx3Qrm03d0pIUnRwg3WgsCiLW9kOqA8wNYBLZpDdk
         SVWQ==
X-Gm-Message-State: APuU4Z+SOfCeUBuxJA7vnbW/KxOgJrdv+t5r8Wqb4f9HTd+BniYvcoMP
	uLp9K7EkFppddbJ5kbh2Du3ck3jwZOlU/oalPcF3ocd/ZqB0iAWX6gNP
X-Gm-Gg: AZFdTZf0Lhc9AhdFmgc78C5jPt/KKtBoC6qNY80x9+tPItH9wvRsL5f+w/AC4T9K05a
	luktLOP1tQnB7UyoFNTuLXIa7pX9MUm8NPi4ao/u/1Ij+oMV/qqtp41BS2y1sm5G45xolR1/GXT
	GzUUEL4uol4ZPQkvZ5I1y5ZA96BggP1Lo4fG1uC8XY/M1EGmq1vEhgP2EC8vJyMcU3WWvx/oTV8
	D0npdxYoIpxRA+U73waSdoOfmjr209vXZ+1xrV+J1y2kLeL0OoAOcsxN8Wt1TFy9UNEDevX9Q8V
	C0kxiHf8fvBnaOAsbi8xXVcmsr5A5QJMbZBpMQ7YMMCEWH22hnyEBGJ/mlyMNihqzFRYYrlOHRr
	/n943fx/CssHTm6yQso5xG5q2mvm1VS7pe3TsQeWYzTHmQU2H+NXrWWo82fzFedDuDIqbELCzCM
	6xJMD9QGzwl3u3Vcar8DDQFvMYjnPqyDyMgJoT9gKt+JmdoLwUoib/3bPlkHK/nOyaL0bHDpkyv
	sp/Avz7hr45eMHYYiMEPv/SU7u3Oyl5asfkSBPIBWXwFro//fXZRuo/YLMmxw==
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bbeb89563bmr25599105e9.16.1796378750321;
        Fri, 04 Dec 2026 02:05:50 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm4325016f8f.26.2026.12.04.02.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:49 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Fri, 4 Dec 2026 11:05:47 +0100
To: Chris Mason <mason@kernel.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, song@kernel.org, eddyz87@gmail.com,
	memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev,
	emil@etsalapatis.com, ihor.solodrai@linux.dev, rostedt@goodmis.org,
	mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
	mjambigi@linux.ibm.com, petr.pavlu@suse.com,
	linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf 2/2] bpf: Reject kprobe_multi links on coming modules
Message-ID: <axKQe6swZjR5d65A@krava>
References: <20261203202617.31741-1-mason@kernel.org>
 <20261203202617.31741-3-mason@kernel.org>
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
In-Reply-To: <20261203202617.31741-3-mason@kernel.org>

On Thu, Dec 03, 2026 at 03:26:17PM -0500, Chris Mason wrote:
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

I wonder this is a problem in other places as well, like in
trace_event_try_get_ref and possibly other places

jirka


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
> -- 
> 2.55.0
> 
