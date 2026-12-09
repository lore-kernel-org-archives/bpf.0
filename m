Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825001;
	b=aBp3qVFUmKZ3f2YQ2RijhbsAci9kaVHeikkZGlL4lH4vbZfjJoMcwbUEPVpjVHDyOfFE
	 lXcJHSD4O2Sdjp9WIKH7QaDQnwkiQNDPbDhCQpWqVRcD3OUE3OkuTLw2F8XaZoxXV6C3+
	 k1+e2c2qqpgfAVzTD8i1Eq9fq1MKXOrQm1Rowk+uM47MQVmOZcQHm3CpVf5MQPYkGnffO
	 7wwQDzTGLcj6X/vEttSBr/RPmSxXuwbFUwgJ+1Idyqon4IHG4BqpqSscf0DJ/qILxRPdL
	 nkSDzOYV9dhImCy4bUUKaSctIFPPPN4aPs0YwkEsB2SspMQUDbfd0fctNN+4MUZoxvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825001;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=l1Usz4JaR7GxQ5taV2UB2DLb7LwZsUMJn+1eMSNGwoc=;
	b=Iqr0p1go8mGZNbjIE9UNeBWbHzpFgYzeeBTpNdjHDQPZCQWEKcM8ZJFlFhFBLoxkzNAx
	 pECxqxbi3VIv2fRdLJ38s7uyyviZ6KabaPLCX7qo2Pp4gSx6yhhXAP8tWhTZ1TBBzAM6N
	 AMSbwJvrWtolDZQmqVI5/Tfw9XJPLlaB2suuVhbgsSApL+SpOKGjnrM02yUw76AoQMNlZ
	 0KO6DfboXuQFLQqFaEw/2PM0hsNcd5DdQvFMyXUIl8882dnlT4UpdhF2E91fBJiu+Rw2m
	 /j3VmnSJwL4v/WmiaHhQAKvixNAgf1bX655jtZ2r4kTCDbq/eCpaW7ohM22I2K6zUtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLkac4o1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5D2606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 14:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLkac4o1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17F5F1F0092B;
	Wed,  9 Dec 2026 14:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825001;
	bh=l1Usz4JaR7GxQ5taV2UB2DLb7LwZsUMJn+1eMSNGwoc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=WLkac4o1v70c2gWEDbo8WWUMQnwxpLrU3yUHonah/Y0lfgrivqEG/S1pqyWS5C+FN
	 ooRxU1yVjJNzRyUoJtsLLjL5cqeBCJg7g/wiKbRsvPMjBaeQ8T4feMrVHwTdc8fG5V
	 etEKNzYSrLFZ8GmvWKVfm1LF0QT9y3OpPKtn1TANTn5zXX6HyILW12boJF/xfgCVqW
	 /x/N8wibswZq9cRwFLZpUjX0ZS/EnJhzFpJNUEZXXExwVbGmyd4L+HAxLvAEzfTbf3
	 2NHSkUnw65fL89kNhtEsl/U9FbNZNoA07fU+L0e+13S9zhXZ+B4gjUD3v6NvebP79U
	 Pf32JBot1dzmA==
Message-ID: <4d86a1be-1b46-48d0-8858-a532fe2c023d@kernel.org>
Date: Wed, 9 Dec 2026 14:03:17 +0000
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
To: Jiayuan Chen <jiayuan.chen@linux.dev>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Yafang Shao <laoar.shao@gmail.com>
References: <20261209022931.120309-1-jiayuan.chen@linux.dev>
From: Quentin Monnet <qmo@kernel.org>
Content-Language: en-GB
In-Reply-To: <20261209022931.120309-1-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 09/12/2026 02:29, Jiayuan Chen wrote:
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

Acked-by: Quentin Monnet <qmo@kernel.org>

Thank you
