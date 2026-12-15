Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365074;
	b=XoSES/0URdbouQW5ciRwMDWY10R17h/indE7jVHCOFX/XsGTTmTB+9fxlx5DVtfGgogp
	 Bmgie6QX3gp7GRqigNkHCmKHPrYcW1UXMpwp+1TLvXmRGPn22MmkxGuTng9V2jutYSstA
	 BlfajKsuG6/yHWsiSE969jqUh3jzKbKEoZmgpujgMKgZVi0G0Vs/CjEvYSbHou6RnUex3
	 ai/W2rHaW0Op0Dze9WwClbmAjW4td2YqR4GWrtyU2j4Mhl9V102lWHj6iBbg4pG+8u71I
	 yaNWAeKXw/1PBF+07tsb1rW0SEfkdW5o/sxlfwckWKcAevDPsCvCAhHXZqgipZz9RIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=YZf2DA4ACCcEu92+8ubfdatsH/17Mpl5BRItQa954rI=;
	b=h5QBW4p2FVpKJhbbJ5tSe7CcDs2k3qZiqSZwjclz4kuJs7AP7HErzghuK9K9E3H4WL3R
	 BvHIEk9B75uyHjbRHTKeLaaSVEbx6be4JWEPqMIsokri6Es9SZeObUXFKhmHa4isdsqbg
	 C39HOyuhfhTUjC8Rug5VMpS51dzrdlxj8BKe4rz8/VOvH7A+MBiU8iBTzG8vEcaDKX1G3
	 c8o2ZDZKSKdIzrcO4lEDQEaSG7AGHZ8jFY2bOxDCZxpZqvlqy62q0Vl9+G6N1Nrev1Kjs
	 hI+xh6NyxAeT7HoKk1VzaqA5VEmJSBuo5ZPYORG9RT4bMRe28YxqpsHOrRBr2XGv0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyx11ium;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75ACE606A327
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 20:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75ACE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyx11ium
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so10191665e9.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 12:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365073; x=1797969873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZf2DA4ACCcEu92+8ubfdatsH/17Mpl5BRItQa954rI=;
        b=dyx11iumJVOySXmukANbMf9ZEFhv0CZTXzg2khe1AYdnrgS6awHXnDub4MPuJikN0w
         PYOgjxipYkddU5nYIsp6qO0hjMDKJrdNQ+oWCSrVRq89bhMh2FmXYm/IvvGnOZJQT89f
         XdLhjbFinNXrQNzSpYDYTX2+bfZbugdi5fzroni2jFVaCpRfk7PVwZysCwiUMtj2w6s+
         GTRrXejyrVOmBbTyH7co0Ewef3q8XeF1+2yP6EDU1bRlnjSTdy6C/Gppfx6rrOklk4yf
         tnGscLLXXPTkcPTU2z7hMmKZBpCNAVAfrkhBfRzGaN/INXX/bJtLm4yM0xnN9uS+/v90
         EyCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365073; x=1797969873;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZf2DA4ACCcEu92+8ubfdatsH/17Mpl5BRItQa954rI=;
        b=vdEEfVGjoDCPusFdW1La13pNmPTh6MCT9PEnh7NNKmw+lZGQl+HMB3cUvyGZBO1W6C
         6nS7aQ5m/vMMOlf5mUdCzCK5r9j9cCnYOEbb1Beq4CTubo8UfjVFcszSV6MmnavbV0f2
         R3tctVSaSqi1IvV0Kj1OfttMNfoeqx1j+DANEVgReJoNGTabGi+QuXNJ5lMYnZ+0qgkW
         PIBLAcfyTGURO7FTzw385sjPxqFhAW6zDi0BNoAhnHb2j5C6eYi5XJ5VxT11gGVElGG/
         Pm7ZZdGyrauMTlYoNhZuqF9HGsE3Q1hL/LVaiG7Cvolz+ZQyVm3WDUaDRZLsFnBqXWIz
         uXcA==
X-Gm-Message-State: AB4q+uGVDnO15ual1mug50V37+TbNSryZj+uNwqZDwBb6ATvmfVtRN2u
	S0QHENaDqm8Qlc24+NLOxvo7sPlTz9iaiGfmQGBB7Pr1MM0IDUo7yyTMeMgQhHFDpgM=
X-Gm-Gg: AZFdTZdj2A6i+QWtX0PA6UQsZcms4qBwWzq5Faks3uoVIxbfSrJyPifKa2Gj96o8iT3
	GivVqptrwVJOoTBiwKmd1mIGBc6vt1ej4OOASwgDFQDyokz4vVqp378p+ID19Fv1ECqO3wFscSr
	/Wjs/DTZI+j2zOjYN4PxsX4ah0LewaPyVWUu10NbhLTTxggayOgULsDFG+jlSNECMePDEI86qoV
	GmomA60vREgcI5hLZdMCoiEGjg+J7CCrbmDAPvXWYRF/Rq/HS98egQfKdjNwGYwyasVMUb2n327
	i4k7yoat5tdylwDwzS9lHPKYKQdJs05HILlXk0MaGultpbd1rNEpDA77C1pWMZg5HJdYqrEdQWm
	J8kN5qJEneW/owSbwzUfjuKqkCtow/2T8PKzmnuLW/ZDXQBHQoknAQ+99Xo7s/m0rbnDfHQGsuv
	XtG14xQmRMYLA78Tw+mp4T0mjErNh93vlhRKbQCw61BL2ODlgUvaa4KQzIdBtgqwbr+PT+AT/Cd
	V2uk4bRc68o0mA/cv7TnlEcIQJ+zYWuFj0goRE3M+7N/8qOSYpre2sr8gKkIVwc7lxKpk1PYvu/
	qhNn3P9ogYuCqe1OI6BZSwIBzXzpgAMfBRgBNwGJcsnBTd1m53IHHRxNqjSTAo7XPII=
X-Received: by 2002:a05:600c:3e83:b0:4bc:549a:d69 with SMTP id 5b1f17b1804b1-4bd936afaafmr1218705e9.8.1797365072603;
        Tue, 15 Dec 2026 12:04:32 -0800 (PST)
Received: from [192.168.1.107] (122.37.152.10.bcube.co.uk. [152.37.122.10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm5409655e9.6.2026.12.15.12.04.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:04:32 -0800 (PST)
Message-ID: <02682e97-14d5-4ff1-9565-42173c275756@gmail.com>
Date: Tue, 15 Dec 2026 20:04:30 +0000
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
Subject: Re: [PATCH bpf-next] libbpf: Fix double munmap() of vmlinux BTF on a
 parse error
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org,
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com,
 almagui@kernel.org
Cc: Mykyta Yatsenko <yatsenko@meta.com>
References: <20261215-btf_mmap_munmap-v1-1-a0cfc7d929a6@meta.com>
Content-Language: en-US
In-Reply-To: <20261215-btf_mmap_munmap-v1-1-a0cfc7d929a6@meta.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/26 7:46 PM, Mykyta Yatsenko wrote:
> From: Mykyta Yatsenko <yatsenko@meta.com>
> 
> If btf_new() fails to parse mmap()-ed vmlinux BTF, btf__free() unmaps
> the data, and then btf_parse_raw_mmap() unmaps the same range again.
> In a process with threads, another thread can map memory at this
> address between the two calls. The second munmap() then removes the
> new mapping, and the other thread gets SIGSEGV when it uses it.
> 
> On failure, let only the caller unmap the data, as on a calloc()
> failure in btf_new().
> 
> Fixes: 3c0421c93ce4 ("libbpf: Use mmap to parse vmlinux BTF from sysfs")
> Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
> ---

I forgot b4 concats cover letter into the commit, text below
was sent by mistake.

> The bug is in libbpf since v6.16 and needs a parse error of
> /sys/kernel/btf/vmlinux. It is not urgent, so the target is bpf-next.
> 
> Testing:
> - A harness that calls btf_parse_raw_mmap() on a bad BTF file shows two
>   munmap() calls for the same range before the patch, and one after it
>   (strace).
> - A variant of the harness with a second thread, which maps and writes
>   memory in a loop, gets SIGSEGV in less than 200 parses before the
>   patch. After the patch, three runs of 20 seconds (more than 600000
>   parses each) have no SIGSEGV.
> - "./test_progs -t btf" passes in vng.
> 
> There is no selftest, because the bug is too narrow.
> 
> An AI agent (Metamate) found this bug in a review of another libbpf
> series. The agent also wrote the patch and this text, and ran the tests
> above.
> ---
>  tools/lib/bpf/btf.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> index 189d0496db3b1..bd0c69eb0a500 100644
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c
> @@ -1409,6 +1409,11 @@ static struct btf *btf_new(const void *data, __u32 size, struct btf *base_btf, b
>  
>  done:
>  	if (err) {
> +		/* the caller unmaps mmap()-ed data on error */
> +		if (is_mmap) {
> +			btf->raw_data = NULL;
> +			btf->raw_data_is_mmap = false;
> +		}
>  		btf__free(btf);
>  		return ERR_PTR(err);
>  	}
> 
> ---
> base-commit: 28807e62a3406e8711b2ca7e5d89b2824bb463e5
> change-id: 20261215-btf_mmap_munmap-5cc25eb64092
> 
> Best regards,
> --  
> Mykyta Yatsenko <yatsenko@meta.com>

