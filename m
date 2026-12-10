Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873881;
	b=WNuUXNnpL3sagXhZf3Alp41LUUM9WZ7DRzLQFOAIyrO4iCQaPaqM88W1aHKV0PLfUvDY
	 PDLGxG0W+C5rgbMXZmQzYffAJZCDDx2to1WeA2GfUCB1S/VTYuPqRIKz5htuPuP4cKDsc
	 BQxjDnISMctRGAYDLRDY5oCcMr3eCS1djn7XqkDnTyquLSAULTXCs3pIGVQoJUnXkJdXe
	 ha3f6S1hPhotgJWguB1i4QbQ/G3v6W88BU3sw3/1QO1oCGK+KvEvnRqNKTKs1g97iu9vy
	 cFbGiLtIGnSt5KnFP7zGoCfSq4ppt4Q4b8IclyXK/k6AjR2UuWHAhqKHMtIdeqm8b0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873881;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/ysAt+XAr3uu/vSKEzioDD7uCzVtwfuZzTsWuoQ34Gs=;
	b=Heq/z09Zc8lhZDIQB3xHrD52mHNKhkMbuXNeJmRm6wKKyykTJ/mTZ5JoY2vFUiMZp0Zq
	 TH7bImhBABWNuwpx9McIGSAWBU5/a2LZBgJrhFDBaSynQeqwlKAD5W+xeegfYCfG/iPro
	 PvMulNCSHZiXZb04wg1qCE+O/AlUaDERHxLMZAJEfbdKOVUb/Uyw4EavnScB6S9SNrXG/
	 QQ/BX26bdH2adJ2B+3ynRU+kESl3zouEphJdckTvhT/pspGzzB0tUP1qgBv3VtbiH4ddn
	 BR8OzwaqJkzz9v/f7j/Hlmd3SDlPI0C/9viRbju28kOftndv7qjdz0B884fQzWdXi5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rcbck5+j;
	arc=none smtp.remote-ip=91.218.175.251
Received: from mta0.migadu.com (out-251.mta0.migadu.com [91.218.175.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF747606A33E
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF747606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rcbck5+j
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Y2sL09v669PidI1uxgoWinHl7AZcB8uvDzC/+RGx4lo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796873877; v=1; x=1797478677;
 b=Rcbck5+jCJ/2AaGN120gK6RyLDe28Q2Kqes0Br9eXT4NHrCk4xKdiFR7FYP3ltcJaWsFaz7d
 CQVxHY/eU1/+2LukCaHwiG7nGx0gjKN0HWQ/qdtdfKILDjIliE3UTujLCq4gkkjHa16IgqJGkgw
 9LnNHrJk2Hpqv0aM91yJMrtU=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d7afabcae18f6bce;
	Thu, 10 Dec 2026 03:37:57 +0000
X-Mizu-Trace-ID: d7afabcae18f6bce
X-Migadu-Flow: FLOW_OUT
Message-ID: <5380d2d3-c428-44b7-be70-520b72199553@linux.dev>
Date: Wed, 9 Dec 2026 19:37:52 -0800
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
Subject: Re: [PATCH bpf-next v2 2/3] sched_ext: Use GCC's __arena keyword for
 the BPF arena
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Quentin Monnet <qmo@kernel.org>,
 Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
 Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>,
 sched-ext@lists.linux.dev, "Jose E . Marchesi" <jose.marchesi@oracle.com>,
 David Faust <david.faust@oracle.com>
References: <20261209222629.36046-1-vineet.gupta@linux.dev>
 <20261209222629.36046-3-vineet.gupta@linux.dev>
 <DNGPIED00U1D.RS3R2EGEE4H5@gmail.com>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <DNGPIED00U1D.RS3R2EGEE4H5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 6:45 PM, Alexei Starovoitov wrote:
> On Wed, Dec 09, 2026 at 02:26 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>> -#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && !defined(BPF_ARENA_FORCE_ASM)
>> +#if defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)
> This will conflict with sched_ext/for-7.5.
> Tejun changed the same line in commit 0a5e9cf2525f
> ("sched_ext: Sync common and compat headers from the scx repo").
>
> Can gcc compile sched-ext?
> Is it a prep patch?

This series is not fixing sched-ext : that is its own set of GCC and 
verifier changes including the same header which exists there too.
So I guess we can drop sched-ext change here and it will be synced back 
up when GCC chnages start landing the sched-ext repo?

Making sched-ext work is a whole different set of can of worms: several 
GCC generic passes hit. I have it mostly working and loading but needs 
to be productized obviously - the main prereq arena stuff is still 
trickling in as you might have seen.

Thx,
-Vineet


