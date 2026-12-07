Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646549;
	b=yPdzh6WgbM+6SA4hg4H5xJzyDNZ4aNhdqtJ3L9CmAJbGau2hRSKGpx0XzHY2iEVmavpw
	 2mwHQ/9kLPleEbp3pI+jls5ZTyUo9K2azG5Htg24cA7wmVy9a6gOk7BF5yAAnsy0Q74V8
	 0ihWq0kJkxWXovBiHoHWuW2ey9mCcAZTz1XdSyOIGBq/9hhtnCps93IEoIfHuldThNWAx
	 UP8mi3B337NxCO83O0nXCu2TvRlU5o/qn3+KSW2IV9J/goC1VAr7yr+MuXPi+S7ecSB3g
	 ZUpniiz/iJ01O0+4cfqObfP2cyP1kahgs8j/dpymOmD0FK+KhYzuUX81TIyiM6vVu7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646549;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=nzzbbbKdJIRpVzxdDIq5kq/7IUfyP6IiNavhpjbNukg=;
	b=oZZHdBKFdqsvIGhco4CIIQZ7dGksivbIyqBAIN6uqxBDlwfOXDvKPPVSfN4yha4RBG3b
	 9ucHUSTTk7eSuwQf+Zjl6RRvX0UU6Nr6kwyHW/o/IQpiWOmvLTsZQDHVvXDM74osVWTGH
	 6IY4LCk0IfZuljALoA/L4dm9cZ+g2h/iuFsqe6GV0hXHUSvYvaLg4x9oFw2tQiCpcdGUm
	 vFJGwCIFJW+2s4rCrMiKUGZF8CxifKbsSuePTvGbKv8zeNuWZ7VXjwXBHrmh6D9njOxyV
	 Fnu2FGsbH93XSOMMJjQSePHLA7T1B6gtztiAByszjmcHMfdhW8LWUmICzMDI+WqWLlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uif2euSL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E23606A31F;
	Mon,  7 Dec 2026 12:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uif2euSL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AB1D1F00936;
	Mon,  7 Dec 2026 12:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646549;
	bh=nzzbbbKdJIRpVzxdDIq5kq/7IUfyP6IiNavhpjbNukg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Uif2euSL5bTu7CaSfBsImBNbSKun+n8aua/52ySes3uh0QYftx159TEchBH5BJz4m
	 uUdfESM8nZr9oMjwCO3Il0NUVEN9j5rCtkcXdca/i+CJ0sU25vvxOFWShnEspDmiN/
	 CyF65w0ZGu0iCFtNUgJxjOoOq7lZ+qz4wt1Surjo/oH39iorPi/v1gE8IEhTy2OSn5
	 AS6Ia6RE56jzN79cD9Va546G2JgeGKpT8QmkFUvIXV0IX796dOuEf2NrBiTTbMY7+V
	 q4MUAj//v20cNIOCktm2fnInGms3LaYAAS1gzTWL9z6CFqpJFCDf2LSPImGULV7yup
	 7qewucXNaH73w==
Content-Type: multipart/mixed; boundary="===============0649974405587126731=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <573ebf123f0e01aa76873ffe6827ec6f8f2b509ffe33894039298f85528a3472@mail.kernel.org>
In-Reply-To: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-2-92ae7ea3ed1a@condado.dev>
References: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-2-92ae7ea3ed1a@condado.dev>
Subject: Re: [PATCH bpf-next v2 2/3] libbpf: Load objects with weak typed ksyms on kernels without BTF
From: bot+bpf-ci@kernel.org
To: gg@condado.dev,bpf@vger.kernel.org
Cc: andrii@kernel.org,eddyz87@gmail.com,ihor.solodrai@linux.dev,ast@kernel.org,daniel@iogearbox.net,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,wusamuel@google.com,shuah@kernel.org,linux-kselftest@vger.kernel.org,linux-kernel@vger.kernel.org,tweek@google.com,gg@condado.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 12:29:07 +0000 (UTC)

--===============0649974405587126731==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: Load objects with weak typed ksyms on kernels without BTF

TL;DR: Possible error-code change in libbpf: if vmlinux BTF fails to load for
typed ksyms (e.g. unreadable file), resolve_externs() may now return -EINVAL
instead of the real error, contradicting the commit message.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

> @@ -9972,6 +9962,14 @@ static int bpf_object__resolve_ksyms_btf_id(struct bpf_object *obj)
>  	struct extern_desc *ext;
>  	int i, err;
>  
> +	/*
> +	 * No kernel BTF: typed ksyms stay unresolved, the caller rejects
> +	 * strong ones.
> +	 */
> +	err = bpf_object__load_vmlinux_btf(obj, true);
> +	if (err)
> +		return err == -ESRCH ? 0 : err;
> +

The commit message says "Any other error loading kernel BTF stays fatal."
Is the original error code still what bpf_object__load() returns here?

The caller discards the code:

bpf_object__resolve_externs() {
    ...
	if (need_vmlinux_btf) {
		err = bpf_object__resolve_ksyms_btf_id(obj);
		if (err)
			return -EINVAL;
	}
    ...
}

Before this patch, obj_needs_vmlinux_btf() returned true for a typed ksym,
and a failure came from bpf_object__load_vmlinux_btf(obj, false) in
bpf_object_prepare(), with its error code reaching bpf_object__load()
unchanged.

Consider an object whose only need for kernel BTF is typed ksyms, with
/sys/kernel/btf/vmlinux present but unreadable.  btf__load_vmlinux_btf()
would return something like -EACCES or -ENOMEM, but bpf_object__load()
now returns -EINVAL.  The pr_warn() messages still show the real cause,
but callers testing the returned code see -EINVAL.

Could resolve_externs() propagate the error from
bpf_object__resolve_ksyms_btf_id() instead of returning -EINVAL, or load
vmlinux BTF before calling it and return that error unchanged?

>  	for (i = 0; i < obj->nr_extern; i++) {
>  		ext = &obj->externs[i];
>  		if (ext->type != EXT_KSYM || !ext->ksym.type_id)


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47817642260
--===============0649974405587126731==--
