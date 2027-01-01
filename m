Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788980;
	b=dHDd0b45LoBAuftPNoHS+aUuAXli3HXCp76lu7bQPBg/5Eb4OOUT/DmvUZj/4uVXGTJq
	 P4T8i0EJTNZz1kFU/6sRrhYqRi/iuJsYmcoi/IAUCQApCN9+/be6x+2Sls7E2UB7BfRmp
	 BUjaLF9lXLBNmNvpbQmPhCkkjHpo2dThSq3zFRy7xQ4/jJw9PWQYrL1icKJ+/RavoD9eJ
	 vlIRGGPtt/56ZMHc2ZKr4uljBECu8Oix0/xmgAKLpyRjWBttbJRH1N2XABGeH7P1jDEjm
	 Btjmq3R67jpJB6Suaf3jguRMMnBl8cm+RDUx9Bj1C7M/0XRYmYyBNnCgmzMiVspXGlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788980;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=kesPrtbd+NRucPdeCeQaJeA33uLzHZozBzLgf2+ORpM=;
	b=Rv+HSWIg7bN2vWkiCaOSrbSFw2sYqucnUQhoU2a72Cm2RoRyzfCPbDj1OtAR/OMxKKba
	 cMPy4hXD/Tx+CZFg+PsunPfLV3QS6AollD0155riETyzV1MlOBTbZ2KdbRl0J4bewy+pr
	 NBpo5N90vM8fGw4efZC0nDNUIYHejbzx847wg9yjiLax52pCIV5Y38n5QyCH2KxoR/zwH
	 Omackf6AAVSSDFwJoshdGu9DpxsK2mnDPrJqV85ktTlOf5jAKlv9hy6CiHrBgb1Yk8Glf
	 o+pXBjUfDdR+B3/ohnerq/5n/ge3wI8CWpqBn8Q/UiwDMY704dV7bEyTHnVqwWczS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+Dzm5tO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92550606A31F;
	Fri,  1 Jan 2027 07:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+Dzm5tO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBF251F000C4;
	Fri,  1 Jan 2027 07:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798788979;
	bh=kesPrtbd+NRucPdeCeQaJeA33uLzHZozBzLgf2+ORpM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=A+Dzm5tOemz/awk8EvhK/6BiNpKm2TmpWv6KRjVxKG321xVkdBz1WXZCzvLVj5CCX
	 R+03EGgBKr17+dmk7cP5QRnMaSit+SUgu1oDDhTTPOBAxQQVsifaASOS7DX8PBnrSV
	 amyX4EgHHMlpx2UuCAdpoK/7MKd/3QeVvlO6wnLoQL+5bSLmAJcK4jnjOHGEdv0LSN
	 LZ60nMh/wuO1HK7eT5VLN2fKppPG/pl3+WA0IiZ+ocS0g3BM6LDVrYMtlXeFAeM0j4
	 qHqWB39m7tmjuxdtGJTFlUTx2Vj+UpJispBpuAi30p+z8Lu55bWy+PDza/ZP/LOWHR
	 jlM0SfvH/ep8Q==
Content-Type: multipart/mixed; boundary="===============0502178023260680033=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <dac51786f01649b6545fa57804ac9144914ba40bbc5b9e5565577769f133659f@mail.kernel.org>
In-Reply-To: <20270101063916.3698679-2-ewilde1311@gmail.com>
References: <20270101063916.3698679-2-ewilde1311@gmail.com>
Subject: Re: [PATCH bpf v2 2/2] selftests/bpf: Test bpf_throw() in a subprog of an async callback
From: bot+bpf-ci@kernel.org
To: ewilde1311@gmail.com,bpf@vger.kernel.org
Cc: skyman-wftw@hotmail.com,ast@kernel.org,daniel@iogearbox.net,john.fastabend@gmail.com,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org,linux-kselftest@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri,  1 Jan 2027 07:36:17 +0000 (UTC)

--===============0502178023260680033==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test bpf_throw() in a subprog of an async callback

TL;DR: Test nit only: the new exceptions_fail.c programs add a second timer
map and value type; they could probably reuse the existing hmap and struct
hmap_elem instead.

> diff --git a/tools/testing/selftests/bpf/progs/exceptions_fail.c b/tools/testing/selftests/bpf/progs/exceptions_fail.c
> --- a/tools/testing/selftests/bpf/progs/exceptions_fail.c
> +++ b/tools/testing/selftests/bpf/progs/exceptions_fail.c

[ ... ]

> @@ -447,4 +447,88 @@ int reject_subprog_throw_irq_lock(void *ctx)
>  	return 0;
>  }
>  
> +struct async_throw_timer_elem {
> +	struct bpf_timer t;
> +};
> +
> +struct {
> +	__uint(type, BPF_MAP_TYPE_ARRAY);
> +	__uint(max_entries, 1);
> +	__type(key, __u32);
> +	__type(value, struct async_throw_timer_elem);
> +} async_throw_timer_map SEC(".maps");
> +

this isn't a bug, but could the new programs reuse the existing hmap and
struct hmap_elem near the top of this file instead of adding a second
timer map and value type?

reject_async_callback_throw() already does bpf_map_lookup_elem(&hmap,
&(int){0}) followed by bpf_timer_set_callback(&elem->timer, timer_cb), and
these programs are only loaded, so the array map versus hash map
difference does not seem to matter here.  Is there a reason they need an
array map?

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/53104133549
--===============0502178023260680033==--
