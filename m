Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674108;
	b=AMlIs1A7bYzDnsIor6NnY8enwNZmvkLw8cKMsja/8XNvZc2ewMoNMPE8reo7iS/xQVxw
	 Xj9RIbNbNh9pUE87voc+uWJvlSyoMLbw8dNmP5ruc3RKHXP88ck/wXFF0xeuA0yh/+vvn
	 aIKwF/DEom9YiSN5c/ckvqGA2B9WV5iEYwGy6JUl55zdqT+vhtwNRUtcc7HYTp0DJ43JZ
	 nX+zlpKuzGxRwTspHVXLhKl45SYofnltlJZA0iegvAza6dkqkIuOZnWtxnWdu+i9SwiBK
	 JR9L7nt4Mn4WqQCUzETDFFFR9WNoXKt0L1zZWF2h+hfWuM8BxOTz+ulc30JO4hcnQeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674108;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=/npX+nZuBisSINCZCJF1tCQaKIqOhrqcvqFAC1UjZrE=;
	b=4KEqTtVznRQJIpYGeBKGJ57M46jy+gK4uUZ8eRD/TU5uRQTMsQkUJgKA6Wn+8hckdicl
	 xoEqv7b3rQAFHxx/TDbvePNePKoQvG8ZDOYnS5Es2aVcDXKhcRVMpqC+uAgCCdYrQVuY1
	 yQ6yRf5tnci6hjNV520GMe8WW0dtcud6OxpWJ1tIZMLup6c0Jn1DYAKfp7n8qKQPs7Wjh
	 0fLYpDmX5phyFD78pNti2iriBgjG6XUt2TllESJfhz7++T6chLQqU6Kw8aVMfmCIdlfOJ
	 CatzGSzFFq6vRWqbuBQnj0n12YmKVKDw55uMWA4MN9NGPDnDRuyHXw/S+84mbE73+sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvOlGu7S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3A5606A31D;
	Mon,  7 Dec 2026 20:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvOlGu7S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573611F00936;
	Mon,  7 Dec 2026 20:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674108;
	bh=/npX+nZuBisSINCZCJF1tCQaKIqOhrqcvqFAC1UjZrE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=NvOlGu7SXT8cbV0erC9Dbe7faT5Y4kU5jUrCz9mWbum3nnF86jZJ/a+sA6A4cZtDo
	 DWUNqAXszNKa1saOyY5oHUZcHcaCI8YLsBm2ik0rqTR9tNPb9ye26jFI6z1F7oDaIZ
	 y/+JgK6yWWNUfrJQXjzIWwYKttqMzXWHAogAbWKYhFD4l4Vs47z62Q8hOV/92ltz2f
	 VMxuLPGx7IcihJAbT50jmvsBofLQn/YTxlaRGABN+QmUC5KBeCXjPRcQ6/ShilAm79
	 Qnaw6sebLXVJkVynO+DDdd42YaarP07bEyfaXqGhPEYNpbDewW3jhAo6afk0eWFZfI
	 mkRB9wyMHsewQ==
Content-Type: multipart/mixed; boundary="===============9027505205349711859=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <e44a618b431b9111f782d38b746e49fd26dff5763aac818974fc7047c61fa548@mail.kernel.org>
In-Reply-To: <20261207192655.247988-1-vineet.gupta@linux.dev>
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu variable declarations
From: bot+bpf-ci@kernel.org
To: vineet.gupta@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,bpf@vger.kernel.org
Cc: dennis@kernel.org,tj@kernel.org,cl@gentwo.org,linux-mm@kvack.org,akpm@linux-foundation.org,chris@chrisdown.name,acme@kernel.org,yonghong.song@linux.dev,eddyz87@gmail.com,martin.lau@linux.dev,nathan@kernel.org,nsc@kernel.org,linux-kbuild@vger.kernel.org,ndesaulniers@google.com,morbo@google.com,justinstitt@google.com,llvm@lists.linux.dev,linux-kernel@vger.kernel.org,vineet.gupta@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 20:08:26 +0000 (UTC)

--===============9027505205349711859==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> percpu: do not put btf_type_tag on per-cpu variable declarations

TL;DR: Commit message only: it reads as a fix for a current GCC -Werror build
failure, but in this tree BTF type tags are clang-only, so the failure and the
defconfig numbers don't apply. The code looks correct.

>     percpu: do not put btf_type_tag on per-cpu variable declarations
>
>     __percpu carries BTF_TYPE_TAG(percpu), which records that a pointer
>     points to per-cpu memory. __PCPU_ATTRS() applies __percpu to the per-cpu
>     variable itself, so DECLARE_PER_CPU() and DEFINE_PER_CPU() put the tag
>     in declaration specifier position on the variable's own type.
>     arch/x86/include/asm/processor.h has
>             DECLARE_PER_CPU_READ_MOSTLY(struct cpuinfo_x86, cpu_info);
>     which an x86 defconfig preprocesses to
>             extern __seg_gs __attribute__((btf_type_tag("percpu")))
>             __attribute__((section(".data..percpu" "..read_mostly")))
>             __typeof__(struct cpuinfo_x86) cpu_info;
>     and GCC warns:
>             processor.h:232:36: warning: ignoring attributes applied to
>             'struct cpuinfo_x86' after definition [-Wattributes]
>     which -Werror turns into a build failure.
[ ... ]
>     A side effect is that an x86 defconfig built with clang (not GCC) loses
>     140 TYPE_TAG records and the 140 pointers to them, and .BTF shrinks by
>     3360 bytes.
[ ... ]

Is this description accurate for the current tree?

BTF_TYPE_TAG() is only non-empty when CONFIG_DEBUG_INFO_BTF and
CONFIG_PAHOLE_HAS_BTF_TAG are both set:

    #if defined(CONFIG_DEBUG_INFO_BTF) && defined(CONFIG_PAHOLE_HAS_BTF_TAG) && \
        __has_attribute(btf_type_tag) && !defined(__BINDGEN__)
    # define BTF_TYPE_TAG(value) __attribute__((btf_type_tag(#value)))

and lib/Kconfig.debug restricts PAHOLE_HAS_BTF_TAG to clang:

    config PAHOLE_HAS_BTF_TAG
            def_bool PAHOLE_VERSION >= 123
            depends on CC_IS_CLANG

Also, x86_64_defconfig does not enable CONFIG_DEBUG_INFO_BTF.  With GCC,
BTF_TYPE_TAG(percpu) therefore expands to nothing, and no btf_type_tag
attribute reaches the cpu_info declaration.  The preprocessed output and the
-Wattributes/-Werror failure quoted above would need a tree that allows
PAHOLE_HAS_BTF_TAG with GCC.  The RFC cover letter
(<20261110012235.1024461-1-vineet.gupta@linux.dev>) said as much: "Currently
PAHOLE_HAS_BTF_TAG is gated on CC_IS_CLANG and the goal is to allow
CC_IS_GCC."  That context is missing from this changelog.

The "x86 defconfig built with clang (not GCC) loses 140 TYPE_TAG records"
sentence has the same problem, since a plain x86 defconfig has no .BTF.  The
measurement presumably used defconfig plus CONFIG_DEBUG_INFO_BTF.

The code change itself looks correct, and in this tree it only affects clang
builds with DEBUG_INFO_BTF and PAHOLE_HAS_BTF_TAG.  As written, the changelog
reads as a fix for a current GCC build failure.  Could it name the needed
configuration (GCC with btf_type_tag support, PAHOLE_HAS_BTF_TAG allowed for
GCC, DEBUG_INFO_BTF enabled) and describe the patch as groundwork for GCC BTF
tag support?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47903617434
--===============9027505205349711859==--
