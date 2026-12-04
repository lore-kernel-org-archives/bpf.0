Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406952;
	b=cGwkCFrwjLWrHZzG1/ArsrWBhCMJ0TBDL9qKru/jBgHiJJXU3SxNgNNORaG1J8cMRKB+
	 HlmFPedHLThSrEUPmv0NSXzHDWDjMa5PfAwo8EUd64Rbpp9eJzVt5qd+0Rbz6omAT42Fp
	 Moe6AQYyfsxqKHL7pWcjQ+96B/eg/0T9O1EupyQhV6I5GSpyPeU07AlTwZgKV4rbeP7Kl
	 507N6nScu/ort6kiJaREhQ/eAvDnyvFNy7y0DlumDTWuya0cN6XLtGEJ00ltLOAU6/S7q
	 eaW9iFwX6RgHqse86pQzoouXbrFnYyMUB+DNt1Li1XZ0LhI1CpEjFsR9SRHCj1bOX8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406952;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cffkqdfw94JSu33jG54/IghgNUfPWubVwhwBUeFtu1I=;
	b=1GJfvHHeXw3bqY3zyUWe7JF66Oo/jv6RZdCiVbRDfcLs5wD98axS7EpbrLX55pINFR32
	 NVGeeG6L9emceiMs3jsuUYmm3ODZACkvxxjz5c8FsxoP7ZZCRWh8x8BgTGkMUfU8+fdI9
	 aB24uKV7t5rtsZlOzY5IIEYx0Pus109OjJso3fXiHdfJ1SC8nSXOzBG2fP/PKb/a9Kf7s
	 +dtTKAp1qjwVfsIpDif9irwaPCHDLKN7U4z4JqZaSIcfRIc5O3qb1dn+hkzkmno5DnXVg
	 DLRIbZokgd8/6n8wzo/j8fY6FUqYlgUW05/BTpdktY6OqNLBojAfIVihz3jZGuq40uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qol+MM2i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCB8606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 17:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qol+MM2i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98DA1F00936;
	Fri,  4 Dec 2026 17:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796406951;
	bh=cffkqdfw94JSu33jG54/IghgNUfPWubVwhwBUeFtu1I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Qol+MM2i7b/hwFGPDt3ELf2pJgglgLEsLkhIXUCj35HF5+Me509lHBCnH11BHB6XV
	 6afmsOiD5lB+86zeaVtWc5Gx6e5jvWKGW2ZB9u6C68SsVFp+TNZOJplAgYieEm1Dm/
	 HsAux1ZfMweIgYXsoigmUPxnQLHO7PEVahJOXjfqG65GIel8dQmO0n7DyK+qhXYVqD
	 eaAqESWQiM+mjiC6onwRh7H+7kG8b1wFWZXPe6YPsNhGOhoNDX0MbZrYC5XOk3INPG
	 I01Al8M06CUmobVcsFbNtA8fXihicG/u35sFefwyONlu9vmNTGaJ8dFrjOlETatvLx
	 Z2xi26ig8icNQ==
Message-ID: <8e708e96-35f9-4dd7-a97f-522cfa85df76@kernel.org>
Date: Fri, 4 Dec 2026 17:55:48 +0000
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
Subject: Re: [PATCH bpf] bpftool: Fix address comparison in kernel_syms_cmp()
To: Arsalan Yavari <arya48.yavari79@gmail.com>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>
References: <20261204170206.73462-1-arya48.yavari79@gmail.com>
From: Quentin Monnet <qmo@kernel.org>
Content-Language: en-GB
In-Reply-To: <20261204170206.73462-1-arya48.yavari79@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 04/12/2026 17:02, Arsalan Yavari wrote:
> kernel_syms_cmp() subtracts two unsigned long symbol addresses and
> returns the result as an int. On 64-bit systems this truncates the
> difference to 32 bits, and on 32-bit systems unsigned differences
> above INT_MAX become negative.
> 
> When /proc/kallsyms contains addresses at least 2 GiB apart, such as
> low per-CPU symbol offsets alongside kernel text and module addresses,
> the comparator can return the wrong sign or 0 for distinct addresses.
> This breaks the qsort() ordering of dd->sym_mapping and causes
> bsearch() in kernel_syms_search() to miss symbols or match the wrong
> entry.
> 
> Compare the addresses directly instead of subtracting them, matching
> cmp_addr_cookie() in link.c.
> 
> Fixes: 7105e828c087 ("bpf: allow for correlation of maps and helpers in dump")
> Signed-off-by: Arsalan Yavari <arya48.yavari79@gmail.com>

Looks correct, thank you.

Acked-by: Quentin Monnet <qmo@kernel.org>

Did you actually hit the issue? On what arch, if you don't mind me asking?

Thanks,
Quentin
