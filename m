Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168466;
	b=wtoV5BtMz/EBH6daKEwsOLM5n16TEOE8lDikphXw4j+mX14qJFjd0e8LAC1o7UgmCl0r
	 K2Zv3EKrctTepFLvz5sK3Cbatfc73gb/NrkBSWcD9a8SZMFlMrJq9HzVNv/DxrF42v3Dt
	 JIm5zHrWCKIAUFKdbOEvcUqYQU/z/nC9+qIvoL4eVKTE8eSWIUgRuziTOF8WK4E/vheCU
	 hI9tu1CTJ8D6xXtCblBD/ruw2n8hBjZCglGoj+Oj3HUKoM1owX1N+8eVqgrCg1ZWRDQsM
	 O4GZLce3KmGdWkg8P+P/nEDu0aRZV+wNjJY/TnjtVC/f0PHxpJgNi1FWMVGL9sQYKnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168466;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BlALXM/KUpsYDBq1l05jlnXG/eP4ZIXn+7C3DRYwm+Q=;
	b=RlwsZyUn0RksKrZ8mK2mEN2oweIvgBh+C52SvjVZ11Tp52Kvs7ibTLrPk1k/kjxGqIZp
	 PspfYcFW2/aiZLETl7XjBpFRyebPjWHVbDHQA9giqKaRPa6gnNBugFRqql+oNxFCN9EVr
	 GHgAOZDA+wDaw8hB5ySRjKgU5K9PENXV+1jio5sbx5jLU4sZ4u7hltY2jOC/IR1NPNSpd
	 CVyRVpydnZ5GKYXYfy1zrkrr+WBM5GGTEGBjY8y2HLeYL+e6V7NncNlWyLWE25WPmmbqY
	 xF4z3gO+Yicc7erKbP0vqbDP6p7wRCWDouzwQbQNAa/rSrunJ9Qhj35C19ye0athdiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFvJgNx1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F56606A31D;
	Sun, 13 Dec 2026 13:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFvJgNx1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2581F00936;
	Sun, 13 Dec 2026 13:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168466;
	bh=BlALXM/KUpsYDBq1l05jlnXG/eP4ZIXn+7C3DRYwm+Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UFvJgNx1zctDPGrq1aRlcistcQtOfhENvXEbmwvQS20EldAp97pOlVPh6od7hGfyb
	 MkX2ypdytYCcd6usR0o95ghpRbxDrAfg/r6GNQ2pe4qiKidvycsC1crIwsTjqOXRM2
	 UVkCuHUYKlQZWbp03JJ5cn9DjMXzqGaQ3W9+K0AKoNxz98dwt17c5MYIQoqi4hijki
	 kHVyf1MA0z73fgAYpQtkXyOHPgsTCIIqg445vciSH9uJn8ZcFlkj6f5mh5To/BxiQS
	 PiJdD2q0CC9jS14rqnfnTHZIo/WxSzserHwSycsTK5HyJ2O5Ut4OVdz/GTnnyB+WB1
	 +mnKuWgfH3w/A==
Message-ID: <c2a10c07-d2f7-482c-8f8c-beacc0c74536@kernel.org>
Date: Sun, 13 Dec 2026 13:27:39 +0000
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
Subject: Re: [PATCH v2] bpf: rename sysfs BTF .inline to .extra
To: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 Jiri Olsa <jolsa@kernel.org>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Shuah Khan <shuah@kernel.org>,
 Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
 Nicolas Schier <nsc@kernel.org>, Nathan Chancellor <nathan@kernel.org>
References: <20261213062634.1865373-1-stephen.s.brennan@oracle.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261213062634.1865373-1-stephen.s.brennan@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/13/26 6:26 AM, Stephen Brennan wrote:
> The ".inline" BTF may soon contain more data than just inline function
> call sites, so its name should not be so narrow. Rename the sysfs files
> before v7.4 so the userspace interface won't need to change. The rest of
> the renames (kernel config, linked filenames, variable names, etc) will
> be done in bpf-next.
> 
> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>

Reviewed-by: Alan Maguire <almagui@kernel.org>
Tested-by: Alan Maguire <almagui@kernel.org>

> ---
> 
> Hi Alexei,
> 
> Here is v2 of the rename with just the bare minimum: renaming the sysfs
> files from .inline to .extra, no kconfigs. I've done the normal build &
> boot testing for all three configs, and ran bpf CI:
> https://github.com/kernel-patches/bpf/pull/15313
> Hope this will be sufficient, and sorry for this being close to the wire.
> 
> v1: https://lore.kernel.org/bpf/20261211184657.924216-1-stephen.s.brennan@oracle.com/
> 
> Thanks,
> Stephen
> 
>  kernel/bpf/btf.c                                    | 6 +++---
>  kernel/bpf/btf_vmlinux_inline.c                     | 2 +-
>  lib/Kconfig.debug                                   | 2 +-
>  tools/testing/selftests/bpf/prog_tests/btf_inline.c | 2 +-
>  tools/testing/selftests/bpf/prog_tests/btf_sysfs.c  | 2 +-
>  5 files changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> index 23e8977164e79..4e5a31d83fe2e 100644
> --- a/kernel/bpf/btf.c
> +++ b/kernel/bpf/btf.c
> @@ -9418,7 +9418,7 @@ static void btf_vmlinux_inline_lazy_init(void)
>  		pr_warn("invalid vmlinux inline BTF link\n");
>  		return;
>  	}
> -	vmlinux_inline_attr = sysfs_btf_add("vmlinux.inline", NULL,
> +	vmlinux_inline_attr = sysfs_btf_add("vmlinux.extra", NULL,
>  					    vmlinux_inline_link->btf_size, true,
>  					    vmlinux_inline_link->module_name);
>  	if (IS_ERR(vmlinux_inline_attr)) {
> @@ -9546,9 +9546,9 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
>  		btf_mod->sysfs_attr = attr;
>  
>  		if (relocated_inline_data) {
> -			char name[MODULE_NAME_LEN + sizeof(".inline")];
> +			char name[MODULE_NAME_LEN + sizeof(".extra")];
>  
> -			snprintf(name, sizeof(name), "%s.inline", mod->name);
> +			snprintf(name, sizeof(name), "%s.extra", mod->name);
>  			attr = sysfs_btf_add(name, relocated_inline_data,
>  					     inline_data_size, false, NULL);
>  			if (IS_ERR(attr)) {
> diff --git a/kernel/bpf/btf_vmlinux_inline.c b/kernel/bpf/btf_vmlinux_inline.c
> index d5c599d9f7295..d795ce3d9cb63 100644
> --- a/kernel/bpf/btf_vmlinux_inline.c
> +++ b/kernel/bpf/btf_vmlinux_inline.c
> @@ -19,7 +19,7 @@ static int __init btf_vmlinux_inline_init(void)
>  	size_t data_size = __stop_BTF_inline - __start_BTF_inline;
>  
>  	if (data_size)
> -		sysfs_btf_add("vmlinux.inline", __start_BTF_inline, data_size, true, NULL);
> +		sysfs_btf_add("vmlinux.extra", __start_BTF_inline, data_size, true, NULL);
>  #endif
>  	return 0;
>  }
> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
> index 2d22638ec13a6..71ac7d226a529 100644
> --- a/lib/Kconfig.debug
> +++ b/lib/Kconfig.debug
> @@ -446,7 +446,7 @@ config DEBUG_INFO_BTF_INLINE
>  	help
>  	  Generate information about inline sites in .BTF.inline sections.
>  	  These sections contain split BTF relative to the kernel or module BTF
> -	  and are made available in /sys/kernel/btf with a ".inline" suffix.
> +	  and are made available in /sys/kernel/btf with a ".extra" suffix.
>  	  The information describes inline locations and how to retrieve their
>  	  associated parameters.
>  
> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_inline.c b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
> index e630e5f0f5fa5..aa274fe3a7dcb 100644
> --- a/tools/testing/selftests/bpf/prog_tests/btf_inline.c
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
> @@ -6,7 +6,7 @@
>  #include <bpf/libbpf.h>
>  
>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
> -#define BTF_INLINE_SUFFIX	".inline"
> +#define BTF_INLINE_SUFFIX	".extra"
>  
>  /*
>   * For a specific inline site, verify we have the right function,
> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
> index 3fde8598189f4..76834fa31e188 100644
> --- a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
> @@ -11,7 +11,7 @@
>  #include <unistd.h>
>  
>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
> -#define BTF_INLINE_SUFFIX	".inline"
> +#define BTF_INLINE_SUFFIX	".extra"
>  
>  static void test_btf_mmap_sysfs(const char *path, struct btf *base)
>  {

