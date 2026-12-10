Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871562;
	b=IA/jwBUg5mNtjkQlkkS5r4LwyLRCA4c3oHgcVGNR2n30qpN+auRXyk1ebWQLk5aK/oC0
	 XfKWyTEtPGUaAhaHEzRO3FfTEm0m1eFFJ7keMHWgbvFrFgD9j0XaKkRuCRzBhHuebalGa
	 NoHky8Lo2hd2nW0Q4kN99nDmHTBiBrcz5vQC6dbddeE5gOq0Azrq7vGeJIstjDmpfDft9
	 oY8Qe1+wyOwR7SG0ETY/U3Y5HNWEj0DP1bj+KL0mliWutWSZXYSN/GlfpWJ7H2D03M99c
	 C8bttbT7/WJ6WcN7caHBEsq2oOzoG4/dvG74rVYwEcPYAp/T4YJ/xexCJ46aCdccUQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871562;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Th7RmPAl38BM10e06clJOiW9yHQY+F6HRuV0KalFh20=;
	b=r2RRkxu1ylo5ZNHJXNKNXPhwOyrlqa12QDVHCUVjZgDiAj2ZnA8myPJsdAHDhfqXotO0
	 idzTfH/xahjRKsZX0tfKuwHB79otiUfRH8ghk/Lgsr+eDs+Tw5BQy2Jvn93ZhrN4pyaZ0
	 uVvBCv0eJhZvfFT5p+MKcxMmdAzJZPIoyt2BPx92rdAdjN7rnJwR17uytmNsmlpiCNN8s
	 UN8unxQKydZb6i5Ab8bNB6rvodh7kU2bHU1/QO0unFeWtdXGeVne/fv/FypoKq4bn1+pB
	 2ikNlgwZhdZeuFn79Jv5GOwstbml0+gB+alF4vsiNEulkxmzZRkMlbNm2Wx925wrQMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C1kyUoqh;
	arc=none smtp.remote-ip=95.215.58.220
Received: from mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0176606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 02:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0176606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C1kyUoqh
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FAGvTRTTZJzgtEFKCovAOO/rMLPj45ivzZWZx1RSTaA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796871559; v=1; x=1797476359;
 b=C1kyUoqhjZ2QwVz0OMirddmZSI6HeAN98tNVKeHmKUVVj52VL6mljDks3JVHasJUxGEKoYin
 TEw3TAv3JGhTLKAOeruGmRxtHhJVm8S3+3sklHDCE/qHLfx2KYna7DkWnaho7ROYj5x4t1m+Tr8
 r8YuArLAnrjjHtj+8NNnbTZ4=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d5c37d9221a48c68;
	Thu, 10 Dec 2026 02:59:19 +0000
X-Mizu-Trace-ID: d5c37d9221a48c68
X-Migadu-Flow: FLOW_OUT
Message-ID: <8ac33d90-45ca-4cb4-9d12-55326c2d832f@linux.dev>
Date: Thu, 10 Dec 2026 10:59:10 +0800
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
Subject: Re: [PATCH bpf-next] bpftool: Fix exit code of "link show" for a
 single link
To: Jiayuan Chen <jiayuan.chen@linux.dev>, qmo@kernel.org, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Yafang Shao <laoar.shao@gmail.com>
References: <20261209022931.120309-1-jiayuan.chen@linux.dev>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <20261209022931.120309-1-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 9/12/26 10:29, Jiayuan Chen wrote:
> "bpftool link show id N" and "bpftool link show pinned PATH" print the
> link fine but exit with 255:
> 
>   # bpftool link show id 1
>   1: struct_ops  map 4
>   # echo $?
>   255
> 
> do_show() ends with "return errno == ENOENT ? 0 : -1". That check is
> for the loop over all links, which stops when bpf_link_get_next_id()
> fails with ENOENT. It does not apply to showing a single link, but
> since commit edd7f49bb884 ("bpftool: Show kprobe_multi link info") that
> path jumps to the same exit in order to call kernel_syms_destroy().
> 
> Return the result of do_show_link() directly for a single link, and
> call kernel_syms_destroy() there.
> 
> Fixes: edd7f49bb884 ("bpftool: Show kprobe_multi link info")
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
lgtm,

Acked-by: Leon Hwang <leon.hwang@linux.dev>

