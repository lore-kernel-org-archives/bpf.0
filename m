Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796864392;
	b=q0msQNR7ut0XOOp5KhE7okiJ4VMYwSwfybfwq8QlX4HLUSV+TnNL6wp7kwHaoboHuetl
	 Ls4SL+M/OWnCfXEHl4bqrhE8FiYuAVtBuq0WK7e23N5ffTK92wbWn6gjyGtj1yisPBfL1
	 pv5WnHrCEIsXkZ2GCr8xKCIwfszwf/XGvRWZcvbhwE0x1kNUMCSQtuAupq028UDWtsvUS
	 mNlej70BfR+wX6zquDxIGMWYgH4JPJuPQdLTCdK5ZzASpiK9ZGs1V1m6e/R2Rd947VL/r
	 x7mAttUujhILRpf1Xw6ugms2gTAxrUpfKGZgGoMBfirow28BW46tEbFhVEcQTUXhoCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
	b=QKsQ83DfQrMb3K5xqVuU+uRW885bQD6TMjxAG3qlonJFEmyNHfqeMbo9WwSBJywEpNPJ
	 mqRR4oo1HJv+oBb3PkHioP+RllvcZnWsaaJwdLkBy2BeGAES8RMRuylDNYtkTvviUlFHa
	 SwAJ22LLaK2NSigrVLcYe77Egcm/RgkwpWB8MsoDevFo5cCsz8yKeRK768gJKszyxn7p6
	 eyO9tDClEE6E5aSs3+2NQ2BntLp3peQ1x2jRWo8aLPet8J/64NnFCH95CuhQRblchnsJd
	 6ar21C6ED4EIfGuGRr5/nlGvrX3r7yXcREOTr0XsU7pGxp39KvmkHQXk2pZZfNyuHoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/77kdTu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CADB606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CADB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/77kdTu
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1130567f8f.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 16:59:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796864391; cv=none;
        d=google.com; s=arc-20260327;
        b=XDG0ZUg4jFaHspci86VkMn5I3BQgcErSFM9YOnzqPz6pQL7h0A5yls4/JS2AefJ5jm
         l1UBlborYndkyz3pFbyH3lvq+QaMG3Rmn7nMQwWF5Hv8NDJoKGqjRjbABs4EG+NqDIBg
         iQxGT8SDELhRiIbh3v01dktMVlYaJ9+w1G/VcWKQWFUGOeFs7u26ybet/tzzxeBld0Bi
         dIh3kZv/Bb7MVG1ZLSS0VwAEE96BXcFmW6fx3oU69kVoI0Qz2ysCvFyDv0T4vAq5vQyJ
         HjbLkyiBL1GX1EIpgVdvJY92C/0MEgJgEkHSuvFURNtCn1TT/sISbL4zMoxUtU80cE32
         1eCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
        fh=gKZCAMoSXhdcf0d5IJRRb32X3zX3fvurWnblb1j4DtY=;
        b=AOYVAejSaWCJR+4I14lQ+FL38IV3jl9hip/iPECi3xjmQuLWmMZsPWMWRPIOaszDlZ
         NNYox4Rkwz6BqDiv+ldVvL4xV+bz/W7aZK0xu6Mb7duU+eRILGKedYMVOhtKUj6uqcHf
         gAw6zM2arHOnUa2omk0gbCNE5/j3+uZNOzARrx+WNYnFapr3RRfiOwZGevG4YNTUHXBT
         e+r9sMo9BQpeYdPTKPQLi70hxnjdlxNarNGYLGHtsiVDyRwwc0/tGdFnmcCwdwU3UrUf
         Tx+e8IRDNvD52UWjoS5z1bVayezbnvVb+sSXcfAtDkPQJbVPUQi+Dslut+FRDSZ7VIpj
         cjMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864391; x=1797469191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
        b=k/77kdTutOp1YXUr/X/TfpV6N8FBCbJzzSRXrAPUEmqv1X5zovLntfhB0Fv6opOgod
         4j6cyAKj18luIt2v+IKOu/Jr2w1zLX0MWoT8MqbNSI4mlLS2hkXdrc12BQfrf+Hvr9TJ
         2rOTlAmMU5ZK7XIjY6fDMHesQ9024sgco7srDXtF49EKNdN4T5IDxjzFQo7wtXgfrvUY
         puCd6geu2vYN9uG4jHJzPvxPaJX/XyAdCNhx8R8i0ERkXgNQsAfRvuhyNPQXkgyCRCJv
         zFoCC3LV3dNxSbTThgcQrvxLy91fJ+Y7p9gG3e4t1/q2ZNvfg4+M8+rcJS0jXxZp+IHj
         GMdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864391; x=1797469191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
        b=TMtTLq7vQM436Eqgf10o1FbdeZvFqPPPGfnkP3UYqLqgn1DumFhnxo6qSQrnlA05KP
         p9ZqNaoay5Z0MTWS5E682F0vBFJsIbmKKP5kA81pq/JiO3Z8NvHQrtKxlnLjYEWaNRs9
         qBBeVLWaUGBoyLGa7jqMd2aBCAZ9j5lOsaAMoS7jHhoq3fFGiybZOeTwSsfS1HHTIUen
         IzVQy8PxIKwPEMh3sQqPD+yTpZ8eB6CqIZ38xC03MuyeVlhpG1Hcy7Eoex2jMjQkvn7d
         c7tuAfOt9EkmEnPt5n/nQYmVh6lJc81O9N4tr2ekMu+XxIYvD8xH9yHtMehBjudJ+2lB
         lArg==
X-Forwarded-Encrypted: i=1; AL+hErHKZ/h0QGpbVWaJ2mHueQZ0Q2MwrIKQky94roRyWD0gGLGIQ3oj0q4oTas7ZdsH0pfkrRs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uvpDeAgtl/FgOyF9PXOA90kCpJ5/iPb6f+VlXX0pBiuh6Azhv
	/ejnwfzW1mhp//c/cpPcNUQkf9UZsFvozehdje0LMx0HCtTWSjLV4gAKVN1kgbOz2eiv5LOOVUY
	gyTxSwGl9pC3wOMRcNC06Its0hqoXPaY=
X-Gm-Gg: AZFdTZeR19PHyCKn7vdlh/CDiHxApRizDBJRUeQw6IpPiQiyPwwgXRUoYqWdvzKVMr/
	V0Sfv3c7Vz4f087sS2PGLcvwISL33OoJxGexw8WPO2YRz7v9c3mpVlaB1J4Nbh0CtLfxu/HcElW
	mu3GzXtdofwJeDQFVKOMhKfvVp0fS7UhxQIfiyGhMJbXWwkIjZEheg2PbYpMzI/ZkDzbzSM1Wdl
	MvnOT/nNBHk3zZp76W+JJN5YEYXBUinLjZ7UefjFOVxJ/+SPLdPr8cjCDB02jZ5Sj1FLPcJe5gl
	I88QnYuq7w/9Mx1LVef5Y8hRWZLj2sQibNftg6NEL1/5I9q0eBdGa6RTm/cOs7Nk8M+OhbnZDW3
	K5NCD0Lhpy8znE2dHSxgWAEig2BuRoeCVzWMIvwdzLivdafgsvNu6bopqNvU4pL1ZrgTrvInrQx
	4kksZNd/wlYF64Og+/JlOFYGp+fO9JYcf8SDhK8n0=
X-Received: by 2002:a05:600c:1986:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bc0ed26b08mr80354955e9.20.1796864390708; Wed, 09 Dec 2026
 16:59:50 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 16:59:38 -0800
X-Gm-Features: Aa3M54r4I2TN8UU3IlkO4JVuTcNHwXpwXFIsLB8PzOmHk7aF0oy3rr9FisS3fJg
Message-ID: <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Samuel Wu <wusamuel@google.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	akpm@linux-foundation.org, pmladek@suse.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:15=E2=80=AFPM Samuel Wu <wusamuel@google.com> wrot=
e:
>
> /proc/kallsyms is the primary interface for userspace to query the kernel
> symbol table. However, resolving even a handful of symbols or addresses
> requires reading and parsing the entire text file, which is often several
> megabytes and takes thousands of read() syscalls.
>
> This patchseries adds two ioctl() commands to interface /proc/kallsyms:
> 1. KALLSYMS_QUERY_BY_NAME: Finds a symbol by name, or by prefix with the
>    KALLSYMS_QUERY_NAME_PREFIX flag. The default is to search vmlinux
>    followed by modules, but userspace can specify a specific section with
>    the optional query_module. Each call returns one match along with the
>    match position, such that subsequent ioctl() calls can continue with a
>    (position + 1) call.
> 2. KALLSYMS_QUERY_BY_ADDR: Finds the symbol that covers query_addr. A
>    caller that needs an exact match can compare input, query_addr, with
>    the output, sym_addr.
>
> Both commands fill a shared struct kallsyms_query_sym, with fields:
> address, size, and optional name and module buffers. Buffer lengths are
> in/out; on -ENAMETOOLONG the required sizes are still returned. As with
> the text file, return values adhere to the same permissions (such as at
> open() time), otherwise the ioctls fails with -EPERM.
>
> For version compatibility, each struct carries its own size, so the
> command values do not change when the structs grow.
>
> libbpf uses KALLSYMS_QUERY_BY_NAME to resolve typeless ksyms. It matches
> exact names plus "<name>.llvm." prefixes, as well as indicates if there
> is name ambiguity; this keeps the semantics identical, while still
> getting the performance benefit.
>
> 1. libbpf typeless ksym (8CPU Cuttlefish VM, BPF):
>    Metric                      Text parse  KALLSYMS_QUERY   Change
>    --------------------------  ----------  ---------------  ------------
>    Resolve 11 typeless ksyms   152.6 ms    4.41 ms          ~35x
>
> 2. Perfetto symbolization (8CPU x86-64 VM, 175k-line):
>    Metric                      Text parse  KALLSYMS_QUERY   Change
>    --------------------------  ----------  ---------------  -------
>    Init                        131.0 ms    0.04 ms          ~3000x
>    50k symbolizations          28.6 ms     3.5 ms           ~8x
>    traced_probes VmRSS         15.0 MB     4.5 MB           -70%
>    traced_probes VmHWM         23.7 MB     4.5 MB           -81%
>

The series looks good to me and numbers are pretty great, looking
forward to be able to use this everywhere.

Not sure which tree this ought to go through, though?

Either way, for the series:

Acked-by: Andrii Nakryiko <andrii@kernel.org>

> Note: Main reason v4 numbers are slower than v2 is that ambiguity
> resolution in libbpf requires extra ioctl() calls.
>
> Patch overview:
> - Patch 1: register existing PROCFS_IOCTL range in ioctl-number.rst
> - Patch 2-3: Add linear scan for modules and BPF JIT symbols
> - Patch 4-5: Add ioctls to QUERY_BY_NAME and QUERY_BY_ADDR
> - Patch 6: Document new ioctls
> - Patch 7: Sync new ioctl UAPI definitions into tools
> - Patch 8: Add proc selftest for both ioctls
> - Patch 9-10: Use QUERY_BY_NAME in libbpf and add BPF selftest
>
> Changes in v4:
> - Added linear scan in bpf_kallsyms_query_name() and cond_resched() in
>   kprobe loop (per bpf-ci)
> - Renaming few functions and variables for consistency with existing
>   convention (per Andrii and Petr)
> - Return first error in kallsyms_copy_sym_to_user() (per Andrii)
> - libbpf: dropped the local #ifndef (per Andrii)
> - Rebase patchseries on bpf-next
> - v3 link: https://lore.kernel.org/all/20261113221248.3535369-11-wusamuel=
@google.com/
>
> Changes in v3:
> - Add new and missing ioctls in ioctl-number.rst (Randy)
> - Split into two ioctls() BY_NAME and BY_ADDR (Andrii, David)
> - Add shared struct for both commands (Andrii)
> - Add optional name and module inputs (Andrii)
> - Encode size 0 in commands and keep the sizes in structs (Andrii)
> - Add an optional module_filter (Andrii)
> - BY_NAME searches vmlinux, modules, ftrace, BPF JIT and kprobes (Andrii)
> - Add one-by-one pagination for BY_NAME (Andrii, David)
> - Add prefix matching (David)
> - Do not return hidden BPF JIT symbols (bpf-ci)
> - libbpf: retain semantics (match ".llvm", fail on ambiguous matches) and
>   fall back to text parser on error (bpf-ci, Andrii)
> - Added module_kallsyms_find_name() as a separate patch
> - Selftests: report skips with a reason (sashiko)
> - v2 link: https://lore.kernel.org/all/20261023001603.560210-8-wusamuel@g=
oogle.com/
>
> Changes in v2:
> - Replaced the BPF syscall approach in libbpf with the more generalizable
>   KALLSYMS_QUERY ioctl() on /proc/kallsyms, per Andrii
> - Added KALLSYMS_QUERY_BY_ADDR for address-to-symbol lookup
> - Added proc and bpf selftests and procfs documentation
> - v1 link: https://lore.kernel.org/all/20261009130708.1370675-1-wusamuel@=
google.com/
>
> Samuel Wu (10):
>   Documentation: ioctl-number: Add PROCFS_IOCTL_MAGIC range 0x10-0x11
>   module: Add module_kallsyms_query_name()
>   bpf: Add bpf_kallsyms_query_name()
>   kallsyms: Add KALLSYMS_QUERY_BY_NAME ioctl to /proc/kallsyms
>   kallsyms: Add KALLSYMS_QUERY_BY_ADDR ioctl to /proc/kallsyms
>   docs/procfs: Document KALLSYMS_QUERY_* ioctls on /proc/kallsyms
>   tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h
>   selftests/proc: Add KALLSYMS_QUERY_* ioctl tests
>   libbpf: Resolve typeless ksyms via KALLSYMS_QUERY_BY_NAME ioctl
>   selftests/bpf: Test typeless module ksym resolution
>
>  Documentation/filesystems/proc.rst            |   9 +
>  .../userspace-api/ioctl/ioctl-number.rst      |   2 +
>  include/linux/filter.h                        |  11 +
>  include/linux/kallsyms.h                      |  10 +
>  include/linux/module.h                        |  13 +
>  include/uapi/linux/fs.h                       |  58 +++
>  kernel/bpf/core.c                             |  25 ++
>  kernel/kallsyms.c                             | 357 ++++++++++++++++++
>  kernel/module/kallsyms.c                      |  57 +++
>  tools/include/uapi/linux/fs.h                 |  58 +++
>  tools/lib/bpf/libbpf.c                        |  69 +++-
>  .../testing/selftests/bpf/prog_tests/ksyms.c  |   9 +
>  .../testing/selftests/bpf/progs/test_ksyms.c  |   4 +
>  tools/testing/selftests/proc/.gitignore       |   1 +
>  tools/testing/selftests/proc/Makefile         |   1 +
>  .../selftests/proc/proc-kallsyms-query.c      | 248 ++++++++++++
>  16 files changed, 930 insertions(+), 2 deletions(-)
>  create mode 100644 tools/testing/selftests/proc/proc-kallsyms-query.c
>
> base-commit: 595782f6799a3eeed50b3dd1fb954cc8ce3689ac
> --
> 2.56.1.911.g883d8bcb20-goog
>
