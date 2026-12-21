Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849643;
	b=pFkEOLVwd/Zi+q5XkWpmjP+KuyeAf6zfK/uoB+9Qv1opaekV/aU1Lw76wEnVnq+zqs0+
	 P6No1Q8zFBVza35oCln4yIJ/+XKtJW/+nhlnbwf+JKgpn2CAT7eWXufFh/QPAsDLbeE/M
	 hikoUevnGN7AResun0i5PZjIEHCoYrMjsdi9e55BaWVidjZHVsy8iQFxM26eU9ZTGH5OK
	 CmsSj6PTe5EzERlqcZCCyeMJk1Bm5e4iNodlIcbeP3S8HnyfYdNkVYUaWBwKLTm/h24bd
	 YzfaTnOOeejUTzeDg7ixrYnT6nOl8yzzJLhFRM4OV/QyBXvqQHEK5KSt2DPnvbSqmAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849643;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=fdWeFX+se1Rqy0gZ7+T95iA/dwzQaAFx2bcKsYrejJw=;
	b=iktzCceHtQi43yknNNhCgLB2p+JD0ZXwcZ9FfZ+3dkeyMscUjCXltsIJPBoj271k2eeZ
	 GfvVAymBC0iVAlm29bNrT86N6bIKwEGP8+Q6hmIWIXQVXLMeXQVf3iMNj5xQ9Tl8NrR5I
	 thqHFRf4A07H36dm0xmpIwtNKt9aWna0Ph3FZxrf6rq5Wqq5VSnDUF/9jaaPfL+kzX0Hj
	 S2oMgy6ARMkuwYTUm7K6QQml5z3JfwmjYAvR2uYjCqOk0Fue6rmujnsb1tQ+N10j+hVrr
	 Bbssa116wPpzOeNlyofl3Vd24mtZBwvX/WbtQwJqjM8jS8MtauxCA7wng4hv43/uOeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvFuqSQE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D399B606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvFuqSQE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E8BF1F000D9;
	Mon, 21 Dec 2026 10:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849643;
	bh=fdWeFX+se1Rqy0gZ7+T95iA/dwzQaAFx2bcKsYrejJw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gvFuqSQEFsbu7p/te8U+S9fLsjBvqTuZjfDZhTjn+RScSIrYtIGat4kwxzeUnADyt
	 wCyOnY8gQB8Wz7OnGNmhllgizER3Vs0WMfJD9s4gIK+uCx2hync+j37ieM9TvpxGGw
	 73ALJZWc8ZZ92ch6YKIiibJx5i22LyQeUTZ8HpXzIJ0IhZRUB3tUoVA0DlY4P7F0Tp
	 d2f4oZCd/9eup/pr/a315bvk6b0nz8CwkHGiSr5TAp38kgQg2RtdwxfkdQ/PR0YKhW
	 MLIGj3jyqbo7j5O9cNib9wGmzNiXhK1mk+YtzgMoIM1tct9d3b23qN1j0gNaAxY4Nt
	 ygZb6YHpBItKw==
Message-ID: <add875e8-1169-401b-8705-762c72f1492a@kernel.org>
Date: Mon, 21 Dec 2026 10:40:39 +0000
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
Subject: Re: [PATCHv2 bpf-next 0/6] bpf: Extend BTF_KIND_LOC_PARAM address
To: Jiri Olsa <jolsa@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, Martin KaFai Lau <martin.lau@linux.dev>,
 Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Quentin Monnet <qmo@kernel.org>
References: <20261216114153.1076562-1-jolsa@kernel.org>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261216114153.1076562-1-jolsa@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 11:41 AM, Jiri Olsa wrote:
> hi,
> this patchset extends the BTF_KIND_LOC_PARAM address location, so
> pahole can describe more parameters of inlined calls:
> 
>   - the address can have a name, which is the ELF section the offset
>     is relative to. That's needed for kernel modules, which are
>     relocatable objects whose sections are loaded separately, so
>     there's no image base to add the offset to:
> 
>       [19] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x40'
> 
>     A type without a name keeps the current meaning (offset relative
>     to the image base), so there's no change for vmlinux. The name is
>     still rejected for all the other locations.
> 
>   - the address can be dereferenced (BTF_LOC_PARAM_DEREF), for
>     parameters that are values of global or static variables, so
>     the parameter is read from the memory at the variable's address:
> 
>       [11] LOC_PARAM '.bss' size=4 flags=0x16 vlen=2 values='*(address .bss+0x20)'
> 
>     As with the register dereference, the size is the size of the
>     value stored at the address. The section name is allowed for
>     the dereferenced address as well.
> 
> On top of the kernel changes (patches 1-2) the patchset adds:
> 
>   - libbpf btf__add_loc_param_named function to add the address
>     location with the section name (patch 3)
>   - bpftool support to display the section together with the offset
>     in the LOC_PARAM, LOC_PROTO and LOCSEC output (patch 4)
>   - bpftool btf dump selftests for both encodings (patches 5-6)
> 
> 
> The 7.4 kernel rejects both encodings, so BTF generated by pahole
> with the follow up patchset (not posted yet), which stores the module
> address location as section name and offset, will fail to load there.
> 
> It's too late to get this into 7.4, so the patchset is based on
> bpf-next, and the two kernel fixes (patches 1-2) carry Fixes tags
> and Cc stable so they get backported.
>

Thanks Jiri! The changes look good and pass CI, so I think all we need is a
sync from the libbpf tree containing both

217877670ea6 ("libbpf: Do not merge FUNCs of split BTF into base BTF")

(for Anton's work on dedup supporting fmod_ret) and

278ccb158101 ("libbpf: Make flags a parameter of btf__add_loc_param_opts")

Andrii, would you be able to do this whenever you get a chance? Thanks!

Alan
> thanks,
> jirka
> 
> 
> v1: https://lore.kernel.org/bpf/20261214213350.856157-1-jolsa@kernel.org/T/#mf6366f75179c60a01446bdc4fdbb95724697e58a
> 
> v2 changes:
> - changed to btf__add_loc_param_opts [Andrii]
> - fixed Fixes tag for patch 2
> - added acks from Alan
> 
> ---
> Jiri Olsa (6):
>       bpf: Allow section name for BTF_KIND_LOC_PARAM address
>       bpf: Allow dereference of BTF_KIND_LOC_PARAM address
>       libbpf: Add btf__add_loc_param_opts function
>       bpftool: Show section of section-relative address location
>       selftests/bpf: Add section-relative address to bpftool btf dump test
>       selftests/bpf: Add dereferenced address to bpftool btf dump test
> 
>  Documentation/bpf/btf.rst                                 | 16 +++++++--
>  include/uapi/linux/btf.h                                  | 10 +++++-
>  kernel/bpf/btf.c                                          | 16 ++++++++-
>  tools/bpf/bpftool/btf.c                                   | 23 ++++++++-----
>  tools/include/uapi/linux/btf.h                            | 10 +++++-
>  tools/lib/bpf/btf.c                                       | 52 ++++++++++++++++++++++++++----
>  tools/lib/bpf/btf.h                                       | 13 ++++++++
>  tools/lib/bpf/libbpf.map                                  |  1 +
>  tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c | 47 ++++++++++++++++++++++++---
>  9 files changed, 164 insertions(+), 24 deletions(-)

