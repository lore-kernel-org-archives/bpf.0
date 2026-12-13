Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205251;
	b=WhPR/oWVXDOajIf3q+fOZURDEL1kWv2GU/9fsMSbtysYYOOCzib09zTxsGgtJQghf/Xn
	 7PMCNyuJwTEdbZlaEsvNKupkgcFPvzamgRU41Ik0sJO+d8n6uPIk2fUAskxzmd8yTJDM+
	 yFB+wSDMZKvrQcSz9u73uCGzuJkT5rwJaeymMGDFI/p3olBfItsUV8GW4f9jEN8WxUMyG
	 xr38qWvC8h7C1wn8gi3J/psbyDiBj6pshzToY0nTjG7TEcMAsHZC2kJUoWzfYUPPAbfwd
	 yhyloGxLAF/yxE3xhRosRMRwxJ1l9eKJ7tCPyLCB2kiHoFzLxJNSmhr+zt4kUsNu1Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205251;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=frRVHmS10WbRIzfNgKW4Q0SOUBFPe70Ipo7wkYSbKxc=;
	b=QNhrACqc8PE3ja47HPdXMXrC+BVKDA4LN0X3cYkLcNnosw96GvVKuiBWHkppFumSL2uY
	 cjAb6JIT6VgmcTW/K187WdsjrGc74blPlUGtpBYQDRU2LbEdEOqqyciTZxKr4RXLmEFVP
	 3qQST5rbK6R+VmDUC4uWIhR61Lo/d6YF62htAQmRbTWWEUyQDsb6T+B6naHGch/lthTbI
	 MvxmdFhAqjbLFjKsPI5lLDuoj0Y/mAin9k8RylEiJzXYCc0aROPzLr4IZBs731ew2X1wP
	 5dyTBuqF0hU88neEn4w16z4uPrxGjlmhmFf0NXiqWVhlZBp4L5ZYBOcNkcV9OZaPwzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFN+3sm4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE750606A334;
	Sun, 13 Dec 2026 23:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFN+3sm4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1648A1F00936;
	Sun, 13 Dec 2026 23:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205251;
	bh=frRVHmS10WbRIzfNgKW4Q0SOUBFPe70Ipo7wkYSbKxc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=JFN+3sm45zRwqQY80LGuKgzhadh1pXQaJ4BjXUhYqT++HZjpVln+oJUG4mJgOmexm
	 b4JKyIwUxTyzhzFohhjVo34mvDpbT4pRnE8hcuILUxuNRdegj+ILCuu7BcM3y7jkub
	 uRKVp1zKXaadl34sRTm+J9Gdf1paI301KDLdozHZvWNmSEdTAe1unCADj6GP5mNtJZ
	 zClv5Xy3ziZlW8/iXRoplxiAXs9yyAd/Wl8Cs1H/5X9DyyTPr1Bw2QVHa7sJJv79JH
	 tevivdU7lLEln1y+JDUmIJKdwJHQmBuIPVoesGKkNOLqwSEscc8Y2TkvKtHjz+SD5l
	 8oCTAxUYO1vNQ==
Content-Type: multipart/mixed; boundary="===============5999653936722224670=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <353ba4914f38e41d37154dfc248dd13af47dc81a53aae8c43a515584613fe92f@mail.kernel.org>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-1-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-1-9d0de5194925@enzoventuri.com>
Subject: Re: [PATCH 1/4] kasan: support shared vmalloc shadow pages
From: bot+bpf-ci@kernel.org
To: rx@enzoventuri.com,ryabinin.a.a@gmail.com,glider@google.com,andreyknvl@gmail.com,dvyukov@google.com,vincenzo.frascino@arm.com,akpm@linux-foundation.org,corbet@lwn.net,rdunlap@infradead.org,urezki@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org
Cc: kasan-dev@googlegroups.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,rx@enzoventuri.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 23:40:48 +0000 (UTC)

--===============5999653936722224670==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> kasan: support shared vmalloc shadow pages

TL;DR: Nit only: the address-wrap checks in kasan_vmalloc_shared_interior()
may be unnecessary for vmalloc/module addresses, along with the unused 'end'
variable; they could possibly be removed.

> diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
> index d286e0a04543..d2781e540591 100644
> --- a/mm/kasan/shadow.c
> +++ b/mm/kasan/shadow.c

[ ... ]

> @@ -480,14 +487,198 @@ static int kasan_depopulate_vmalloc_pte(pte_t *ptep, unsigned long addr,

[ ... ]

> +static bool kasan_vmalloc_shared_interior(unsigned long addr,
> +					  unsigned long size,
> +					  unsigned long requested_size,
> +					  unsigned long *shared_start,
> +					  unsigned long *shared_end)
> +{
> +	unsigned long end, req_end, start;
> +
> +	if (!requested_size || requested_size > size)
> +		return false;
> +
> +	if (check_add_overflow(addr, size, &end))
> +		return false;
> +
> +	req_end = addr + requested_size;
> +	start = ALIGN(addr, KASAN_MEMORY_PER_SHADOW_PAGE);
> +	if (start < addr)
> +		return false;

This isn't a bug, but can these two wrap checks fail for a vmalloc or
module address?

All three callers run is_vmalloc_or_module_addr() on addr first, and the
sizes come from alloc_vmap_area() or the vm_struct.  The neighbouring
__kasan_populate_vmalloc() and __kasan_release_vmalloc() do the same
addr + size and ALIGN() arithmetic without wrap checks.

If they cannot fail, could they go, along with the 'end' variable that
is never read after check_add_overflow()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49177752880
--===============5999653936722224670==--
