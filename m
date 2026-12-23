Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046899;
	b=4gY8zP5N4p3tjohmF5SicmjR5B4xLJwjygxMC6vtngvYywNOYSDyJO5xmrNhPkOhukky
	 3TvGf/e6biAvBIGEAV0P9obRWx4IqbIHB40p6RjWwlRo2Ubpb3ODrCHluegTpUTRUxXeK
	 2SCCQXEMKxAbUIO2rjuv6ee4UcW3DU1KSlRu2eV7KCHcemNwSCfhDcGgzruEM1uj7Gctm
	 G6zNscGfRFptQvYrtOJCp/FcLHjqYeFfnxulNBtKd14xhFc5jjnCqy0trHNsBXjfkK9W1
	 oJP9bbqPTqVuh6ciJThGlaKI0Jj6ALnsWqqDka5STQ8o2oATjJxqhtWveeqxfgiKq3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046899;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LsAh8f5b1cK9XxPGRLAH4U6CgIZ1q6vMF8/8Q3wxPo4=;
	b=5ZJd+rytN3Gzz/7DXOAOINLXxa5zNiZ5aZfmKSE6izjWklXhU0m0nSU1TTuD9eEFDyL2
	 C0IxNEPrqT6bgq71u5roM0+APLXLw1IOoOy+D0j2FMDj5HHr7AJZtirG5C21dTWxdE79K
	 GIUULeb4MLlaT6+fZQcL5zEoHbg2yCg94UapZrwqFp7wJbOKlENu25zUacX8GGPcocP0h
	 7EbST0caPcv/ch2Ybx+RfSs+gxZmIlC3m6/oPR1d+LTAPr3zqZGxi8eIBPxz2k0OyCSLV
	 vdKmFPwhxQLKzgK4MREncrY48VeG1s2vLnIyRml1afzutR6S5yEwEFqzhqGyeyfBTXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V4EikfxX;
	arc=none smtp.remote-ip=95.215.58.39
Received: from out-39.mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CB5606A31F
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 17:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V4EikfxX
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=z37+Q6ZQDie6s2MBVg0LyAjhhgk64I/TQ7eGHBvj1p8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798046895; v=1; x=1798651695;
 b=V4EikfxXsXfuBSwxQbKVd48+ZDqG8UhyabQg/I5IftvlYzYpkWmHW9nt55mHRhCJEKHaVFJe
 XR1I8X6ph+1b2NiGxhm0O8E/CB+VKUpd44mUObqGyt3sxVpM75Bq1zLijilW3CAViYIx47mvz6/
 67lwNDZq/eADzpcySXumGYdI=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b1ec475b699f1c17;
	Wed, 23 Dec 2026 17:28:15 +0000
X-Mizu-Trace-ID: b1ec475b699f1c17
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 01:28:02 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, sched-ext@lists.linux.dev, tj@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	ihor.solodrai@linux.dev, jpiecuch@google.com, jserv@ccns.ncku.edu.tw, chia7712@gmail.com
Subject: Re: [PATCH] selftests/sched_ext: Fix unresolved kfunc in
 sub_caps_kfunc
Message-ID: <20261224011941.da4c@ccyhp.duckdns.org>
References: <20261223170323.1169784-1-alexei.starovoitov@gmail.com>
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
In-Reply-To: <20261223170323.1169784-1-alexei.starovoitov@gmail.com>

Hi Alexei,

On Wed, Dec 23, 2026 at 05:03:23PM +0000, Alexei Starovoitov wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> sub_caps_kfunc fails:
> 
>   kfunc 'scx_bpf_reenqueue_local___v2___compat' is referenced but wasn't resolved
>   Expected -EACCES loading fail_reenq_local, got -22
> 
> libbpf now selects a kfunc variant by prototype and no longer resolves
> foo___v2___compat to foo___v2. The wrappers in compat.bpf.h were updated
> to try the ___v2 name first, but this test calls the kfunc directly.
> 
> Use the ___v2 name.
> 
> Fixes: 222a47a64742 ("libbpf: Resolve kfunc variants by prototype")
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>

I sent the same fix a few hours earlier [1]. Since the libbpf change
is in bpf-next, could you take it through bpf-next instead? tkx

[1] https://lore.kernel.org/all/20261223122046.11075-1-cheng-yang.chou@linux.dev/

> ---
>  tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c b/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
> index c33e030c62df..b091ce7e0289 100644
> --- a/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
> +++ b/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
> @@ -74,7 +74,7 @@ SCX_OPS_CID_DEFINE(fail_dsq_reenq_ops,
>  void BPF_STRUCT_OPS(fail_reenq_local_cb, const struct scx_cmask *cmask, u64 caps)
>  {
>  	assoc_arena();
> -	scx_bpf_reenqueue_local___v2___compat();
> +	scx_bpf_reenqueue_local___v2();
>  }
>  
>  SCX_OPS_CID_DEFINE(fail_reenq_local_ops,
> 
> base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
> 

-- 
Cheers,
Cheng-Yang
